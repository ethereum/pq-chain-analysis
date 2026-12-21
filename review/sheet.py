"""What the final reader reads for each row, and how a row is settled.

    ... -m review.sheet show KEY [KEY ...]                 one sheet per row, to read before settling
    ... -m review.sheet list [--state refuted] [--who NAME]
    ... -m review.sheet settle KEY --as OUTCOME --who NAME [--note TEXT] [--by KEY]
    ... -m review.sheet reopen KEY --who NAME --note TEXT    a row settled in this review and found wrong: its filed card
                                                             leaves the registry and the row is NAME's again, with its
                                                             folder as it was: correct draft.json, submit, settle, file

Outcomes: kept (a finding of the row's issue), re-rated, moved (another root issue), removed (not affected: needs the
author's disproof, and the refuter's agreement or a note saying how the reader resolved each objection; one that rests on
the address not being in use or on its own state names the live addresses that run its code, and waits until one of them
has a row (not settled removed or moved) or a card: #4067), question
(stays open for the owner, never filed), redo (back to the author with the note), covered (--by: another row of the
same address carries the card; this row is filed with it, like a removal), trusted
(a first-study row whose finding the owner takes as valid, a copy of a filed card (review.rows copies), or a card
written by a card recipe (CARDERS, review.recipes): the draft is accepted with every check re-run, and no refuter is sent). A copy
the author finds not affected is removed on the author's disproof and the reader's note, also without a refuter; so is a
row a removal recipe settles (REMOVERS, review.recipes: a shape qualified against the rows readers removed, the owner's
go of 2026-12-10), on its disproof and note. unreviewed: a row review.recipes unreviewed read (no verified source
anywhere, no sign of use at the block: the owner, 2026-12-10) is set aside with no reader, on that recipe's stamp and a
note; it is listed in the study's results/not-reviewed.tsv, never filed, and requeued once its code has verified source.
Nothing is filed into the registry here.

A card the reader corrected after its refuter answered keeps that answer as refute-before-edit.json and is settled
with --note saying how each objection was resolved; no second refuter is sent.
"""

import argparse
import json
import sys
from pathlib import Path

import build

from . import REGISTRY
from . import rows as R
from .submit import dossier, out_dir

OUTCOMES = ("kept", "re-rated", "moved", "removed", "question", "redo", "covered", "trusted", "unreviewed")
REMOVERS = {"locked"}  # the recipes that settle a row as removed, with no refuter (review/README.md, "Recipes")
CARDERS = {"shortcut", "signer"}  # the recipes whose cards settle trusted, with no refuter: never another recipe's stamp (#1301)


def recipe_of(out) -> str | None:
    """The recipe its stamped.json names, if the row has one."""
    stamp = out / "stamped.json"
    return json.loads(stamp.read_text()).get("recipe") if stamp.exists() else None


def removed_by_recipe(out) -> bool:
    """The row's draft was written by a removal recipe (its stamped.json names one of REMOVERS)."""
    return recipe_of(out) in REMOVERS


def live_copies_left(key: str, draft: dict) -> str | None:
    """Why a removal cannot settle yet: it rests on this address not being in use or on its own state, and leaves the
    live addresses that run its code without a row (one not settled removed or moved) or a card (review/README.md, loop step 5; #4067). None when it may."""
    dp, address = draft.get("disproof") or {}, key.split("|")[1]
    if dp.get("rests_on") == "code":
        return None
    live = draft.get("copies_in_use")
    if dp.get("rests_on") not in ("not-in-use", "state") or not isinstance(live, list) or address in live:
        return ("the disproof must say what it rests on (rests_on) and, unless that is code, name the other live addresses that run this"
                " code (copies_in_use, [] when none is live): correct draft.json and run review.submit --correct")
    # a row settled removed or moved names nothing (#4064): only a row still open, or settled with a card, carries a copy
    carried = lambda a: R.db().execute("SELECT 1 FROM rows WHERE address = ? AND NOT (state = 'settled' AND outcome IN ('removed', 'moved'))",
                                       (a,)).fetchone() or any(
        f"'{a}'" in p.read_text().replace('"', "'") for d in build.CARD_DIRS for p in (REGISTRY / d).glob(f"*-{a[2:10]}-*.md"))
    if live and not any(carried(a) for a in live):
        return (f"none of the live addresses that run this code ({', '.join(live[:3])}{', …' if len(live) > 3 else ''}) has a row or a card:"
                " add a row for the one that holds the most (review.rows add 'ISSUE|0xADDRESS' --from KEY), then settle")
    return None


