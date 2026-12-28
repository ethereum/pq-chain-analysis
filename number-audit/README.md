# Numbers on the stamped cards of batches 1 to 8

The audit the lead asked for on #6034 (2026-12-28, 20:11): does any number a stamped card states differ from what its own checks return?

- `cards.tsv`: the 92 stamped texts, each found by the claims hash its stamp records.
- `numcheck.py`: lists every number in the title, justification, action, the three sections and each check's `says` that no check holds. It flags the control batch 9 missed (`dvn-3f965b50`, 2-of-5 beside a check of 3) and the four other number controls of batches 2, 4, 8 and 9.
- `hits.txt`: its output on the 92 texts. A person or agent has to read each line: most are line numbers, words such as "one key", or sums of several checks.
- `roles.py`: every count of signers, members or owners beside the threshold reads of the same card.
- `node.py`: the stated blocks, dates, ETH amounts and code sizes against an archive node, for numbers no check holds.

`node.py` and `roles.py` read the card texts and a node helper from local paths; set them before running.
