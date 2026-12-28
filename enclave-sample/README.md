# Which of the 91 enclave-wallet cards are the same card

`same.py` takes the cards of #6202, #6203 and #6204, and `contract-d056f1d4`. From each it keeps the title, status, rating, reason, action, impact, pattern, checks, "What happens", "Evidence", "Mechanism" and "Checks". It blanks addresses, 32-byte words, the call data of the `data` fields and every number, and compares what is left.

`same.tsv` is its output on 2026-12-28: 75 cards are identical and 16 differ. Blanking hides wrong numbers by design; `tools/verify.py` tests those on each card.
