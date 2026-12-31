"""The queue tools on scratch rows, offline: what a lane does to a row, and what must survive it.

    ... -m review.selftest

Works in a temporary review/work with a database of its own scratch rows; reads no node (the checks' runs and the
dossier are stubbed) and writes nothing in the registry.
"""

import io
import json
import sqlite3
import sys
import tempfile
from contextlib import contextmanager, redirect_stdout
from pathlib import Path

from . import refute as F
from . import rows as R
from . import sheet as T
from . import submit as S

ADDRESS = "0x" + "5e1f7e57" * 5
WHO = "reader-selftest"
CHECKS = [{"id": "src", "ref": "https://github.com/example/selftest/tree/" + "0" * 40, "says": "a scratch check"}]
REMOVAL = {"verdict": "not-affected", "disproof": {"text": "A scratch disproof, long enough for the draft's shape rules.", "checks": ["src"], "rests_on": "code"},
           "questions": [], "checks": CHECKS}


def scratch() -> None:
    """A temporary work folder and database for every tool, so nothing here touches a reader's clone."""
    work = Path(tempfile.mkdtemp(prefix="review-selftest-"))
    R.WORK = S.WORK = work
    R.HELD = work / "held"  # save() keeps settled-but-unfiled rows here; never the clone's review/held/
    c = sqlite3.connect(work / "state.db")
    c.executescript(R.SCHEMA)
    c.close()
    S.dossier = F.dossier = lambda key: {"key": key, "scan": {}, **ROWS.get(key, {})}
    S.run_checks = F.run_checks = lambda draft, d: ([], [{"id": x["id"], "says": x.get("says"), "status": "ok", "found": "-"} for x in draft.get("checks") or []])
    S.validate = lambda *a: []
    S.verify.nf.verification = lambda a: (True, "Scratch")  # offline: what a source site says of an address


ROWS: dict = {}


def row(issue: str) -> str:
    """A scratch row of this reader, taken, with its folder."""
    key = f"{issue}|{ADDRESS}"
    r = {"key": key, "src": "triage", "issue": issue, "address": ADDRESS, "wave": 1, "ord": 10 ** 9 + len(ROWS), "old_sev": "LOW", "copies": 1}
    R.rows()[key] = r
    ROWS[key] = {"row": r, "facts": {"name": "Scratch", "verified": True, "proxy_of": None, "code_hash": "0x" + "00" * 32, "value_usd": 0,
                                    "upgradeable": "no", "admin": None}, "implementation": None, "use": {}}
    R.db().execute("INSERT INTO rows (key, src, issue, address, wave, ord, state, who) VALUES (?, ?, ?, ?, 1, ?, 'taken', ?)",
                   (key, "triage", issue, ADDRESS, r["ord"], WHO))
    S.out_dir(key).mkdir(parents=True)
    return key


def run(main, *argv: str) -> None:
    old, sys.argv = sys.argv, ["selftest", *argv]
    try:
        main()
    finally:
        sys.argv = old


def submit(key: str, draft: dict) -> None:
    """An author submits under a name of its own, not its reader's (README's loop)."""
    (S.out_dir(key) / "draft.json").write_text(json.dumps(draft))
    run(S.main, key, "--who", "a-selftest")


def answer(key: str, verdict: str) -> dict:
    ref = {"parts": [{"part": "disproof", "holds": verdict == "agree", "why": "read the scratch disproof and its check"}],
           "attempts": {k: {"result": "does-not-apply", "note": "a scratch row: nothing of this kind"} for k in F.REMOVAL},
           "verdict": verdict, "objections": [] if verdict == "agree" else ["disproof: a scratch objection"], "checks": []}
    (S.out_dir(key) / "refute.json").write_text(json.dumps(ref))
    run(F.main, key, "--who", "r-selftest")
    return ref


def settle(key: str, outcome: str, note: str = "") -> None:
    run(T.main, "settle", key, "--as", outcome, "--who", WHO, "--note", note)


def state(key: str) -> tuple:
    return R.db().execute("SELECT state, outcome FROM rows WHERE key = ?", (key,)).fetchone()


def settled_before_second_refuter():
    """A removal settled on its first refuter's agreement stays settled when its second refuter agrees (README, held/);
    a second refuter who disagrees sends it back to the reader."""
    for verdict, expected in (("agree", ("settled", "removed")), ("disagree", ("refuted", "removed"))):
        key = row(f"selftest-second-{verdict}")
        submit(key, REMOVAL)
        answer(key, "agree")
        settle(key, "removed")
        first = R.WORK / "refute1" / S.out_dir(key).name
        first.mkdir(parents=True)
        (S.out_dir(key) / "refute.json").rename(first / "refute.json")
        answer(key, verdict)
        assert state(key) == expected, f"second refuter {verdict}s after the settle: row is {state(key)}, expected {expected}"


def reopened_keeps_refutation():
    """Submitting a reopened row keeps its refuter's answer as refute-before-edit.json; after a redo it is stale and goes."""
    key = row("selftest-reopen")
    submit(key, REMOVAL)
    ref = answer(key, "agree")
    settle(key, "removed")
    T.reopen(key, WHO, "a scratch reopen")
    submit(key, dict(REMOVAL, disproof=dict(REMOVAL["disproof"], text=REMOVAL["disproof"]["text"] + " Corrected.")))
    kept = S.out_dir(key) / "refute-before-edit.json"
    assert kept.exists() and json.loads(kept.read_text()) == ref, "submit on a reopened row lost refute.json"
    settle(key, "removed", "the scratch correction resolves nothing the refuter raised")
    assert state(key) == ("settled", "removed"), state(key)
    key = row("selftest-redo")
    submit(key, REMOVAL)
    answer(key, "disagree")
    settle(key, "redo", "a scratch redo")
    submit(key, REMOVAL)
    assert not any((S.out_dir(key) / f).exists() for f in ("refute.json", "refute-before-edit.json")), "a redo's old refutation survived submit"


def refuter_cannot_overwrite_the_draft():
    """While a refuter judges an accepted draft, submit refuses to replace it; a reader's --correct may (README)."""
    key = row("selftest-refuter-submit")
    submit(key, REMOVAL)
    kept = (S.out_dir(key) / "draft.json").read_text()
    (S.out_dir(key) / "refuter-draft.json").write_text(json.dumps(dict(REMOVAL, disproof=dict(REMOVAL["disproof"], text=REMOVAL["disproof"]["text"] + " The refuter's."))))
    try:
        run(S.main, key, "--who", "r-selftest", "--draft", str(S.out_dir(key) / "refuter-draft.json"))
    except SystemExit as e:
        assert "review.refute" in str(e), f"the refusal does not name review.refute: {e}"
    else:
        raise AssertionError("submit let a refuter replace the accepted draft")
    assert (S.out_dir(key) / "draft.json").read_text() == kept, "the refused submit changed draft.json"
    answer(key, "disagree")
    corrected = dict(REMOVAL, disproof=dict(REMOVAL["disproof"], text=REMOVAL["disproof"]["text"] + " Corrected."))
    (S.out_dir(key) / "refute.json").rename(S.out_dir(key) / "refute-before-edit.json")
    (S.out_dir(key) / "draft.json").write_text(json.dumps(corrected))
    run(S.main, key, "--who", WHO, "--correct")
    assert json.loads((S.out_dir(key) / "draft.json").read_text()) == corrected, "the reader's --correct was not accepted"


def finding_draft(issue: str, pattern: str, **extra) -> dict:
    text = lambda t: {"text": t, "checks": ["src"]}
    return {"verdict": "finding", "pattern": pattern, "issue": issue, "severity": "INFORMATIONAL",
            "impact": "liveness", "evidence_level": "source", "title": "A scratch signer must rotate before moving to code",
            "justification": text("A scratch justification."), "action": text("Rotate the scratch signer first."),
            "whose": {"value": "users", "checks": ["src"]}, "what": [text("A scratch sentence.")],
            "evidence": [text("[A scratch bullet](https://example.org/selftest).")], "mechanism": "A scratch mechanism, forty characters or more.",
            "ruled_out": [], "questions": [], "checks": CHECKS, **extra}


def confirmed_value_needs_whose():
    """A draft that would render a confirmed card holding value with no `whose` is refused, as the gate's missing-whose
    would refuse it; a card holding nothing, or one with `whose`, is accepted."""
    for whose, usd, accepted in ((None, 1200, False), (None, 0, True), ({"value": "users", "checks": ["src"]}, 1200, True)):
        key = row(f"selftest-whose-{usd}-{bool(whose)}")
        ROWS[key]["facts"]["value_usd"] = usd
        try:
            submit(key, finding_draft("signed-4337-gas-limits", "PQ-18", whose=whose))
            got = True
        except SystemExit:
            got = False
        assert got == accepted, f"whose {whose}, usd {usd}: {'accepted' if got else 'refused'}"
        if not accepted:
            assert not (S.out_dir(key) / "finding.md").exists(), "a refused submit wrote finding.md"


