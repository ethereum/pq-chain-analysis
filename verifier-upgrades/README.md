# Two verifiers that their own signers can upgrade

Both runs are on a local fork, with stand-in keys written into the verifier's list of signers. No real signer's key is used, and nothing is sent to mainnet. `role.py` is a small RPC helper; the scripts need a node at the URL they name.

## Wormhole's core, `0x98f3c9e6e3face36baad05fe09d375ef1464288b` (`core.py`, block 26,717,900)

| Case | `submitContractUpgrade` | What the core's `parseAndVerifyVM` answers afterwards |
|---|---|---|
| 12 of 19 guardians sign | Refused ("no quorum") | The old code's answer |
| 13 keys outside the real guardian set sign | Refused ("VM signature invalid") | The old code's answer |
| 13 of 19 guardians sign | Passes | The new code's answer |

A contract that asks this address to verify a message gets the new code's answer without any change of its own.

## SupraFX's vault, `0xc03858631a160fa1baf6054d4ad734e386952d0e` (`sx.py`, `sx2.py`, block 26,690,000)

Council operation 4 (`0x47f5be0f`) names a new verifier contract. `0xd754b087`, open to anyone, installs it 21,600 blocks later.

| Case | Result |
|---|---|
| 4 of 7 council keys sign operation 4 | Refused (`0xd6f42bea`) |
| 5 keys outside the real council sign it | Refused (`0xd6f42bea`) |
| 5 of 7 council keys sign it | Passes and queues the verifier |
| Installed 21,599 blocks later | Refused (`0x73734db3`) |
| Installed 21,600 blocks later | Passes, and `verifier()` returns the new contract |