def reopen(key: str, who: str, note: str) -> str:
    c = R.db()
    if c.execute("SELECT state, who FROM rows WHERE key = ?", (key,)).fetchone() != ("settled", who):
        sys.exit(f"{key} is not a row {who} settled: only the reader who settled a row reopens it; list another's for the owner")
    filed = c.execute("SELECT detail FROM ledger WHERE key = ? AND step = 'file' ORDER BY at DESC, rowid DESC", (key,)).fetchone()
    gone = ""
    card = filed and filed[0] and filed[0].startswith("findings/") and build.card_file(REGISTRY, Path(filed[0]).stem)
    if card:
        card.unlink()
        gone = f"; deleted {filed[0]}"
    c.execute("UPDATE rows SET state = 'taken', who = ?, taken_at = ?, settled_at = NULL, outcome = NULL, reason = NULL WHERE key = ?",
              (who, R.now(), key))
    out_dir(key).joinpath("stamped.json").unlink(missing_ok=True)  # a recipe's stamp backs one settle, not a corrected draft
    R.log(c, key, who, "reopen", None, note + gone)
    if not out_dir(key).joinpath("draft.json").exists():  # settled and filed in another clone: review/work is not committed
        return f"reopened {key}{gone}; its folder is not in this clone: settle --as redo to send it to a fresh author"
    return f"reopened {key}{gone}; correct {out_dir(key)}/draft.json, then submit, settle and file"


def money(v) -> str:
    v = R.num(v)
    return f"${v / 1e6:.1f}M" if v >= 1e6 else f"${v / 1e3:.0f}k" if v >= 1e3 else f"${v:.0f}"


def leads(d: dict) -> list[str]:
    s, out = d["scan"], []
    for c in s.get("codes") or []:
        out.append(f"scanner ({c['via']}): {c['n_ec']} call(s) to the precompile, {c['ec_like_unknown']} of its shape to an unnamed target, "
                   f"{c['delegatecalls']} delegate-call(s), scan {'complete' if c['complete'] else 'incomplete'}, checks {c['checks']}")
    w = s.get("window")
    if w:
        out.append(f"traces: {w['calls']} recoveries in {w['txs']} txs of the two-week window; the recovered address was the sender in "
                   f"{w['recovered_is_sender']}, the account itself in {w['recovered_is_context']}; {w['distinct_recovered']} distinct")
    for x in d.get("signers") or []:
        out.append(f"recovered signer {x['address']}: {x['code']} at the block" + (f" (delegated to {x['delegated_to']})" if x.get("delegated_to") else "") + f", nonce {x['nonce']}")
    for fam, v in (s.get("families") or {}).items():
        for r in (v.get("replays") or [])[:2]:
            out.append(f"replay {r['tx'][:14]}… ({', '.join(r.get('kinds') or [])}): " + ", ".join(f"{k} {'ok' if x['ok'] else 'FAILS' if x['ok'] is False else '-'}" for k, x in r["runs"].items()))
    return out + d.get("notes", [])