def submit_keeps_related():
    """A link made with review.file --link (the draft's `related`) is in the finding submit writes."""
    key = row("rotate-signer-before-migrating")
    submit(key, finding_draft("rotate-signer-before-migrating", "PQ-17", related=["selftest-other-card"]))
    finding = (S.out_dir(key) / "finding.md").read_text()
    assert "\nrelated: [selftest-other-card]\n" in finding, "submit did not write the draft's related on one line, where review.file edits it"


def submit_reads_verification_live():
    """`contract.code` follows what the source sites say now of the code that runs when the dossier's cached flag says
    false: an older dossier with no implementation block, a stale flag in an implementation block, a 7702 delegation
    (no proxy_of; the delegate in the implementation block), and an address whose own source was verified after the
    dossier was cached (#730). A cached true stands when no site answers (an outage), so a verified contract is never
    written as bytecode (#956)."""
    impl = "0x" + "1a2b3c4d" * 5
    old = S.verify.nf.verification
    try:
        for issue, shape in (("signer-upgrade-only", "no-block"), ("fixed-signer", "stale-block"), ("7702-own-key-only", "7702"),
                             ("signed-shortcut-lost", "own")):
            key = row(issue)
            facts = ROWS[key]["facts"]
            facts.update(verified=False, proxy_of=None if shape in ("own", "7702") else impl)
            if shape in ("stale-block", "7702"):
                ROWS[key]["implementation"] = {"address": impl, "facts": {"verified": False, "code_hash": "0x" + "00" * 32}}
            if shape == "7702":
                facts["delegation"] = impl
            target = ADDRESS if shape == "own" else impl
            S.verify.nf.verification = lambda a, t=target: (a == t, None)
            submit(key, finding_draft(issue, "PQ-17"))
            finding = (S.out_dir(key) / "finding.md").read_text()
            assert "\n  code: verified\n" in finding, f"{shape}: submit wrote a cached `verified: false` for code a source site verifies"
            assert f"{target}#code" in finding, f"{shape}: code_url does not point at the code that runs"
        key = row("wallets-fixed-signers")
        ROWS[key]["facts"].update(verified=True, proxy_of=None)
        S.verify.nf.verification = lambda a: (False, "")  # every source site down
        submit(key, finding_draft("wallets-fixed-signers", "PQ-17"))
        assert "\n  code: verified\n" in (S.out_dir(key) / "finding.md").read_text(), "an outage turned a cached verified contract into bytecode"
    finally:
        S.verify.nf.verification = old


def clean_leaves_no_pointer():
    """`rows.clean` (what `review.rows save` writes) leaves no private file name and no half-cut path, whatever the clone
    the note was written in (qu0b on #952: `review2/` forms kept their file name, or left "Held. md)")."""
    for note in ("Held for a private lead in review2/work/disclosures/x-lead.md.", "see review2/work/disclosures/abc-lead.md for it",
                 "Held for a private lead (review2/work/disclosures/y-lead.md).", "Held for the owner: see review/work/disclosures/a-lead.md (maintainer's clone)."):
        out = R.clean(note)
        assert "disclosures" not in out and "-lead.md" not in out and " md" not in out and "private" not in out, f"{note!r} -> {out!r}"


@contextmanager
def queue_files():
    """An isolated queue and real Git ref, with invented rows only."""
    import gzip
    import subprocess
    from unittest.mock import patch
    with tempfile.TemporaryDirectory(prefix="review-selftest-queue-") as tmp:
        reg = Path(tmp)
        here = reg / "review"
        here.mkdir()
        paths = {"REGISTRY": reg, "HERE": here, "WORK": here / "work", "DATA": here / "data",
                 "QUEUE": here / "queue.tsv", "LEDGER": here / "ledger.tsv", "ADDED": here / "added.jsonl",
                 "STATE": here / "state", "STEPS": here / "ledger", "ADDS": here / "added",
                 "HELD": here / "held", "LANES": here / "lanes.tsv", "_ROWS": {}}
        with patch.multiple(R, **paths):
            R.DATA.mkdir()
            with gzip.open(R.DATA / "rows.jsonl.gz", "wt") as f:
                f.write("")
            R.LANES.write_text(f"who\tfirst\tlast\n{WHO}\t1\t10\nother-reader\t11\t20\n")
            def git(*args):
                return subprocess.run(["git", "-C", str(reg), *args], check=True, capture_output=True, text=True).stdout
            git("init", "-q")
            git("config", "user.name", "Selftest")
            git("config", "user.email", "selftest@example.invalid")
            git("config", "commit.gpgsign", "false")
            yield git


def save_keeps_neutral_notes():
    """Every step and added-row note stays neutral, on repeat saves and in a fresh database; other rows stay intact."""
    for who in (WHO, "shared-reader"):
        with queue_files():
            c = R.db()
            added = R.ADDS / f"{who}.jsonl" if who == WHO else R.ADDED
            ledger = R.STEPS / f"{who}.tsv" if who == WHO else R.LEDGER
            records = []
            for i, (note, outcome) in enumerate(((R.NEUTRAL, "question"), ("a check cannot settle it", "question"),
                                                ("A scratch question remains.", "question"), ("a check cannot settle it", "kept")), 1):
                key = f"scratch-{i}|{ADDRESS}"
                records.append({"key": key, "src": "review", "issue": "scratch", "address": ADDRESS,
                                "wave": 1, "ord": i, "who": who, "old_note": "Invented addition note."})
                c.execute("INSERT INTO rows (key, wave, ord, state, who, outcome, reason) VALUES (?, 1, ?, 'settled', ?, ?, ?)",
                          (key, i, who, outcome, note))
                for n, (actor, step, result, detail) in enumerate(((who, "take", None, None),
                        ("a-scratch", "author", "kept", "Invented author note."),
                        ("r-scratch", "refuter", "agree", "Invented refuter note."), (who, "reader", outcome, note))):
                    c.execute("INSERT INTO ledger VALUES (?, ?, ?, ?, ?, ?)", (key, str(n), actor, step, result, detail))
            added.parent.mkdir(exist_ok=True)
            added.write_text("".join(json.dumps(r) + "\n" for r in records))
            other = R.STEPS / "other-reader.tsv"
            other.parent.mkdir(exist_ok=True)
            other.write_text(R.LEDGER_HEAD + "0\tother\tother-reader\ttake\t\tInvented other lane.\n")
            for fresh in (False, False, True):
                if fresh:
                    c.close()
                    (R.WORK / "state.db").unlink()
                R.save(who)
                got = R.steps({"": ledger.read_text()})
                assert len(got) == 16
                for entry in got:
                    if entry[1] in (f"scratch-1|{ADDRESS}", f"scratch-2|{ADDRESS}"):
                        assert entry[5] == R.NEUTRAL
                        if entry[3] in R.SUB:
                            assert entry[4] == "question"
                    elif entry[3] == "author":
                        assert entry[4:] == ["kept", "Invented author note."]
                notes = [json.loads(line)["old_note"] for line in added.read_text().splitlines()]
                assert notes == [R.NEUTRAL, R.NEUTRAL, "Invented addition note.", "Invented addition note."]
                assert other.read_text() == R.LEDGER_HEAD + "0\tother\tother-reader\ttake\t\tInvented other lane.\n"


