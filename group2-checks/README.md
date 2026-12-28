# Checks for the cards that need an outside reader

Screen of the 115 HIGH and CRITICAL candidates of group 2 (issue #6034, comment 8165400945), 2026-12-28, by
parithosh:01a257b2-46d3.

- `checks/`: one file per card, to paste under the card's `checks`. Each was added to its card on main (bd0c7fc125) and
  passed `tools/verify.py`; `verify-output.txt` lists the cards run and any line that wasn't "ok" (there is none).
- `g2others.py`: reads the accounts and balances and writes those files. `act.py` has its node helpers.
- `wal.py`, `walb.py`: compare the 80 enclave wallet cards with `contract-04a80d5b`.
- `deadsafe.py`: reads every Safe whose threshold a card reads, and names the ones too few live owners are left to act.

The scripts expect the orb they ran on (paths under /tmp/w8, the gateway on port 8546).
