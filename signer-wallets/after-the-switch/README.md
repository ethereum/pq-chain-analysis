# After the switch: does the money still come out?

Runs of 2026-12-29 at block 26,732,540. For each card rated by "one known operator changes a setting", they make the change that ends the forgery and then withdraw. `LOW` needs both (the census on #6511).

| Script | Contracts | Result |
|---|---|---|
| `sch6.py`, `sch7.py` | the five scheme vaults of #6486 | the owner still withdraws all; four vaults also trust their owner's own key (`MEDIUM`) |
| `sch9.py` | the three scheme vaults of #6490 | the same; two are `MEDIUM`, one belongs to a fund |
| `sch11.py` | `contract-0ac7b114`, `contract-0c0988e8`, `o2settler-00000000`, `marginvault-b49781e8` | all still pay out |
| `l12b.py`, `l12c.py` | the 12 `LOW` entries between $10,000 and $100,000 | all still pay out |
| `e3.py` | `contract-2e69797d` | after both signers are revoked, the admin and the cashier each still take all the USDC |

The scripts use the helpers in `../` and the calls are repeated as checks on each card.