def save_keeps_later_round():
    """Reopening a neutral question preserves later steps and reason, both before and after settling it kept."""
    for settled in (False, True):
        with queue_files():
            key = f"scratch-reopened|{ADDRESS}"
            c = R.db()
            c.execute("INSERT INTO rows (key, wave, ord, state, who, outcome, reason) VALUES (?, 1, 1, ?, ?, ?, ?)",
                      (key, "settled" if settled else "taken", WHO, "kept" if settled else None, "Invented later reason."))
            R.ADDS.mkdir()
            added = R.ADDS / f"{WHO}.jsonl"
            added.write_text(json.dumps({"key": key, "src": "review", "issue": "scratch-reopened", "address": ADDRESS,
                                         "wave": 1, "ord": 1, "who": WHO, "old_note": "Invented addition note."}) + "\n")
            early = [(WHO, "take", "", ""), ("a-scratch", "author", "kept", "Invented early note."),
                     (WHO, "reader", "question", R.NEUTRAL)]
            later = [(WHO, "reopen", "", "Invented reopen note."),
                     ("a-scratch", "author", "kept", "Invented later author note."),
                     ("r-scratch", "refuter", "agree", "Invented later refuter note.")]
            if settled:
                later += [(WHO, "reader", "kept", "Invented later reason."), (WHO, "file", "kept", "Invented file note.")]
            # Equal times make the insertion-order boundary observable, rather than relying on distinct seconds.
            for actor, step, outcome, detail in early + later:
                c.execute("INSERT INTO ledger VALUES (?, '1', ?, ?, ?, ?)", (key, actor, step, outcome, detail))
            for fresh in (False, False, True):
                if fresh:
                    c.close()
                    (R.WORK / "state.db").unlink()
                R.save(WHO)
                got = R.steps({"": (R.STEPS / f"{WHO}.tsv").read_text()})
                assert [x[2:] for x in got[len(early):]] == [list(x) for x in later], "later round was rewritten"
                if not settled:
                    assert all(x[5] == R.NEUTRAL for x in got[:len(early)]), "neutral settlement was not scrubbed"
                else:
                    assert [x[2:] for x in got[:len(early)]] == [list(x) for x in early]
                    assert json.loads(added.read_text())["old_note"] == "Invented addition note."
                queue = R.state({"": (R.STATE / f"{WHO}.tsv").read_text()})
                assert queue[key][7] == "Invented later reason.", "later reason was rewritten"


def sync_keeps_main_steps():
    """Matching steps take main's corrected cells, even empty ones; local-only steps and the session guard survive."""
    with queue_files() as git:
        c = R.db()
        key = f"scratch|{ADDRESS}"
        c.execute("INSERT INTO rows (key, wave, ord, state, who) VALUES (?, 1, 1, 'taken', ?)", (key, WHO))
        entries = [("0", key, WHO, "take", "", ""),
                   ("1", key, "a-scratch", "author", "question", "Invented main correction."),
                   ("2", key, "r-scratch", "refuter", "", "")]
        for at, key, who, step, _, _ in entries:
            c.execute("INSERT INTO ledger VALUES (?, ?, ?, ?, 'kept', 'Invented stale note.')", (key, at, who, step))
        local = ("3", key, WHO, "reader", "question", "Invented local question.")
        c.execute("INSERT INTO ledger VALUES (?, ?, ?, ?, ?, ?)", (local[1], local[0], *local[2:]))
        path = R.STEPS / f"{WHO}.tsv"
        path.parent.mkdir()
        path.write_text(R.LEDGER_HEAD + "".join("\t".join(x) + "\n" for x in entries))
        git("add", "review/ledger", "review/lanes.tsv")
        git("commit", "-qm", "Invented main ledger")
        for _ in range(2):
            run(R.main, "sync", "--who", WHO, "--ref", "HEAD")
            assert R.steps({"": path.read_text()}) == [list(x) for x in entries + [local]]
        with path.open("a") as f:
            f.write(f"4\t{key}\t{WHO}\treader\tquestion\tInvented other session.\n")
        git("add", "review/ledger")
        git("commit", "-qm", "Invented other session step")
        try:
            run(R.main, "sync", "--who", WHO, "--ref", "HEAD")
        except SystemExit as e:
            assert "another session uses your name" in str(e)
        else:
            assert False, "sync accepted an unknown step under the same reader name"


def submit_needs_the_row_held():
    """A row nobody holds is not authored: authored with no holder, it could never be claimed or settled (#818)."""
    key = row("signed-4337-gas-limits")
    R.db().execute("UPDATE rows SET state = 'todo', who = NULL WHERE key = ?", (key,))
    try:
        submit(key, finding_draft("signed-4337-gas-limits", "PQ-18"))
    except SystemExit as e:
        assert "take it first" in str(e), e
    else:
        raise AssertionError("submit authored a row nobody holds")
    assert state(key) == ("todo", None), state(key)


def covered_by_a_filed_card():
    """A row settles as covered by a card already filed for its address, by another lane or study, named by its id (#818)."""
    key = row("custody-wallets-fixed-signers")
    reg = Path(tempfile.mkdtemp(prefix="review-selftest-registry-"))
    (reg / "findings").mkdir()
    (reg / "findings" / "scratch-card.md").write_text(f"---\ncontract:\n  address: '{ADDRESS}'\n---\n")
    old, T.REGISTRY = T.REGISTRY, reg
    try:
        run(T.main, "settle", key, "--as", "covered", "--who", WHO, "--by", "scratch-card", "--note", "the filed card carries this fault")
    finally:
        T.REGISTRY = old
    assert state(key) == ("settled", "covered"), state(key)


def file_keeps_a_card_it_never_filed():
    """`review.file` never replaces a card the row did not file: a confirmed one, or one read at a later block (#900 over
    contract-42310a08's confirmed card); a candidate at the same or an earlier block, or the row's own card, may be filed."""
    from . import file as Fi
    card = Path(tempfile.mkdtemp(prefix="review-selftest-findings-")) / "scratch-card.md"
    key, c = "fixed-signer|" + ADDRESS, R.db()
    for status, block, expect in (("confirmed", 26438999, True), ("candidate", 26590000, True), ("candidate", 26438999, False)):
        card.write_text(f"---\nid: scratch-card\nstatus: {status}\nblock: {block}\n---\n")
        assert bool(Fi.overwrites(card, key, c, 26438999)) is expect, f"{status} at {block}: expected {'refused' if expect else 'allowed'}"
    card.write_text("---\nid: scratch-card\nstatus: confirmed\nblock: 26590000\n---\n")
    c.execute("INSERT INTO ledger VALUES (?, ?, ?, ?, ?, ?)", (key, "2026-12-10T00:00:00Z", WHO, "file", "kept", f"findings/{card.name}"))
    assert Fi.overwrites(card, key, c, 26438999) is None, "the row's own card, filed before, may be filed again"


def file_keeps_a_card_it_just_wrote():
    """A covered row whose old card has the name of the card that covers it, filed by a moved row of the same address,
    leaves that card in place: filed in the same run (#1461: the run wrote ecdsavalidator-d9ab5096-signed-shortcut-lost.md,
    then the covered row deleted it), or in an earlier run (#1561: lane reader-37's pool-4cecb7f9 card)."""
    from . import file as Fi
    card = f"---\nid: {{}}\nstatus: candidate\nblock: 1\ncontract:\n  address: '{ADDRESS}'\n---\n"
    stubs = {(Fi, "REGISTRY"): None, (Fi, "WORK"): R.WORK, (Fi, "ready"): lambda *a: None, (R, "save"): lambda who: "saved",
             (S, "shape"): lambda draft: ([], {}), (S, "render"): lambda *a: ("scratch-shared", card.format("scratch-shared"), {"id": "scratch-shared", "block": 1}),
             (S, "card"): lambda head, text: text, (Fi.verify_card, "stamped"): lambda text, *a: text}
    saved = {k: getattr(*k) for k in stubs}
    for runs in ("same", "two", "alone"):  # alone: no row filed the covering card (#1570)
        reg, who, c = Path(tempfile.mkdtemp(prefix="review-selftest-registry-")), f"reader-selftest-file-{runs}", R.db()
        (reg / "findings").mkdir()
        shared = "scratch-covering" if runs == "alone" else "scratch-shared"  # its own name: no earlier run's ledger line covers it
        for fid in ("scratch-moved-from", shared):
            (reg / "findings" / f"{fid}.md").write_text(card.format(fid))

        def settled(issue, outcome, old, reason):
            key = f"{issue}-{runs}|{ADDRESS}"
            R.rows()[key] = {"key": key, "src": "finding", "issue": issue, "address": ADDRESS, "old_path": f"findings/{old}.md"}
            c.execute("INSERT INTO rows (key, src, issue, address, wave, ord, state, who, settled_at, outcome, reason) VALUES (?, 'finding', ?, ?, 1, 0, 'settled', ?, ?, ?, ?)",
                      (key, issue, ADDRESS, who, issue, outcome, reason))
            R.log(c, key, who, "settle", outcome)
            S.out_dir(key).mkdir(parents=True, exist_ok=True)
            (S.out_dir(key) / "draft.json").write_text("{}")
            (S.out_dir(key) / "verify.json").write_text('{"model": "scratch"}')
        stubs[(Fi, "REGISTRY")] = reg
        try:
            for (m, name), v in stubs.items():
                setattr(m, name, v)
            if runs != "alone":
                settled("selftest-moved", "moved", "scratch-moved-from", None)
            if runs == "two":  # the moved row is filed first, alone; the covered row is settled and filed in a later run
                run(Fi.main, "--who", who)
            settled("selftest-covered", "covered", shared, f"by {shared}. scratch")
            run(Fi.main, "--who", who)
        finally:
            for (m, name), v in saved.items():
                setattr(m, name, v)
        assert (reg / "findings" / f"{shared}.md").exists(), f"{runs}: the covered row deleted the card that covers it"
        if runs != "alone":
            assert not (reg / "findings" / "scratch-moved-from.md").exists(), f"{runs} run(s): the moved row's old card stayed"


