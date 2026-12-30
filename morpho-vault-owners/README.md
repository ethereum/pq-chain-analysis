# The keys behind the owners of Morpho vaults

Who can take the deposits of a Morpho V2 vault by forging the keys of its owner? Fork of block 26,738,500, for #209.

**What the test does** (`Owners.t.sol`), for one owner Safe and its vaults:

1. Test keys that aren't owners sign a change of the vault's owner: refused. One forged key short: refused.
2. With as many test keys as the Safe needs in its owner list, the same order passes. The vault has a new owner.
3. The new owner names itself curator and allocator. It opens a Morpho market with a worthless token as collateral and a price of its own, and orders higher caps for it. It removes the vault's sentinels in the same step (`SENTINELS`, where given); their attempts to cancel, and the old curator's, are then refused. Every early call is refused.
4. After the vault's own wait for the caps, it lends the idle cash to that market, and as much as the vault's real markets can pay back at once.
5. It borrows all of it against the worthless token.

Morpho's registry of adapters doesn't prevent this: the vault's existing adapter does the lending.

**Results**

| Owner | Signatures | Vaults | Deposits | Taken in the run | Output |
|---|---|---|---|---|---|
| `0xe8c9c99ecad0686a14a00d8521c572281e938008` (Sentora's PayPal USD and RLUSD vaults) | 1 of 1 | 4 | $768.4M | $248.6M | `run-e8c9c99e.txt` |
| `0x8b884f80b3b839f52b6ce168f133e7a5d1f0a537` (kpk's vaults) | 5 of 8 | 8 | $75.4M | $35.9M | `run-8b884f80.txt` |

For `0xbbacdcfb` and `0xb83a7767` (four keys each) the outputs are here and the table follows with their cards. Dollars count stablecoins at 1 and ETH at the feed's 1,533.72.

**Limits**

- Nobody reacts in the run. Depositors can withdraw during the wait, and that would take the same cash first.
- The rest stays lent to the real markets. A forger who keeps the vault could take it as it is paid back; that wasn't run.
- The kpk run used an earlier version of the test with the same steps and the Safe written in.

**Run it:** `SAFE=<owner> VAULTS=<vault>,<vault> SENTINELS=<account>,<account> RPC=<node> forge test -vv` with `via_ir` and the optimizer on. Addresses need their checksum.
