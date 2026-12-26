# /// script
# requires-python = ">=3.10"
# dependencies = ["pandas>=2", "pyyaml>=6"]
# ///
"""Build the site's data from the studies' result tables and the registry's cards.

  uv run --with pyyaml python tools/ingest.py . DB    the cards in SQLite, checked against the files
  uv run tools/site_data.py DB [OUT]                  OUT/data.json, OUT/cards/<xx>.json and OUT/copies/<xx>.json;
                                                      OUT defaults to docs
  uv run tools/site_data.py --selftest                a candidate with no title builds the site data

data.json holds the census tables, the hand-classified contracts and, for every card, its severity, title, level and
address, with `finding_of`: address -> card ids (the address users call, and the implementation behind a proxy), a
card moved to `fixed/` listed after that address's findings. `fixed` carries the same summary as `findings` plus
`fixed_by` (`warm-signer` or `vouch`), for cards the amended EIP-8151 covers: shown on the site, greyed, but left out
of its finding counts.
cards/<xx>.json holds the cards themselves, by the first two hex digits of their address, with only what AGENTS.md
lets a reader see: never `admin`, `activity.last`, `primitive`, `checks` or the Reviewer notes. A card with copies
also gets `family_value`, what its whole code family holds: [addresses, addresses holding something, USD, date]. A
card of `fixed/` also carries `fixed_by`.
copies/<xx>.json maps a code hash to the cards of its code family, by the hash's first two hex digits: the lookup
finds the cards of the code an address runs. Both come from the EIP-8151 study's results (the board's value.py export).
"""

import csv
import gzip
import json
import math
import os
import re
import sqlite3
import subprocess
import sys
import tempfile
from contextlib import closing
from pathlib import Path

import pandas as pd

ROOT = Path(__file__).resolve().parent.parent

TABLES = [
    "t1_categories", "t2_roles_mutability", "t3_value_by_role",
    "curated_coverage", "curated_by_function", "curated_by_reliance",
    "curated_by_ecdsa_order", "curated_reliance_x_upgradeability",
    "permit_tokens_market_cap", "lattice_contracts", "l2_tvs_by_state_validation",
]
CONTRACT_COLS = ["address", "protocol", "contract_name", "is_account", "function", "signer", "reliance", "ecdsa_order",
                 "upgradeability", "crypto_role", "admin", "pq_replacement", "evidence", "confidence", "cats",
                 "txs_y1", "usd_tx_y1", "usd_held_now"]
PUBLIC = ("id", "title", "level", "severity", "justification", "category_name", "pattern_words", "study", "as_of", "address",
          "name", "project", "label", "code", "code_url", "proxy_of", "copies", "family", "upgradeable", "value_usd", "value_whose",
          "value_basis", "txs_90d", "impact", "action", "evidence_level", "what_happens", "evidence", "related", "duplicate_of")
PUBLIC_FIXED = PUBLIC + ("fixed_by",)


def table(name: str) -> Path:
    """A result table by file name, wherever its study keeps it."""
    return next(Path("studies").glob(f"*/results/{name}"))


def clean(v):
    if isinstance(v, float) and (math.isnan(v) or math.isinf(v)):
        return None
    return v


def records(df):
    return [{k: clean(v) for k, v in r.items()} for r in df.to_dict("records")]


def cards(db: str) -> tuple[list[dict], list[dict]]:
    """The public fields of every finding, then of every fixed card (its `fixed_by` included)."""
    con = sqlite3.connect(f"file:{db}?mode=ro", uri=True)
    con.row_factory = sqlite3.Row
    studies = dict(con.execute("SELECT id, title FROM study").fetchall())

    def rows(table: str, cols: tuple[str, ...]) -> list[dict]:
        out = []
        for r in con.execute(f"SELECT {', '.join(cols)} FROM {table} ORDER BY sev_rank, id"):
            c = {k: r[k] for k in cols if r[k] not in (None, "")}
            if c.get("code") == "decompiled":  # the decompiled file is in the registry, not on the site
                c["code_url"] = f"https://etherscan.io/address/{c.get('proxy_of') or c['address']}#code"
            c["study_title"] = studies.get(c.get("study"))
            out.append(c)
        return out

    return rows("finding", PUBLIC), rows("fixed", PUBLIC_FIXED)


