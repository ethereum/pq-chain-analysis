"""Compare the fail-closed card recipe entry points with reader-settled ownership labels, without node reads.

    uv run --with pyyaml --with eth-abi --with pycryptodome python -m review.ownership_backtest > results.tsv

This is an abstention back-test, not qualification of an ownership classifier. It includes every non-trusted,
reader-settled card of the two recipe issues with an explicit whose value. It does not claim that those cards
all passed the old recipes' source and state filters. Trusted recipe output is never used as a label.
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
    writer.writerow(["card", "recipe", "reader_outcome", "expected_whose", "actual_whose", "result", "reason"])
    for path in sorted((REGISTRY / "findings").glob("*.md")):
        issue = next((i for i in issues if path.stem.endswith("-" + i)), None)
        if issue is None:
            continue
        front = path.read_text().split("---", 2)[1]
        card = yaml.load(front, Loader=yaml.CSafeLoader)
        expected = (card.get("value") or {}).get("whose")
        recipe, pattern = issues[issue]
        key = issue + "|" + card["contract"]["address"]
        row = settled.get(key, {})
        if (card.get("pattern") != pattern or expected not in ("users", "operator", "mixed")
                or row.get("state") != "settled" or row.get("outcome") not in ("kept", "re-rated", "moved")):
            continue
        # These entry points defer before source or state reads. Deliberately do not invent a dossier or call
        # the old unqualified draft readers: source eligibility is outside this containment back-test.
        draft, why = P.RECIPES[recipe][1](key, {}, None)
        actual = (draft.get("whose") or {}).get("value") if draft else None
        result = "deferred" if draft is None else "match" if actual == expected else "mismatch"
        counts[recipe, result] += 1
        labels[recipe, expected] += 1
        writer.writerow([str(path.relative_to(REGISTRY)), recipe, row["outcome"], expected, actual or "", result, why])
    print(json.dumps({"results": {f"{k[0]}/{k[1]}": v for k, v in sorted(counts.items())},
                      "labels": {f"{k[0]}/{k[1]}": v for k, v in sorted(labels.items())}}, indent=2), file=sys.stderr)
    if any(result != "deferred" for recipe, result in counts):
        sys.exit("A recipe now emits cards: replace this containment back-test with source/state qualification before filing.")


if __name__ == "__main__":
    main()