def sheet(key: str) -> str:
    c = R.db()
    state, who = c.execute("SELECT state, who FROM rows WHERE key = ?", (key,)).fetchone()
    d, out = dossier(key), out_dir(key)
    r, f = d["row"], d["facts"]
    L = [f"=== {key}", f"state {state} ({who}) · wave {r['wave']} · from {r['src']} · was {r.get('old_sev')} · {money(r.get('value_usd'))} · {r.get('txs') or 0} txs "
         f"· placed by {r.get('placed') or '-'} · {r.get('reviewed') or '-'} · copies {r.get('copies') or 1}",
         f"tool facts: {f['code_bytes']:,} bytes, {'verified ' + f['name'] if f['verified'] else 'not verified'}, proxy_of {f['proxy_of'] or '-'} ({f['proxy_kind'] or 'none'}), "
         f"upgradeable {f['upgradeable'] or 'empty'}, admin {f['admin'] or '-'}, own value {money(f['value_usd'])}",
         f"OLD CLAIM (untrusted): {r.get('old_note') or ''}"[:700], "LEADS:"] + [f"  - {x}" for x in leads(d)]
    if not (out / "draft.json").exists():
        return "\n".join(L + ["(no draft yet)"])
    draft = json.loads((out / "draft.json").read_text())
    results = {x["id"]: x for x in json.loads((out / "results.json").read_text())} if (out / "results.json").exists() else {}
    L.append(f"--- AUTHOR: {draft['verdict']}")
    if draft["verdict"] == "finding" and (out / "card.md").exists():
        L += [(out / "card.md").read_text().rstrip(), "", "sentences and their checks:"]
        L += [f"  what-{i}: {s['checks']}" for i, s in enumerate(draft["what"], 1)]
        L += [f"mechanism: {draft['mechanism']}", "ruled out: " + " | ".join(draft.get("ruled_out") or [])]
    elif draft.get("disproof"):
        L.append(f"disproof: {draft['disproof']['text']}  {draft['disproof'].get('checks')}")
        L.append(f"rests on: {draft['disproof'].get('rests_on') or '-'} · live copies named: {draft.get('copies_in_use')}")
    if draft.get("questions"):
        L += ["questions:"] + [f"  ? {q}" for q in draft["questions"]]
    L.append("checks:")
    for ck in draft.get("checks") or []:
        res = results.get(ck["id"], {})
        spec = {k: v for k, v in ck.items() if k not in ("id", "says")}
        L.append(f"  [{res.get('status', '?')}] {ck['id']}: {ck.get('says')} :: {json.dumps(spec)[:210]} -> {str(res.get('found'))[:150]}")
    if not (out / "refute.json").exists():
        return "\n".join(L + ["(not refuted yet)"])
    ref = json.loads((out / "refute.json").read_text())
    rres = {x["id"]: x for x in json.loads((out / "refute_results.json").read_text())} if (out / "refute_results.json").exists() else {}
    L.append(f"--- REFUTER: {ref.get('verdict')}")
    for q, a in (ref.get("cold_read") or {}).items():
        L.append(f"  cold read, {q}: {a}")
    for p in ref.get("parts") or []:
        if p.get("holds") is False:
            L.append(f"  PART FAILS {p.get('part')}: {p.get('why')}")
    for k, a in (ref.get("attempts") or {}).items():
        if a.get("result") != "does-not-apply":
            L.append(f"  attempt {k}: {a.get('result')}: {a.get('note')} {a.get('checks') or ''}")
    L += [f"  OBJECTION: {o}" for o in ref.get("objections") or []]
    for ck in ref.get("checks") or []:
        res = rres.get(ck["id"], {})
        L.append(f"  [{res.get('status', '?')}] {ck['id']}: {ck.get('says')} :: {json.dumps({k: v for k, v in ck.items() if k not in ('id', 'says')})[:200]} -> {str(res.get('found'))[:140]}")
    return "\n".join(L)


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    sub = ap.add_subparsers(dest="cmd", required=True)
    s = sub.add_parser("show")
    s.add_argument("keys", nargs="+")
    ls = sub.add_parser("list")
    ls.add_argument("--state")
    ls.add_argument("--who")
    st = sub.add_parser("settle")
    st.add_argument("key")
    st.add_argument("--as", dest="outcome", required=True, choices=OUTCOMES)
    st.add_argument("--who", required=True)
    st.add_argument("--note", default="")
    st.add_argument("--by", help="covered: the row whose card carries this row's issue")
    ro = sub.add_parser("reopen")
    ro.add_argument("key")
    ro.add_argument("--who", required=True)
    ro.add_argument("--note", required=True)
    args = ap.parse_args()
    if args.cmd == "reopen":
        return print(reopen(args.key, args.who, args.note))
    if args.cmd == "show":
        print("\n\n".join(sheet(k) for k in args.keys))
    elif args.cmd == "list":
        q, params = "SELECT key, state, who, outcome FROM rows WHERE state != 'todo'", []
        for col in ("state", "who"):
            if getattr(args, col):
                q += f" AND {col} = ?"
                params.append(getattr(args, col))
        for line in R.db().execute(q + " ORDER BY ord", params):
            print("\t".join(str(x) for x in line))
    else:
        if not R.hold(R.db(), args.key, args.who):
            sys.exit(f"{args.key} is not a row {args.who} holds or may claim (review/lanes.tsv): only a row's holder settles it")
        out = out_dir(args.key)
        if args.outcome == "redo":
            ref = json.loads((out / "refute.json").read_text()) if (out / "refute.json").exists() else {}
            (out / "feedback.md").write_text(
                "# Sent back by the final reader\n\n" + args.note + "\n\n# The refuter's objections\n\n"
                + ("\n".join(f"- {o}" for o in ref.get("objections") or []) or "(none)") + "\n\n# Parts the refuter says do not hold\n\n"
                + ("\n".join(f"- {p['part']}: {p.get('why')}" for p in ref.get("parts") or [] if p.get("holds") is False) or "(none)") + "\n")
            R.advance(args.key, "taken", args.who, "reader", "redo", args.note)
            return print("back to the author")
        if args.outcome == "covered":
            # another row of the same address carries a card for this row's fault: moved to this row's issue by its
            # author, or the same fault under the issue that fits it (the note says why); or a card already filed for
            # this address, by another lane or study (--by its card id in findings/: #818)
            issue, address = args.key.split("|")
            named_card = args.by and "|" not in args.by
            card = build.card_file(REGISTRY, args.by) if named_card else None
            if named_card:
                if not (card and f"\n  address: '{address}'" in card.read_text().replace('"', "'") and args.note):
                    sys.exit(f"--by {args.by}: no card findings/{args.by}.md for {address}, or no --note saying why it covers this row")
            else:
                by = out_dir(args.by) / "draft.json" if args.by else None
                if not (by and by.exists() and args.by.split("|")[1] == address and json.loads(by.read_text()).get("verdict") == "finding" and args.note):
                    sys.exit("--by must name a row of the same address whose draft is a finding, or a filed card's id, with --note saying why it covers this row")
            R.advance(args.key, "settled", args.who, "reader", "covered", f"by {args.by}. {args.note}")
            return print("settled as covered")
        if args.outcome == "unreviewed":
            if not (recipe_of(out) == "unreviewed" and args.note):
                sys.exit("unreviewed is only for a row the unreviewed recipe read (review.recipes unreviewed), with --note")
            R.advance(args.key, "settled", args.who, "reader", "unreviewed", args.note)
            return print("settled as unreviewed")
        copy = R.row(args.key).get("copy_of")
        if args.outcome == "trusted":
            # the owner's rules: the first study's findings are taken as valid, a copy of a filed card gets one author
            # (2026-11-24), and a recipe writes the cards of one reviewed shape (stamped.json); the card is the accepted
            # draft, its checks re-run by review.submit, and no refuter is sent
            if not (args.key.startswith("first/") or copy or recipe_of(out) in CARDERS):
                sys.exit("trusted is only for first-study rows (first/…), copies (review.rows copies) and the cards of a card recipe (CARDERS)")
            if not ((out / "finding.md").exists() and json.loads((out / "draft.json").read_text()).get("verdict") == "finding" and args.note):
                sys.exit("trusted needs an accepted finding (review.submit printed ACCEPTED) and --note")
            R.advance(args.key, "settled", args.who, "reader", "trusted", args.note)
            return print("settled as trusted")
        if args.outcome == "removed" and (out / "draft.json").exists() and (why := live_copies_left(args.key, json.loads((out / "draft.json").read_text()))):
            sys.exit(f"not removed: {why}")
        if args.outcome == "removed" and (copy or removed_by_recipe(out)):
            if not (json.loads((out / "draft.json").read_text()).get("verdict") == "not-affected" and args.note):
                sys.exit("a copy, or a row a removal recipe read, is removed on its disproof (verdict not-affected) and --note")
            R.advance(args.key, "settled", args.who, "reader", "removed", args.note)
            return print("settled as removed")
        if args.outcome == "question" and copy:  # a copy has no refuter (the owner's rule of 2026-11-24): its author's draft and the note
            if not ((out / "draft.json").exists() and args.note):
                sys.exit("a copy is settled as a question after its author's draft, with --note")
            R.advance(args.key, "settled", args.who, "reader", "question", args.note)
            return print("settled as question")
        answer = next((p for p in (out / "refute.json", out / "refute-before-edit.json") if p.exists()), None)
        if answer is None or (answer.name != "refute.json" and not args.note):
            sys.exit("not refuted yet: a row is settled only after the author, the refuter and your own reading"
                     " (a card you corrected after its refuter answered is settled with --note)")
        draft, ref = json.loads((out / "draft.json").read_text()), json.loads(answer.read_text())
        if args.outcome == "removed" and not (draft["verdict"] == "not-affected" and (ref.get("verdict") == "agree" or args.note)):
            sys.exit("a removal needs the author's disproof, and the refuter's agreement or --note saying how each objection was resolved")
        if args.outcome in ("kept", "re-rated", "moved") and not (draft["verdict"] == "finding" and (out / "finding.md").exists()):
            sys.exit("no accepted finding file for this row")
        if args.outcome in ("kept", "re-rated", "moved") and ref.get("verdict") != "agree" and not args.note:
            sys.exit("the refuter does not agree: settle with --note saying how each objection was resolved, or send it back with --as redo")
        R.advance(args.key, "settled", args.who, "reader", args.outcome, args.note)
        print(f"settled as {args.outcome}")


if __name__ == "__main__":
    main()