def removal_names_live_copies():
    """A removal that rests on this address not being in use, or on its own state, names the live addresses that run its
    code (copies_in_use, [] when none is live) and settles only once one of them has a row or a card (#4067); one that
    rests on the code settles as before, and a draft that says neither is refused."""
    key = row("selftest-live-unnamed")
    try:
        submit(key, dict(REMOVAL, disproof=dict(REMOVAL["disproof"], rests_on="not-in-use")))
    except SystemExit:
        pass
    assert state(key) == ("taken", None), f"a not-in-use removal that names no live copies was authored: {state(key)}"
    for rests_on, live in (("not-in-use", "0x" + "c0" * 20), ("state", "0x" + "c1" * 20)):
        key = row(f"selftest-live-{rests_on}")
        submit(key, dict(REMOVAL, disproof=dict(REMOVAL["disproof"], rests_on=rests_on), copies_in_use=[live]))
        answer(key, "agree")
        try:
            settle(key, "removed")
        except SystemExit:
            pass
        assert state(key)[0] == "refuted", f"rests on {rests_on}: removed while its live copy has no row ({state(key)})"
        R.db().execute("INSERT INTO rows (key, src, issue, address, wave, ord, state, outcome) VALUES (?, 'review', ?, ?, 1, ?, 'settled', 'removed')",
                       (f"{key.split('|')[0]}|{live}", key.split("|")[0], live, 10 ** 9 + 500 + len(rests_on)))
        try:
            settle(key, "removed")
        except SystemExit:
            pass
        assert state(key)[0] == "refuted", f"rests on {rests_on}: removed while its live copy's only row is itself removed ({state(key)})"
        R.db().execute("UPDATE rows SET state = 'todo', outcome = NULL WHERE address = ?", (live,))
        settle(key, "removed")
        assert state(key) == ("settled", "removed"), f"rests on {rests_on}: not removed once its live copy has a row ({state(key)})"
    key = row("selftest-live-none")
    submit(key, dict(REMOVAL, disproof=dict(REMOVAL["disproof"], rests_on="not-in-use"), copies_in_use=[]))
    answer(key, "agree")
    settle(key, "removed")
    assert state(key) == ("settled", "removed"), f"a removal that says no copy is live did not settle: {state(key)}"
    key = row("selftest-live-unsaid")
    submit(key, REMOVAL)
    answer(key, "agree")
    (S.out_dir(key) / "draft.json").write_text(json.dumps(dict(REMOVAL, disproof={k: v for k, v in REMOVAL["disproof"].items() if k != "rests_on"})))
    try:
        settle(key, "removed")
    except SystemExit:
        pass
    assert state(key)[0] == "refuted", f"a removal whose draft says nothing of what it rests on settled: {state(key)}"


def removal_by_recipe():
    """A removal recipe's row (stamped.json names one of review.sheet.REMOVERS) is settled removed on its disproof and a
    note, with no refuter, and review.file files it without one; a card recipe's stamp, or no note, settles nothing."""
    from . import file as Fi
    for recipe, note, expected in (("locked", "removed by the scratch recipe", ("settled", "removed")), ("locked", "", ("authored", None)),
                                   ("signer", "a card recipe's stamp", ("authored", None))):
        key = row(f"selftest-recipe-{recipe}-{bool(note)}")
        submit(key, REMOVAL)
        (S.out_dir(key) / "stamped.json").write_text(json.dumps({"recipe": recipe}))
        try:
            settle(key, "removed", note)
        except SystemExit:
            pass
        assert state(key) == expected, f"{recipe} stamp, note {note!r}: row is {state(key)}, expected {expected}"
    old, Fi.WORK = Fi.WORK, R.WORK
    try:
        assert Fi.ready(f"selftest-recipe-locked-True|{ADDRESS}", "removed", None, None) is None, "a recipe removal waits for refuters it never gets"
    finally:
        Fi.WORK = old


def locked_requires_clone_coverage():
    """A locked implementation is removed only after a negative search or a confirmed runner's own issue row."""
    from unittest.mock import patch
    from . import recipes as RC
    key = row("selftest-locked-coverage")
    d, folder = ROWS[key], S.out_dir(key)
    source = folder / "source" / ADDRESS / "Scratch.sol"
    source.parent.mkdir(parents=True)
    source.write_text("contract Scratch {\n"
                      f"    bytes32 constant INITIALIZABLE_STORAGE = {RC.V5_SLOT};\n"
                      "    function initialize() external {}\n}\n")
    clone, richer = "0x" + "ab" * 20, "0x" + "cd" * 20
    issue = d["row"]["issue"]
    searched = dict(proxies_here=0, run_by_proxy=0, run_by_delegate=0, run_by_7702=0)

    def rpc(method, args):
        assert args[-1] == RC.PIN, "a clone check is not pinned"
        if method == "eth_getStorageAt":
            return hex(2**64 - 1)
        if method == "eth_getBalance":
            return "0x0"
        assert method == "eth_getCode", method
        return "0x00" if args[0] == ADDRESS else "0x363d3d373d3d3d363d73" + ADDRESS[2:] + "5af43d82803e903d91602b57fd5bf3"

    with patch.object(RC.nf, "rpc", side_effect=rpc), patch.object(RC, "usd_of", side_effect=lambda a: 2 if a == richer else 1), \
         patch.object(RC, "run_by") as scan, patch.object(RC, "runners") as runners, patch.object(R, "rows", return_value={}) as queue:
        runners.return_value = []
        for result in (None, {**searched, "run_by_delegate": 1}):
            scan.return_value = result
            assert RC.locked(key, d, folder)[0] is None, "missing or positive search treated as no clone"
        scan.return_value = searched
        assert RC.locked(key, d, folder)[0] is not None, "a completed negative search stopped qualifying"
        runners.return_value = [(clone, "delegatecall")]
        assert RC.locked(key, d, folder)[0] is None, "implementation removed before its clone has a row"
        queue.return_value = {f"other-issue|{clone}": {}}
        assert RC.locked(key, d, folder)[0] is None, "a clone's unrelated issue hides this issue"
        queue.return_value = {f"{issue}|{clone}": {}}
        draft = RC.locked(key, d, folder)[0]
        assert draft and draft["copy_in_use"] == clone, "a confirmed clone with its own row should qualify"
        runners.return_value = [(clone, "delegatecall"), (richer, "delegatecall")]
        assert RC.locked(key, d, folder)[0] is None, "a different clone's row covers the richest runner"
        runners.return_value = [(clone, "delegatecall")]
        with patch.object(RC.nf, "rpc", side_effect=lambda m, a: "0x00" if m == "eth_getCode" else rpc(m, a)):
            assert RC.locked(key, d, folder)[0] is None, "a stale runner row qualifies without code at the block"


