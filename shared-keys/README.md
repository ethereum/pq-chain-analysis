# Wallets that fall to fewer keys than they ask for

An owner of a multisig can be a contract that obeys keys which are owners themselves. One key then gives two approvals. `fewest_keys.py` follows every owner with code through Safes, old multisigs and timelocks at block 26,740,000 and counts the fewest different keys. It read 2,109 wallets: those of the cards on main and the wallets with validators. 72 have a contract among their owners.

| Wallet | Asks for | Fewest keys | Why |
|---|---|---|---|
| `safe-f9862efc` | 4 of 7 | 3 | one owner is a 1-of-2 Safe, which obeys a 3-of-6 Safe of the other six owners (`f9862efc.py`, run on a fork) |
| `safe-bf87d924` | 3 of 4 | 2 | one owner is a 1-of-2 Safe that another owner also controls (run by the helper on #6881) |
| `gnosissafe-beb28978` | 6 of 12 | 5 | one owner is a 2-of-4 Safe with shared keys (found by the helper on #6874) |
| `0x4e4f73f5` | 2 of 2 | 1, after 28 days | the second owner is a timelock that the first one runs (`../validator-withdrawals/one_key.py`) |

Not followed: owners that are smart accounts or other contracts whose signer the script couldn't read. They count as needing no known key, so a wallet with one could still fall to fewer.
