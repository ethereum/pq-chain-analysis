# /// script
# requires-python = ">=3.10"
# dependencies = ["duckdb>=1.1"]
# ///
"""The verified-source name search behind results/pq15-name-search/hits.tsv (#3512).

    uv run results/pq15-name-search/search.py --out hits.tsv

Reads the Sourcify full-text parquet export (https://docs.sourcify.dev/docs/repository/download-dataset),
joins chain-1 deployments to their verified source texts, and keeps one row per (address, file, function)
whose function name matches the PQ-15 terms, in a text that recovers a signature:

- recover filter: the text contains `recover(` case-insensitive. That is wider than the ecrecover /
  ECDSA.recover / tryRecover names: a text whose own lines only call `.recover(` (an imported OpenZeppelin
  bundle) is kept too, as with TantinBridge.sol 0x023d7404c0ac6a88dd1c23d5ea9f0debdba5a925.
- terms, on the function name, case-insensitive: `claim`, `redeem`, `dispute`, `settle`, `slash`,
  `challenge`, `cashout`, or `withdraw` followed by `sig`, `voucher` or `receipt`.
- paths containing node_modules/, test/, mock, lib/, deps/, forge-std or @openzeppelin are dropped, after
  the term scan.

Writes address<TAB>path<TAB>function, the address as 0x lowercase hex, deduped across the whole run
(first occurrence kept), and prints the counts the README reports, dropped rows counted per address-file
row. The 2026-12-08 export behind the run cannot be re-created (the export grows daily). hits.tsv is the
list that was read for that snapshot, but it is not this script's full output for it: a re-run on a
slice of an older export found about 4% more addresses (README, "Method").
"""

import argparse
import re

import duckdb

BUCKET = "sourcify-production-parquet-export"
PREFIX = "v2"

RECOVER_SQL = r"regexp_matches(content, 'recover\s*\(', 'i')"
FUNCTION = re.compile(r"(?i)\bfunction\s+([A-Za-z_$][A-Za-z0-9_$]*)\s*\(")
TERMS = [
    ("claim", re.compile(r"(?i)claim")),
    ("redeem", re.compile(r"(?i)redeem")),
    ("dispute", re.compile(r"(?i)dispute")),
    ("settle", re.compile(r"(?i)settle")),
    ("slash", re.compile(r"(?i)slash")),
    ("challenge", re.compile(r"(?i)challenge")),
    ("withdraw+sig", re.compile(r"(?i)withdraw.*(sig|voucher|receipt)")),
    ("cashout", re.compile(r"(?i)cashout")),
]
EXCLUDED = ("node_modules/", "test/", "mock", "lib/", "deps/", "forge-std", "@openzeppelin")


def join_sql(export: str) -> str:
    base = f"{export}/{PREFIX}"
    return f"""
        SELECT '0x' || lower(hex(d.address)) AS address, ccs.path AS path, s.content AS content
        FROM '{base}/contract_deployments/*.parquet' d
        JOIN '{base}/verified_contracts/*.parquet' vc ON vc.deployment_id = d.id
        JOIN '{base}/compiled_contracts_sources/*.parquet' ccs ON ccs.compilation_id = vc.compilation_id
        JOIN '{base}/sources/*.parquet' s ON s.source_hash = ccs.source_hash
        WHERE d.chain_id = 1 AND {RECOVER_SQL}
    """


def term_hits(name: str) -> list[str]:
    return [label for label, rx in TERMS if rx.search(name)]


def excluded(path: str) -> bool:
    low = path.lower()
    return any(part in low for part in EXCLUDED)


def scan(
    rows: list[tuple[str, str, str]],
    seen: set[tuple[str, str, str]],
    dropped: set[tuple[str, str]],
) -> list[tuple[str, str, str]]:
    """One batch: function names in each text, term filter, path exclusions, dedupe. `seen` and
    `dropped` are shared by every batch, so a triple is kept once across the whole run and
    `dropped` collects the address-file rows with a term match that the exclusions removed.
    Returns the hits new in this batch."""
    matched: list[tuple[str, str, str]] = []
    for address, path, content in rows:
        names = set(FUNCTION.findall(content))
        for name in names:
            if not term_hits(name):
                continue
            if excluded(path):
                dropped.add((address, path))
                continue
            hit = (address, path, name)
            if hit not in seen:
                seen.add(hit)
                matched.append(hit)
    return matched


def counts(hits: list[tuple[str, str, str]]) -> dict[str, int]:
    out = {label: 0 for label, _ in TERMS}
    two = 0
    for _, _, name in hits:
        got = term_hits(name)
        for label in got:
            out[label] += 1
        if len(got) >= 2:
            two += 1
    out["two-term"] = two
    return out


def main() -> None:
    ap = argparse.ArgumentParser(description="The PQ-15 verified-source name search (#3512).")
    ap.add_argument("--export", default=f"s3://{BUCKET}", help="base path of the parquet export")
    ap.add_argument("--out", default="hits.tsv")
    args = ap.parse_args()

    con = duckdb.connect()
    con.execute("INSTALL httpfs; LOAD httpfs;")
    con.execute(
        "CREATE SECRET sourcify_export (TYPE s3, PROVIDER config, KEY_ID '', SECRET '', "
        "ENDPOINT 'storage.googleapis.com', URL_STYLE 'path');"
    )
    cur = con.execute(join_sql(args.export))
    hits: list[tuple[str, str, str]] = []
    seen: set[tuple[str, str, str]] = set()
    dropped: set[tuple[str, str]] = set()
    while batch := cur.fetchmany(10000):
        hits.extend(scan(batch, seen, dropped))

    with open(args.out, "w", encoding="utf-8") as f:
        f.write("address\tpath\tfunction\n")
        for address, path, name in hits:
            f.write(f"{address}\t{path}\t{name}\n")

    pairs = {(address, path) for address, path, _ in hits}
    addresses = {address for address, _, _ in hits}
    print(f"hits (deduped triples): {len(hits)}")
    print(f"address-file pairs: {len(pairs)}")
    print(f"addresses: {len(addresses)}")
    print(f"address-file rows dropped on excluded paths: {len(dropped)}")
    for label, n in counts(hits).items():
        print(f"{label}: {n}")


if __name__ == "__main__":
    main()