def locked_leaves_configured_code():
    """A locked implementation that its deployment can set up (a constructor that takes a parameter, calls a parent with
    arguments or does more than disable initializers; an immutable; a state variable's value) is left to a reader: it can
    work at its own address with its initializers disabled. UUPSUpgradeable's own `__self`, constants, and what comments
    and strings hold do not count; a parent in another file of the source does, even under an aliased import."""
    from unittest.mock import patch
    from . import recipes as RC
    key = row("selftest-locked-configured")
    d, folder = ROWS[key], S.out_dir(key)
    root = folder / "source" / ADDRESS
    root.mkdir(parents=True)
    rpc = lambda method, args: hex(2**64 - 1) if method == "eth_getStorageAt" else "0x0" if method == "eth_getBalance" else "0x00"
    searched = dict(proxies_here=0, run_by_proxy=0, run_by_delegate=0, run_by_7702=0)
    cases = (("", "", True), ("    address private immutable __self = address(this);\n", "", True),
             ("    address public immutable keeper;\n", "", False),
             ("    constructor(\n        address keeper_\n    ) { _disableInitializers(); }\n", "", False),
             ("    constructor() { _disableInitializers(); }\n", "", True),
             ("    constructor(/* none */) {}\n", "", True),
             ("    constructor() initializer {}\n", "", True),
             ("    constructor() { threshold = 7; }\n    uint256 threshold;\n", "", False),
             ("    constructor() ERC20(\"A\", \"B\") { _disableInitializers(); }\n", "", False),
             ("    uint256 threshold = 7;\n", "", False),
             ("    uint256 constant LIMIT = 7;\n    function f() external { uint256 x = 1; x; }\n", "", True),
             ('    string constant A = "/*"; address immutable keeper = address(1); string constant B = "*/";\n', "", False),
             ('    string constant S = "immutable constructor(address owner)";\n', "", True),
             ("    address immutable __self = address(this); address immutable keeper = address(1);\n", "", False),
             ("    /// @notice constructor (for proxy)\n    // address public immutable old;\n"
              "    /*\n     *     constructor(string memory name) {\n     */\n", "", True),
             ("", "contract Base { address immutable keeper = address(1); }\n", False))
    with patch.object(RC.nf, "rpc", side_effect=rpc), patch.object(RC, "run_by", return_value=searched), \
         patch.object(RC, "runners", return_value=[]), patch.object(R, "rows", return_value={}):
        for extra, base, removed in cases:
            (root / "Base.sol").write_text(base)
            (root / "Scratch.sol").write_text(('import {Base as B} from "./Base.sol";\ncontract Scratch is B {\n' if base else "contract Scratch {\n")
                                              + f"    bytes32 constant INITIALIZABLE_STORAGE = {RC.V5_SLOT};\n"
                                              + extra + "    function initialize() external {}\n}\n")
            card, why = RC.locked(key, d, folder)
            assert bool(card) == removed, f"{(extra or base).strip() or 'no constructor'}: {why}"


def sources_keep_their_names():
    """A dossier's sources written to disk keep their original names for `source` checks (`../`, `https://`)."""
    from unittest.mock import patch
    from . import dossier as DS
    from . import recipes as RC
    files = {"../lib/x.sol": "contract X {\n    function f() external {}\n}\n",
             "https://example.com/lib/y.sol": "contract Y {\n    function g() external {}\n}\n"}
    folder = Path(tempfile.mkdtemp(prefix="review-selftest-sources-"))
    with patch.object(DS.verify, "sources_of", return_value=files):
        assert DS.write_sources(folder, ADDRESS) == sorted(files)
        got = dict(RC.files_of(folder, ADDRESS))
        assert sorted(got) == sorted(files), f"files_of gives {sorted(got)}, not the original names"
        for name, text in files.items():
            assert got[name] == text.split("\n"), f"{name}: wrong text"
            check = {"id": "s", "source": ADDRESS, "file": name, "line": 2, "has": "function", "says": "-", "for": ["notes"]}
            status, found = DS.verify.run_check(check, 1, {})
            assert status == DS.verify.OK, f"a source check on {name} does not resolve: {found}"


def second_only_source_asked_again():
    """A dossier does not record the empty source of a negative from a second source alone (Blockscout gave no answer):
    the next run asks again (#4056). A negative every site gave is recorded."""
    from . import dossier as DS
    work, old_work = Path(tempfile.mkdtemp(prefix="review-selftest-dossier-")), DS.WORK
    try:
        DS.WORK = work
        for second_only, recorded in ((True, False), (False, True)):
            key = f"selftest-second-only-{second_only}|{ADDRESS}"
            folder = work / "dossier" / DS.key_dir(key)
            folder.mkdir(parents=True)
            (folder / "dossier.json").write_text(json.dumps({"row": {"address": ADDRESS}, "facts": {}, "implementation": None, "sources": {}}))
            (DS.verify.SECOND_ONLY_SOURCES.add if second_only else DS.verify.SECOND_ONLY_SOURCES.discard)(ADDRESS)
            DS.verify._SOURCES[ADDRESS] = {}
            DS.ensure(key)
            got = json.loads((folder / "dossier.json").read_text())["sources"]
            assert (ADDRESS in got) == recorded, f"second-only {second_only}: the empty source is {'' if ADDRESS in got else 'not '}recorded"
    finally:
        DS.WORK = old_work
        DS.verify._SOURCES.pop(ADDRESS, None)
        DS.verify.SECOND_ONLY_SOURCES.discard(ADDRESS)


def set_aside_unreviewed():
    """The unreviewed recipe sets aside only an idle row whose code the source sites say has no verified source (an outage
    is not read as no source; Etherscan, asked with its key, counts only for the address's own source: #5564) and that no card, triage entry or list of copies names, in any file or case, by its
    address or its logic's (#1301); only its stamp, with a note, settles a row unreviewed, and a requeue drops the stamp."""
    from . import recipes as RC
    key = row("selftest-unreviewed")
    d, folder, old, old_get, old_corpus = {"scan": {}, **ROWS[key]}, S.out_dir(key), RC.no_source, RC.nf.http_get, RC._CORPUS
    old_key = RC.nf.etherscan_key
    try:
        RC.nf.etherscan_key = lambda: ""
        RC._CORPUS = b""  # nothing names the scratch address
        unverified, verified = (200, {"deployed_bytecode": "0x00"}), (200, {"deployed_bytecode": "0x00", "is_verified": True})
        for sourcify, blockscout, expected in (((404, {"match": None}), unverified, True), ((200, {"match": "match"}), None, False),
                                               ((404, {"match": None}), verified, False), ((429, None), unverified, None),
                                               ((404, {"match": None}), (502, None), None), ((404, {"match": None}), (200, {}), None),
                                               ((404, {"match": None}), TimeoutError("scratch"), None)):
            def get(url, s=sourcify, b=blockscout):
                if isinstance(answer := s if "sourcify" in url else b, Exception):
                    raise answer
                return answer
            RC.nf.http_get = get
            assert RC.no_source(ADDRESS) is expected, f"Sourcify {sourcify}, Blockscout {blockscout}: no source is {RC.no_source(ADDRESS)}"
        said = lambda **item: (200, {"status": "1", "result": [{"SourceCode": "contract C {}", **item}]})  # noqa: E731
        own, twin, itself = said(SimilarMatch=""), said(SimilarMatch="0x" + "ab" * 20), said(SimilarMatch=ADDRESS.upper().replace("X", "x"))
        none, limited = said(SourceCode=""), (200, {"status": "0", "message": "NOTOK", "result": "Max rate limit reached"})
        missing, matched, down = (404, {"match": None}), (200, {"match": "match"}), (429, None)
        for has_key, etherscan, sourcify, blockscout, expected in (
                (True, own, missing, unverified, False), (True, itself, missing, unverified, False),  # its own source: requeued
                (True, own, down, unverified, False),
                (True, twin, missing, unverified, True), (True, twin, missing, verified, True),  # a twin's: stays set aside
                (True, twin, down, unverified, None),
                (True, none, missing, unverified, True), (True, none, missing, verified, False),
                (True, limited, missing, unverified, None), (True, TimeoutError("scratch"), missing, unverified, None),
                (True, limited, matched, unverified, False),
                (False, own, missing, unverified, True), (False, twin, missing, verified, False)):  # no key: never asked
            def get(url, e=etherscan, s=sourcify, b=blockscout, has_key=has_key):
                assert has_key or "etherscan" not in url, "Etherscan asked without a key"
                if isinstance(answer := e if "etherscan" in url else s if "sourcify" in url else b, Exception):
                    raise answer
                return answer
            RC.nf.http_get, RC.nf.etherscan_key = get, lambda has_key=has_key: "test-key" if has_key else ""
            got = RC.no_source(ADDRESS)
            assert got is expected, f"key {has_key}, Etherscan {etherscan}, Sourcify {sourcify}, Blockscout {blockscout}: no source is {got}"
            assert bool(RC.unreviewed(key, d, folder)[0]) == (expected is True), f"set aside is not {expected is True}, Etherscan {etherscan}"
        for answer, fits in ((True, True), (None, False), (False, False)):
            RC.no_source = lambda a, answer=answer: answer
            assert bool(RC.unreviewed(key, d, folder)[0]) == fits, f"source sites answer {answer}: set aside is {not fits}"
        RC.no_source = lambda a: True
        for change in ({"use": {"calls_in_90_days": {"transactions": 2}}}, {"facts": {**d["facts"], "eth": 1}},
                       {"facts": {**d["facts"], "tokens_held": ["0x" + "ab" * 20]}}, {"row": {**d["row"], "src": "review"}},
                       {"use": {"recoveries_to_block_24_7m": {"last_block": 20_000_000}}}):
            assert RC.unreviewed(key, {**d, **change}, folder)[0] is None, f"set aside although {change}"
        logic = "0x" + "10c1c" * 8
        root = Path(tempfile.mkdtemp(prefix="review-selftest-cards-"))
        for where, text in (("findings/proxy-card.md", f"  proxy_of: '0x{logic[2:].upper()}'\n"),
                            ("triage/pair-entry.md", f"token1: {ADDRESS.upper()}\n"), ("studies/s/results/copies/f.txt", "0x" + "ab" * 20 + "\n")):
            (root / where).parent.mkdir(parents=True, exist_ok=True)
            (root / where).write_text(text)
        RC._CORPUS = RC.corpus(root)
        assert RC.named(ADDRESS) and RC.named(logic) and RC.named("0x" + "AB" * 20) and not RC.named("0x" + "cd" * 20), "a card file not read"
        assert RC.unreviewed(key, d, folder)[0] is None, "set aside although a triage entry of another contract names it"
        RC._CORPUS = RC.corpus(root).replace(ADDRESS[2:].encode(), b"")
        assert RC.unreviewed(key, {**d, "implementation": {"address": logic}}, folder)[0] is None, "set aside although a card names its logic"
        RC._CORPUS = b""
    finally:
        RC.no_source, RC.nf.http_get, RC._CORPUS = old, old_get, old_corpus
        RC.nf.etherscan_key = old_key
    for stamp, note in ((None, "set aside"), ("locked", "set aside"), ("unreviewed", "")):
        (S.out_dir(key) / "stamped.json").unlink(missing_ok=True)
        if stamp:
            (S.out_dir(key) / "stamped.json").write_text(json.dumps({"recipe": stamp}))
        try:
            settle(key, "unreviewed", note)
        except SystemExit:
            pass
        assert state(key) == ("taken", None), f"settled unreviewed with stamp {stamp} and note {note!r}"
    settle(key, "unreviewed", "set aside by the scratch recipe")
    assert state(key) == ("settled", "unreviewed"), f"the recipe's stamp and a note leave the row {state(key)}"
    RC.requeue({key: "a scratch reason"}, WHO)
    assert state(key) == ("todo", None) and not (S.out_dir(key) / "stamped.json").exists(), "a requeued row keeps its state or its stamp"