def main(db: str, out: Path) -> None:
    data = {t: records(pd.read_csv(table(t + ".csv"))) for t in TABLES}
    data["chain_tx_estimate"] = json.load(open(table("chain_tx_estimate.json")))
    cc = pd.read_csv(table("curated_contracts.csv"))[CONTRACT_COLS]
    cc["is_account"] = cc.is_account.astype(str).str.lower() == "true"
    data["contracts"] = records(cc.sort_values("txs_y1", ascending=False, na_position="last"))
    fs, xs = cards(db)
    cs = fs + xs  # a page lookup by address lists a card of fixed/ after that address's findings
    families = {r["family"]: [int(r["addresses"]), int(r["with_value"]), int(r["usd"]), r["as_of"]]
                for r in csv.DictReader(open(table("family_value.csv")))}
    of_family: dict[str, list[str]] = {}
    for c in cs:
        whole = families.get(c.get("family")) if c["copies"] > 1 else None
        if whole and whole[0] <= c["copies"]:  # its whole family, not a part of it (tools/ingest.py, Values.of)
            c["family_value"] = whole
        if c.get("family"):
            of_family.setdefault(c["family"], []).append(c["id"])
    copies: dict[str, dict] = {}
    with gzip.open(table("code_family.csv.gz"), "rt") as f:
        for r in csv.DictReader(f):
            if r["family"] in of_family:
                copies.setdefault(r["code_hash"][2:4], {})[r["code_hash"]] = of_family[r["family"]]
    # a family that is itself a 0x code hash (PQ-20: keccak256(0xef0100 + delegate), which is exactly an EIP-7702
    # account's own code hash) has no row in code_family.csv.gz: map it directly, so the account's own code hash finds it
    for family, ids in of_family.items():
        if re.fullmatch(r"0x[0-9a-f]{64}", family):
            copies.setdefault(family[2:4], {})[family] = ids
    # build.py lets a candidate leave `title` empty (AGENTS.md: empty means not established); the site shows it like the others
    summary = lambda c: {"severity": c["severity"], "title": c.get("title") or "", "level": c["level"], "address": c["address"],
                          "who": c.get("project") or c.get("label") or c.get("name")}
    data["findings"] = {c["id"]: summary(c) for c in fs}
    data["fixed"] = {c["id"]: {**summary(c), "fixed_by": c["fixed_by"]} for c in xs}
    data["finding_of"] = {}
    for c in cs:
        for a in dict.fromkeys(x for x in (c["address"], c.get("proxy_of")) if x):
            data["finding_of"].setdefault(a, []).append(c["id"])
    shards: dict[str, dict] = {}
    for c in cs:
        shards.setdefault(c["address"][2:4], {})[c["id"]] = c
    for name, data_ in (("cards", shards), ("copies", copies)):
        (out / name).mkdir(parents=True, exist_ok=True)
        for k, v in data_.items():
            (out / name / f"{k}.json").write_text(json.dumps(v, separators=(",", ":")))
    (out / "data.json").write_text(json.dumps(data, separators=(",", ":")))
    print(f"tables {len(TABLES)}, contracts {len(cc)}, cards {len(cs)} ({len(xs)} fixed) in {len(shards)} files, "
          f"code hashes of carded families {sum(map(len, copies.values()))} in {len(copies)} files")


