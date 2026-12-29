# What each function of the vault `0x5978c615` can do

Asked by the reader of batch 39 on #6034. The code is unverified, 11,183 bytes, read at block 26,732,540. Every jump was followed from each function's
entry, both ways at each branch, with constants tracked; no jump was left unresolved.

**Money leaves only through two functions, and both need the stored key's signature. None of the owner's three functions makes any call.**

| Function | Who may call | What it does | Calls it can reach |
|---|---|---|---|
| `0x11bd1621` | anyone with the key's signature | Pays ETH to the recipient named in the signed message | ecrecover, then the payment (`0x427`) |
| `0xc1678cd8` | anyone with the key's signature | Pays a token the same way | a read of the token, ecrecover, then the token transfer (`0x1502`) |
| `0xb70f307c` | anyone | Takes a token deposit: `transferFrom` from the caller to the vault | the token transfer (`0x1502`) |
| `0xb6b55f25` | anyone | Takes an ETH deposit | none |
| `0x9c9de1b7` | anyone | Starts a new day for the withdrawal limit, once 24 hours have passed | none |
| `0x136439dd` | the owner | Pauses the vault, for at most 604,800 seconds (7 days) | none |
| `0x046f7da2` | the owner | Ends a pause | none |
| `0x8b93f545` | the owner | Stores a public key in slot `0x0a`, once 15,552,000 seconds (180 days) have passed since the last withdrawal. The signature check reads slot `0x0b` | none |
| `0x12065fe0`, `0x4ad02ef1` | anyone | Reads | none |

The code has two CALL instructions, `0x427` and `0x1502`, and no DELEGATECALL, CALLCODE, CREATE or SELFDESTRUCT. The owner is a constant in the code,
`0x96996f23`.