def trusted_needs_a_card_recipe():
    """A row settles trusted on a recipe's stamp only when a card recipe wrote it, never on a removal's or a set-aside's (#1301)."""
    for stamp, expected in (("unreviewed", ("taken", None)), ("locked", ("taken", None)), (None, ("taken", None)),
                            ("signer", ("settled", "trusted"))):
        key = row(f"selftest-trusted-{stamp}")
        (S.out_dir(key) / "draft.json").write_text(json.dumps({"verdict": "finding"}))
        (S.out_dir(key) / "finding.md").write_text("a scratch card")
        if stamp:
            (S.out_dir(key) / "stamped.json").write_text(json.dumps({"recipe": stamp}))
        try:
            settle(key, "trusted", "a scratch note")
        except SystemExit:
            pass
        assert state(key) == expected, f"stamp {stamp}: row is {state(key)}, expected {expected}"


def copy_question():
    """A copy (review.rows copies) has no refuter: once its author's draft exists it settles as a question with a note,
    as it settles trusted or removed; with no draft or no note it settles nothing, and a row that is no copy still waits
    for its refuter."""
    for name, copy, draft, note, expected in (("copy", True, True, "Not settled here; released unsettled.", ("settled", "question")),
                                              ("copy-no-note", True, True, "", ("authored", None)),
                                              ("copy-no-draft", True, False, "a scratch note", ("taken", None)),
                                              ("not-a-copy", False, True, "a scratch note", ("authored", None))):
        key = row(f"selftest-question-{name}")
        if copy:
            R.rows()[key]["copy_of"] = "scratch-parent"
        if draft:
            submit(key, REMOVAL)
        try:
            settle(key, "question", note)
        except SystemExit:
            pass
        assert state(key) == expected, f"{name}: row is {state(key)}, expected {expected}"


def redone_recipe_needs_a_new_stamp():
    """A card recipe's row that is reopened or requeued loses the recipe's stamp: settling it trusted again waits for a
    recipe to stamp it again, so a reader's redo never settles on the old stamp with no refuter (#1415)."""
    stale = []
    for how in ("reopen", "requeue"):
        key = row(f"selftest-restamp-{how}")
        out = S.out_dir(key)
        (out / "draft.json").write_text(json.dumps({"verdict": "finding"}))
        (out / "finding.md").write_text("a scratch card")
        (out / "stamped.json").write_text(json.dumps({"recipe": "signer"}))
        settle(key, "trusted", "a scratch recipe card")
        assert state(key) == ("settled", "trusted"), state(key)
        if how == "reopen":
            T.reopen(key, WHO, "a scratch reopen")
        else:
            held = R.HELD / R.key_dir(key) / "out" / "stamped.json"  # the copy save() keeps for a fresh clone
            held.parent.mkdir(parents=True, exist_ok=True)
            held.write_text(json.dumps({"recipe": "signer"}))
            R.cmd_requeue(R.argparse.Namespace(keys=key, who=WHO, note="a scratch requeue"))
            if held.exists():
                stale.append("requeue: the held copy of the stamp survives, so a fresh clone's load restores it")
            R.db().execute("UPDATE rows SET state = 'taken', who = ? WHERE key = ?", (WHO, key))  # a reader takes it again
        try:
            settle(key, "trusted", "a scratch redo")
        except SystemExit:
            pass
        if state(key) != ("taken", None):
            stale.append(f"{how}: settled {state(key)} on the old recipe stamp")
            continue
        (out / "stamped.json").write_text(json.dumps({"recipe": "signer"}))
        settle(key, "trusted", "stamped again")
        assert state(key) == ("settled", "trusted"), f"{how}: a new stamp leaves the row {state(key)}"
    assert not stale, "; ".join(stale)


def recipes_defer_unestablished_ownership():
    """Positive and unknown value must defer, rather than treating a missing value as zero."""
    from unittest.mock import patch
    from . import recipes as P

    for name in ("shortcut", "signer"):
        for usd in (1, None, "missing"):
            key = row(f"selftest-whose-{name}-{usd}")
            d, folder = ROWS[key], S.out_dir(key)
            d["facts"]["value_usd"] = usd
            if usd == "missing":
                del d["facts"]["value_usd"]
            R.db().execute("UPDATE rows SET state = 'todo', who = NULL WHERE key = ?", (key,))
            with patch.object(P, "prepare", return_value=(d, folder)):
                for dry in (True, False):
                    result = P.one(name, key, WHO, dry=dry)
                    assert result.startswith("rejected: whose:"), result
                    assert state(key) == ("todo", None), state(key)
                    assert not list(folder.iterdir()), "a deferred row must have no draft or recipe stamp"


def recipes_file_zero_value_without_whose():
    """Both recipes retain the old zero-value draft and file it with no ownership judgment (#2296)."""
    from unittest.mock import patch
    from . import recipes as P, signer as SG, file as Fi

    for name, module, reader, pattern in (("shortcut", P, "unqualified_shortcut", "PQ-19"),
                                          ("signer", SG, "unqualified_signer", "PQ-17")):
        key = row("selftest-zero-" + name)
        d, folder = ROWS[key], S.out_dir(key)
        legacy = finding_draft(P.RECIPES[name][0], pattern, whose=None)
        with patch.object(module, reader, return_value=(legacy, "fits")), \
             patch.object(P, "prepare", return_value=(d, folder)):
            assert P.one(name, key, WHO, dry=True).startswith("fits:")
            draft, why = P.RECIPES[name][1](key, d, folder)
        assert draft is not None, why
        assert draft["whose"] is None
        submit(key, draft)
        (folder / "stamped.json").write_text(json.dumps({"recipe": name}))
        settle(key, "trusted", "zero-value recipe card")
        who = WHO + "-zero-" + name
        R.db().execute("UPDATE rows SET who = ? WHERE key = ?", (who, key))
        (folder / "verify.json").write_text('{"model": "scratch"}')
        registry = Path(tempfile.mkdtemp(prefix="review-selftest-zero-"))
        (registry / "findings").mkdir()
        with patch.object(Fi, "REGISTRY", registry), patch.object(Fi, "WORK", R.WORK), \
             patch.object(Fi, "ready", return_value=None), patch.object(R, "save", return_value="saved"), \
             patch.object(Fi.verify_card, "stamped", side_effect=lambda text, *a: text):
            run(Fi.main, "--who", who)
        cards = list((registry / "findings").glob("*.md"))
        assert len(cards) == 1, cards
        card = Fi.yaml.safe_load(cards[0].read_text().split("---", 2)[1])
        assert card["status"] == "confirmed", card["status"]
        assert card["value"]["usd"] == 0 and card["value"].get("whose") is None, card["value"]