def selftest() -> int:
    """A candidate with no title (build.py accepts that below confirmed) still builds the site data (#1970), and a
    card in fixed/ reaches it marked fixed, after the findings of its address and not among them."""
    import ingest

    # a candidate as tools/new_finding.py scaffolds it, every judgment field left empty (AGENTS.md, Levels)
    card = """---
id: contract-66666666-example
format: 2
title:
status: candidate
severity:
justification:
category:
pattern: PQ-4
study:
as_of:
block:
contract:
  address: "0x6666666666666666666666666666666666666666"
  name:
  project:
  label:
  code:
  code_url:
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd:
  whose:
  basis:
activity:
  txs_90d:
  last:
impact:
action:
evidence_level:
checks: []
sources:
- who: someone
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

TODO: up to 300 characters about this contract.
"""
    # the same contract's card of a pattern the amended EIP-8151 covers, in fixed/ with no reader's note, which build.py reports
    cid, fid, address = "contract-66666666-example", "contract-66666666-fixed-example", "0x" + "6" * 40
    moved = card.replace(cid, fid).replace("PQ-4", "PQ-14")
    # a third card whose family is itself a 0x code hash (PQ-20: an EIP-7702 account's own code hash), which
    # code_family.csv.gz never lists: the site must still find it by that hash in copies/<xx>.json
    cid3, address3, fam3 = "contract-77777777-example", "0x" + "7" * 40, "0x" + "ab" * 32
    card3 = card.replace(cid, cid3).replace(address, address3).replace("\n  family:\n", f"\n  family: '{fam3}'\n", 1)
    bad: list[str] = []
    with tempfile.TemporaryDirectory() as tmp:
        repo, out = Path(tmp) / "repo", Path(tmp) / "site"
        (repo / "findings").mkdir(parents=True)
        (repo / "triage").mkdir()
        (repo / "fixed").mkdir()
        (repo / "fixed" / f"{fid}.md").write_text(moved, encoding="utf-8")
        for name in ("patterns.md", "studies", "tools"):  # the registry's rules, studies and tools, read in place
            os.symlink(ROOT / name, repo / name)
        (repo / "findings" / "contract-66666666-example.md").write_text(card, encoding="utf-8")
        (repo / "findings" / "contract-77777777-example.md").write_text(card3, encoding="utf-8")
        git = lambda *a: subprocess.run(["git", "-C", str(repo), "-c", "user.name=example", "-c", "user.email=example@example.com",
                                         "-c", "commit.gpgsign=false", *a], check=True, capture_output=True)
        git("init", "-q")
        git("add", "-A")
        git("commit", "-qm", "the candidate")
        git("remote", "add", "origin", "https://github.com/example/registry")
        db = Path(tmp) / "registry.db"
        ingest.main(repo, db)
        cwd = os.getcwd()
        os.chdir(ROOT)  # the tables come from studies/*/results (table())
        try:
            main(str(db), out)
        finally:
            os.chdir(cwd)
        data = json.loads((out / "data.json").read_text(encoding="utf-8"))
        finding = data["findings"].get("contract-66666666-example")
        if finding is None:
            bad.append("the candidate is not in data.json's findings")
        elif (finding["title"], finding["level"], finding["severity"]) != ("", "candidate", "UNRATED"):
            bad.append(f"data.json's findings holds {finding}")
        shard = json.loads((out / "cards" / "66.json").read_text(encoding="utf-8"))
        if "title" in shard.get("contract-66666666-example", {}):
            bad.append("the card shard holds an empty title")
        if fid in data["findings"]:
            bad.append("the card of fixed/ is among data.json's findings")
        if data.get("fixed", {}).get(fid, {}).get("fixed_by") != "warm-signer":
            bad.append(f"data.json's fixed holds {data.get('fixed')}")
        if data["finding_of"].get(address) != [cid, fid]:
            bad.append(f"the address's cards are {data['finding_of'].get(address)}: its finding comes first, then its fixed card")
        if shard.get(fid, {}).get("fixed_by") != "warm-signer" or "fixed_by" in shard.get(cid, {}):
            bad.append("the card shard does not mark the card of fixed/, and only it, with `fixed_by`")
        copies_shard = json.loads((out / "copies" / f"{fam3[2:4]}.json").read_text(encoding="utf-8"))
        if copies_shard.get(fam3) != [cid3]:
            bad.append(f"a card's own 0x-hash family is not mapped into copies/<xx>.json by that hash: {copies_shard}")
        with closing(sqlite3.connect(db)) as con:
            tables = {r[0] for r in con.execute("SELECT name FROM sqlite_master")}
            if {r[0] for r in con.execute("SELECT id FROM finding UNION SELECT finding_id FROM finding_text UNION SELECT finding_id FROM tag")} != {cid, cid3}:
                bad.append("the database's findings, their notes or their tags hold a card of fixed/")
            if "fixed" not in tables or con.execute("SELECT id, fixed_by, problems IS NULL FROM fixed").fetchall() != [(fid, "warm-signer", 0)]:
                bad.append("the database's `fixed` table does not hold the card of fixed/ with its pattern's `fixed_by` and build.py's problems")
    print("site_data selftest: " + ("ok" if not bad else "FAILED" + "".join(f"\n  {b}" for b in bad)))
    return 1 if bad else 0


if __name__ == "__main__":
    if len(sys.argv) == 2 and sys.argv[1] == "--selftest":
        sys.exit(selftest())
    if len(sys.argv) not in (2, 3):
        sys.exit(__doc__)
    main(sys.argv[1], Path(sys.argv[2] if len(sys.argv) > 2 else "docs"))
