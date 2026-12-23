"""One row per card: the population counted server-side (XATU) and what the listed rows show."""
import csv, glob, os, sys
from collections import defaultdict

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, ROOT)
from agg_inputs import PQ20, PQ23, PQ26, NAMED  # noqa: E402

cards = [l.rstrip("\n").split("\t") for l in open(os.path.join(ROOT, "cards.tsv"))]
rows = []
for f in sorted(glob.glob(os.path.join(ROOT, "out", "rows-*.csv"))):
    rows.extend(csv.DictReader(open(f)))
by_card = defaultdict(list)
for r in rows:
    by_card[r["card"]].append(r)

out = []
for p, card, a, name, usd, status, *_ in cards:
    rs = by_card.get(card, [])
    if p == "PQ-20":
        pop, cnt, dele = "accounts delegated to this code at the block", PQ20.get(a, 0), PQ20.get(a, 0)
    elif p == "PQ-23":
        t = PQ23[a]
        pop, cnt, dele = "accounts with a deposit > 0 (of all Deposited accounts)", t[1], t[3]
    elif p == "PQ-26":
        t = PQ26[a]
        pop, cnt, dele = "distinct transaction senders", t[0], t[1]
    elif card.startswith("channelmastercopy-"):
        pop, cnt, dele = "channel participants (getAlice, getBob)", 2, sum(r["account_kind"] == "delegation" for r in rs)
    else:
        t = NAMED.get(a[2:10], (0, 0))
        pop, cnt, dele = "addresses named in indexed log topics (a lead)", t[0], t[1]
    stake = [int(r["amount"]) for r in rs if r["amount"].isdigit()]
    out.append(dict(pattern=p, card=card, contract=a, card_value_usd=usd, population=pop, population_count=cnt,
                    population_delegated_at_block=dele, listed=len(rs),
                    listed_delegation=sum(r["account_kind"] == "delegation" for r in rs),
                    listed_code=sum(r["account_kind"] == "code" for r in rs),
                    listed_with_stake=sum(1 for s in stake if s > 0), listed_stake_sum=sum(stake) if stake else "",
                    stake_unit=(rs[0]["unit"] if rs and stake else "")))
with open(os.path.join(ROOT, "out", "summary.csv"), "w", newline="") as fh:
    w = csv.DictWriter(fh, list(out[0]))
    w.writeheader()
    w.writerows(out)
print(len(out), "cards", file=sys.stderr)