def scratch_card(fid: str, address: str = ADDRESS, related=()) -> str:
    return f"---\nid: {fid}\nstatus: candidate\nblock: 1\ncontract:\n  address: '{address}'\nrelated: [{', '.join(related)}]\n---\n"


@contextmanager
def filing(tag: str):
    """`review.file` on scratch rows, in a scratch registry that has findings/ and fixed/. Gives the registry; `file`,
    which settles a row as kept on a card of the given id and `related`, files it and returns its key (`old=True` gives
    the row an `old_path` of that same id's card); and `sweep`, which moves a card to fixed/ as tools/fixed.py does."""
    from unittest.mock import patch
    from . import file as Fi
    reg, who, c = Path(tempfile.mkdtemp(prefix="review-selftest-registry-")), f"reader-selftest-{tag}", R.db()
    for d in ("findings", "fixed"):
        (reg / d).mkdir()

    def file(issue: str, fid: str, related=(), old: bool = False) -> str:
        key = f"{issue}|{ADDRESS}"
        if key not in R.rows():
            R.rows()[key] = {"key": key, "src": "finding" if old else "review", "issue": issue, "address": ADDRESS,
                             "old_path": f"findings/{fid}.md" if old else None}
            c.execute("INSERT INTO rows (key, src, issue, address, wave, ord, state, who, settled_at, outcome) VALUES (?, ?, ?, ?, 1, 0, 'settled', ?, ?, 'kept')",
                      (key, R.rows()[key]["src"], issue, ADDRESS, who, R.now()))
            S.out_dir(key).mkdir(parents=True)
            (S.out_dir(key) / "verify.json").write_text('{"model": "scratch"}')
        R.log(c, key, who, "settle", "kept")
        (S.out_dir(key) / "draft.json").write_text(json.dumps({"id": fid, "related": list(related)}))
        run(Fi.main, "--who", who)
        return key

    def sweep(fid: str) -> None:
        (reg / "findings" / f"{fid}.md").rename(reg / "fixed" / f"{fid}.md")
    render = lambda draft, d, backs: (draft["id"], scratch_card(draft["id"], related=draft["related"]), {"id": draft["id"], "block": 1})
    with patch.object(Fi, "REGISTRY", reg), patch.object(Fi, "WORK", R.WORK), patch.object(Fi, "ready", return_value=None), \
         patch.object(R, "save", return_value="saved"), patch.object(S, "shape", return_value=([], {})), patch.object(S, "render", render), \
         patch.object(S, "card", lambda head, text: text), patch.object(Fi.verify_card, "stamped", lambda text, *a: text):
        yield reg, file, sweep


def cards(reg: Path) -> list[str]:
    return sorted(str(p.relative_to(reg)) for p in reg.rglob("*.md"))


def file_keeps_links_to_a_fixed_card():
    """A card that tools/fixed.py moved to fixed/ is still filed: filing a card related to it writes the link into both
    cards and deletes neither (also when the moved card has the name of its row's old file)."""
    with filing("fixed-links") as (reg, file, sweep):
        file("selftest-swept", "scratch-swept", old=True)
        sweep("scratch-swept")
        file("selftest-linked", "scratch-linked", related=["scratch-swept"])
        assert cards(reg) == ["findings/scratch-linked.md", "fixed/scratch-swept.md"], cards(reg)
        assert "\nrelated: [scratch-linked]\n" in (reg / "fixed" / "scratch-swept.md").read_text(), "the card in fixed/ did not get the link back"
        assert "\nrelated: [scratch-swept]\n" in (reg / "findings" / "scratch-linked.md").read_text(), "the link to a card in fixed/ was dropped"


def refiling_replaces_a_fixed_card():
    """A row filed again after its card moved to fixed/ leaves one card of that id, in findings/: filed under the same id,
    or (its old card in fixed/ left behind) under another, which a card of fixed/ that named it follows."""
    with filing("fixed-again") as (reg, file, sweep):
        file("selftest-again", "scratch-again")
        sweep("scratch-again")
        file("selftest-again", "scratch-again")
        assert cards(reg) == ["findings/scratch-again.md"], cards(reg)
        file("selftest-names", "scratch-names", related=["scratch-again"])
        sweep("scratch-again")
        sweep("scratch-names")
        file("selftest-again", "scratch-renamed")
        assert cards(reg) == ["findings/scratch-renamed.md", "fixed/scratch-names.md"], cards(reg)
        assert "\nrelated: [scratch-renamed]\n" in (reg / "fixed" / "scratch-names.md").read_text(), "a card in fixed/ still names the id its neighbour left"
    with filing("fixed-again-old") as (reg, file, sweep):  # the same when the card has the name of its row's old file
        file("selftest-again-old", "scratch-again-old", old=True)
        sweep("scratch-again-old")
        file("selftest-again-old", "scratch-again-old")
        assert cards(reg) == ["findings/scratch-again-old.md"], cards(reg)
        sweep("scratch-again-old")
        file("selftest-again-old", "scratch-old-renamed")
        assert cards(reg) == ["findings/scratch-old-renamed.md"], cards(reg)
    with filing("fixed-candidate") as (reg, file, sweep):  # a candidate of this contract the row never filed is replaced, as in findings/
        (reg / "fixed" / "scratch-candidate.md").write_text(scratch_card("scratch-candidate"))
        file("selftest-candidate", "scratch-candidate")
        assert cards(reg) == ["findings/scratch-candidate.md"], cards(reg)


def removal_after_filing_drops_links():
    """A row added in review (no old card), filed as a card and then filed again as removed, logs its removal with no
    card: filing deletes its card and drops it from every `related` that named it, and keeps the other card (#4913)."""
    from . import file as Fi
    with filing("removed-after") as (reg, file, sweep):
        gone = file("selftest-removed-after", "scratch-removed-after")
        file("selftest-names-removed", "scratch-names-removed", related=["scratch-removed-after"])
        c, first = R.db(), R.WORK / "refute1" / S.out_dir(gone).name  # both refuters answered: the first moved aside
        c.execute("UPDATE rows SET outcome = 'removed', settled_at = ? WHERE key = ?", (R.now(), gone))
        R.log(c, gone, "reader-selftest-removed-after", "settle", "removed")
        (S.out_dir(gone) / "refute_results.json").write_text("{}")
        first.mkdir(parents=True)
        (first / "refute.json").write_text('{"verdict": "agree"}')
        run(Fi.main, "--who", "reader-selftest-removed-after")
        last = c.execute("SELECT outcome, detail FROM ledger WHERE key = ? AND step = 'file' ORDER BY at DESC, rowid DESC", (gone,)).fetchone()
        assert last == ("removed", None), last
        assert cards(reg) == ["findings/scratch-names-removed.md"], cards(reg)
        assert "\nrelated: []\n" in (reg / "findings" / "scratch-names-removed.md").read_text(), "a card still names the removed row's card"


def link_reaches_a_fixed_card():
    """`review.file --link` writes the link into both cards when one of them is in fixed/, whichever of the two the
    row filed."""
    from . import file as Fi
    with filing("fixed-link") as (reg, file, sweep):
        a, b, _ = (file(f"selftest-link-{x}", f"scratch-link-{x}") for x in "abc")
        sweep("scratch-link-b")
        Fi.link(a, "scratch-link-b")
        Fi.link(b, "scratch-link-c")
        got = {p: (reg / p).read_text().split("\nrelated: ")[1].split("\n")[0] for p in cards(reg)}
        assert got == {"findings/scratch-link-a.md": "[scratch-link-b]", "fixed/scratch-link-b.md": "[scratch-link-a, scratch-link-c]",
                       "findings/scratch-link-c.md": "[scratch-link-b]"}, got


def file_keeps_a_fixed_card_it_never_filed():
    """An id that a card of fixed/ has is taken, as in findings/: a row of another contract with the same name and first
    eight digits files under a longer id, and a row does not replace a confirmed card it never filed. Neither card of
    fixed/ changes."""
    with filing("fixed-taken") as (reg, file, sweep):
        theirs, confirmed = reg / "fixed" / "scratch-5e1f7e57-taken.md", reg / "fixed" / "scratch-confirmed.md"
        theirs.write_text(scratch_card(theirs.stem, ADDRESS[:10] + "0" * 32))
        confirmed.write_text(scratch_card(confirmed.stem).replace("candidate", "confirmed"))
        before = theirs.read_text(), confirmed.read_text()
        file("selftest-taken", theirs.stem)
        file("selftest-confirmed", confirmed.stem)
        assert cards(reg) == ["findings/scratch-5e1f7e575e1f-taken.md", "fixed/scratch-5e1f7e57-taken.md", "fixed/scratch-confirmed.md"], cards(reg)
        assert (theirs.read_text(), confirmed.read_text()) == before, "a card of fixed/ that the row never filed changed"


