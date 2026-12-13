"""Compare the fail-closed card recipe entry points with reader-settled ownership labels, without node reads.

    uv run --with pyyaml --with eth-abi --with pycryptodome python -m review.ownership_backtest > results.tsv

This is an abstention back-test, not qualification of an ownership classifier. It includes non-trusted,
reader-settled cards of the two recipe issues with an explicit whose value, restricted to the deferred cohort:
positive or unestablished USD value. USD-zero cards retain the old recipe behavior and are excluded. This does not
claim that every included card passed the old source/state filters. Trusted recipe output is never used as a label.
"""

import csv
import json
import sys
from collections import Counter

import yaml

from . import REGISTRY
from . import recipes as P


def main():
    settled = {}
    for path in [REGISTRY / "review/queue.tsv", *sorted((REGISTRY / "review/state").glob("*.tsv"))]:
        with path.open() as stream:
            settled.update((r["key"], r) for r in csv.DictReader(stream, delimiter="\t"))
    issues = {"signed-shortcut-lost": ("shortcut", "PQ-19"), "rotate-signer-before-migrating": ("signer", "PQ-17")}
    counts, labels = Counter(), Counter()
    writer = csv.writer(sys.stdout, delimiter="\t", lineterminator="\n")
    writer.writerow(["card", "recipe", "reader_outcome", "usd", "expected_whose", "actual_whose", "result", "reason"])
    for path in sorted((REGISTRY / "findings").glob("*.md")):
        issue = next((i for i in issues if path.stem.endswith("-" + i)), None)
        if issue is None:
            continue
        front = path.read_text().split("---", 2)[1]
        card = yaml.load(front, Loader=yaml.CSafeLoader)
        expected = (card.get("value") or {}).get("whose")
        usd = (card.get("value") or {}).get("usd")
        recipe, pattern = issues[issue]
        key = issue + "|" + card["contract"]["address"]
        row = settled.get(key, {})
        if (usd == 0 or card.get("pattern") != pattern or expected not in ("users", "operator", "mixed")
                or row.get("state") != "settled" or row.get("outcome") not in ("kept", "re-rated", "moved")):
            continue
        # The card supplies the value for the ownership gate; no other dossier facts are needed for deferral.
        # Source eligibility is outside this containment back-test.
        draft, why = P.RECIPES[recipe][1](key, {"facts": {"value_usd": usd}}, None)
        actual = (draft.get("whose") or {}).get("value") if draft else None
        result = "deferred" if draft is None else "match" if actual == expected else "mismatch"
        counts[recipe, result] += 1
        labels[recipe, expected] += 1
        writer.writerow([str(path.relative_to(REGISTRY)), recipe, row["outcome"], usd, expected, actual or "", result, why])
    print(json.dumps({"results": {f"{k[0]}/{k[1]}": v for k, v in sorted(counts.items())},
                      "labels": {f"{k[0]}/{k[1]}": v for k, v in sorted(labels.items())}}, indent=2), file=sys.stderr)
    if any(result != "deferred" for recipe, result in counts):
        sys.exit("A recipe now emits a valued or unknown-value card: source/state ownership qualification is required.")


if __name__ == "__main__":
    main()