def sheet_finds_a_fixed_card():
    """`review.sheet` finds a card in fixed/: a row settles as covered by it and is ready to file, and reopening the row
    that filed it takes the card from there."""
    from . import file as Fi
    reg = Path(tempfile.mkdtemp(prefix="review-selftest-registry-"))
    (reg / "fixed").mkdir()
    card = reg / "fixed" / "scratch-fixed-card.md"
    card.write_text(scratch_card(card.stem))
    covered, filed, c = row("selftest-covered-by-fixed"), row("selftest-reopen-fixed"), R.db()
    c.execute("UPDATE rows SET state = 'settled', outcome = 'kept' WHERE key = ?", (filed,))
    R.log(c, filed, WHO, "file", "kept", f"findings/{card.name}")
    saved, T.REGISTRY, Fi.REGISTRY = (T.REGISTRY, Fi.REGISTRY), reg, reg
    try:
        run(T.main, "settle", covered, "--as", "covered", "--who", WHO, "--by", card.stem, "--note", "the fixed card carries this fault")
        assert Fi.ready(covered, "covered", None, None) is None, "a row covered by a card in fixed/ waits for it"
        T.reopen(filed, WHO, "a scratch reopen")
    finally:
        T.REGISTRY, Fi.REGISTRY = saved
    assert state(covered) == ("settled", "covered"), state(covered)
    assert not card.exists() and state(filed) == ("taken", None), "reopening the row left its card in fixed/"


@contextmanager
def fresh_dossier(run: dict | None, eth: int, balances: list[int] | None):
    """dossier.fresh on a scratch row with a stubbed node: RUN is what the study's run tables say of the address, ETH its
    balance in wei, BALANCES what the multicall of balanceOf answers token by token (None: the multicall reverts).
    Yields (the dossier, the valuer read_facts got, the node methods called)."""
    from eth_abi import encode
    from . import dossier as D
    from . import recipes as RC
    seen, got = [], {}

    def rpc(method, params):
        seen.append(method)
        if method == "eth_getBalance":
            return hex(eth)
        if method == "eth_call" and params[0]["to"].lower() == D.MULTICALL3.lower() and balances is not None:
            return "0x" + encode(["(bool,bytes)[]"], [[(True, b.to_bytes(32, "big")) for b in balances]]).hex()
        raise RuntimeError(f"{method}: execution reverted")

    def read_facts(a, h, names=True, valuer=None):
        got["valuer"] = valuer
        return {"proxy_of": None, "delegation": None, "value_usd": None, "eth": None, "tokens_held": None}, []

    saved = D.row, D.nf.rpc, D.nf.read_facts, D.nf.block_time, RC.run_by
    D.row, D.nf.rpc, D.nf.read_facts = (lambda key: {"key": key, "address": ADDRESS}), rpc, read_facts
    D.nf.block_time, RC.run_by = (lambda h: (h, 1_763_000_000)), (lambda a: run)
    try:
        yield D.fresh(f"signature-rechecked|{ADDRESS}"), got["valuer"], seen
    finally:
        D.row, D.nf.rpc, D.nf.read_facts, D.nf.block_time, RC.run_by = saved


def dossier_skips_valuing_an_implementation():
    from . import dossier as D
    tokens = sum(len(D.nf.TOKENS[kind]) for kind in ("tokens", "deposits", "vaults"))
    for run in ({"proxies_here": 1, "run_by_proxy": 0}, {"proxies_here": 0, "run_by_proxy": 1}):
        with fresh_dossier(run, eth=0, balances=[0] * tokens) as (d, valuer, seen):
            assert valuer is None, f"an implementation ({run}) with no ETH and no priced token was valued token by token"
            assert d.get("valuation", {}).get("valued") is False and "multicall" in d["valuation"].get("why", ""), d.get("valuation")
            assert seen.count("eth_getBalance") == 1 and seen.count("eth_call") == 1, f"an implementation skips only after its balances are read: {seen}"


def dossier_skips_valuing_an_empty_address():
    from . import dossier as D
    tokens = sum(len(D.nf.TOKENS[kind]) for kind in ("tokens", "deposits", "vaults"))
    with fresh_dossier(None, eth=0, balances=[0] * tokens) as (d, valuer, seen):
        assert valuer is None, "an address with no ETH and no priced token was valued token by token"
        assert d.get("valuation", {}).get("valued") is False and "multicall" in d["valuation"].get("why", ""), d.get("valuation")
        assert d["facts"]["value_usd"] == 0 and d["facts"]["tokens_held"] == 0, d["facts"]
        assert seen.count("eth_call") == 1, f"one multicall, not one call per token: {seen}"


def dossier_values_what_holds_something():
    from . import dossier as D
    tokens = sum(len(D.nf.TOKENS[kind]) for kind in ("tokens", "deposits", "vaults"))
    for run in ({"proxies_here": 0, "run_by_proxy": 0}, {"proxies_here": 1, "run_by_proxy": 0}, {"proxies_here": 0, "run_by_proxy": 1}):
        for eth, balances, what in ((0, [0] * (tokens - 1) + [5], "the last token"), (0, [5] + [0] * (tokens - 1), "the first token"),
                                    (1, [0] * tokens, "1 wei of ETH"), (0, None, "a multicall that reverts")):
            with fresh_dossier(run, eth, balances) as (d, valuer, seen):
                assert valuer is not None, f"an address ({run}) with {what} was not valued"
                assert d.get("valuation", {}).get("valued") is True, f"{run}, {what}: {d.get('valuation')}"


def family_register_requires_known_or_unknown():
    """The queue check accepts registered names, aliases and unknown, and refuses a harness or a missing family."""
    with tempfile.TemporaryDirectory() as d:
        old, R.HERE = R.HERE, Path(d)
        try:
            valid = "agent\tfamily\tvouched_by\tdate\n" + "".join(
                f"someone:T-{i}\t{family}\tsomeone\t2026-12-27\n" for i, family in enumerate(
                    ("anthropic", "Claude", "openai", "GPT-5", "google", "Gemini", "xai", "Grok", "deepseek", "DeepSeek",
                     "qwen", "Qwen", "zhipu", "GLM", "unknown")))
            for family in (None, "Ergo", "Reader Agent", ""):
                text = valid if family is None else valid + f"someone:bad\t{family}\tsomeone\t2026-12-27\n"
                (R.HERE / "families.tsv").write_text(text, encoding="utf-8")
                out = io.StringIO()
                with redirect_stdout(out):
                    try:
                        run(R.main, "check")
                    except SystemExit as e:
                        code = e.code
                    else:
                        raise AssertionError("queue check returned without an exit code")
                assert code == (0 if family is None else 1), (family, code, out.getvalue())
                if family is not None:
                    assert "review/families.tsv:17: someone:bad" in out.getvalue() and repr(family) in out.getvalue(), out.getvalue()
        finally:
            R.HERE = old


def main():
    scratch()
    failed = []
    for test in (settled_before_second_refuter, reopened_keeps_refutation, refuter_cannot_overwrite_the_draft, confirmed_value_needs_whose, submit_keeps_related, submit_reads_verification_live,
                 clean_leaves_no_pointer, save_keeps_neutral_notes, save_keeps_later_round, sync_keeps_main_steps, submit_needs_the_row_held, covered_by_a_filed_card, file_keeps_a_card_it_never_filed,
                 file_keeps_a_card_it_just_wrote, removal_names_live_copies, removal_by_recipe, locked_requires_clone_coverage, locked_leaves_configured_code, set_aside_unreviewed, trusted_needs_a_card_recipe, copy_question,
                 redone_recipe_needs_a_new_stamp, recipes_defer_unestablished_ownership, recipes_file_zero_value_without_whose,
                 sources_keep_their_names, second_only_source_asked_again, file_keeps_links_to_a_fixed_card, refiling_replaces_a_fixed_card, removal_after_filing_drops_links, link_reaches_a_fixed_card,
                 file_keeps_a_fixed_card_it_never_filed, sheet_finds_a_fixed_card, family_register_requires_known_or_unknown,
                 dossier_skips_valuing_an_implementation, dossier_skips_valuing_an_empty_address, dossier_values_what_holds_something):
        try:
            test()
            print(f"ok    {test.__name__}")
        except (AssertionError, SystemExit) as e:
            failed.append(test.__name__)
            print(f"FAIL  {test.__name__}: {e}")
    if failed:
        sys.exit(f"review selftest: {len(failed)} failed")
    print("review selftest passed")


if __name__ == "__main__":
    main()
