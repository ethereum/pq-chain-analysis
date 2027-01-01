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

| `0xb83a77677c51aaf6c45b0b64199eae6938559e5e` (Wintermute's and Pendle's vaults) | 4 of 7 | 5 | $57.7M | $30.5M | `run-b83a7767.txt` |
| `0x3f32bc09d41ee699844f8296e806417d6bf61bba` (sky.money's vaults) | 2 of 3 | 4 | $59.0M | $27.0M | `run-3f32bc09.txt` |
| `0xbbacdcfb9691dfa1066ab29edfcc4a73f6def918` (RockawayX's vaults) | 4 of 8 | 7 | $65.0M | $12.2M | `run-bbacdcfb.txt` |
| `0xb3cf59a5f12ca319861376c5e63eef4790a42b44` (3Jane Ecosystem Vault and one more) | 3 of 6 | 2 | $15.9M | $6.2M | `run-b3cf59a5.txt` |
| `0x433d49211c6d5121669d643b674d4b22b0185c12` (3F x Steakhouse USDC) | 2 of 2 | 1 | $18.5M | $3.9M | `run-433d4921.txt` |
| `0x6a85d9e2fec21f9c9452fc4022abf2a21a462851` | 3 keys | 3 | see the output | see the output | `run-6a85d9e2.txt` |

Not taken: the vaults of `0xda9964eaf7a303bd493fa7a6f1593b544f0da80d`. They lend through other vaults only, and have given up for good the right to add an adapter, so a new owner can't send their money elsewhere this way.

The six later runs give one list of sentinels and curators for all vaults; the test removes and tries those that a vault has. Dollars count stablecoins at 1 and ETH at the feed's 1,533.72.

**Limits**

- Nobody reacts in the run. Depositors can withdraw during the wait, and that would take the same cash first.
- The rest stays lent to the real markets. A forger who keeps the vault could take it as it is paid back; that wasn't run.
- The kpk run used an earlier version of the test with the same steps and the Safe written in.

**Run it:** `SAFE=<owner> VAULTS=<vault>,<vault> SENTINELS=<account>,<account> RPC=<node> forge test -vv` with `via_ir` and the optimizer on. Addresses need their checksum.

## The older vaults (MetaMorpho)

`OwnersV1.t.sol` does the same for the vaults of Morpho's first version. The owner Safe names a new curator and allocator at once. The new curator orders a cap for a lending market of its own, waits the vault's timelock, moves there what the vault's real markets can pay back, and borrows it all.

A guardian, where the vault has one, can cancel the waiting cap. The test shows that such a cancellation would work, undoes it, and lets the guardian stay silent.

| Owner | Signatures | Vaults | Taken in the run | Guardian | Output |
|---|---|---|---|---|---|
| `0x0a0e559bc3b0950a7e448f0d4894db195b9cf8dd` (Steakhouse) | 5 of 9 | 7 | $81.7M | five vaults: a DAO that acts only on a vote of the vault's depositors, open for a day at least; one: a Safe of Safes with plain keys; one: another DAO contract, not read | `run-v1-0a0e559b.txt` |
| `0xc684c6587712e5e7bdf9fd64415f23bd2b05faec` (Gauntlet) | 4 | 9 | $36.5M | one Safe for all, 3 of 7 plain keys | `run-v1-c684c658.txt` |
| `0x345023d92f3051bb2b68df79dff760eccfee80ed` (Hakutora) | 2 | 2 | see the output | none | `run-v1-345023d9.txt` |
| `0x38afc3aa2c76b4ca1f8e1daba68e998e1f4782db` (MEV Capital) | 2 | 1 | see the output | none | `run-v1-38afc3aa.txt` |

Run it: `SAFE=<owner> VAULTS=<vault>,<vault> RPC=<node> forge test -vv`.

### Which orders wait, and which a guardian can cancel

`stop.py` tries the orders that the owner of an older vault can give, on a fork of block 26,738,500, for the six vaults of `0x0a0e559b` and the nine of `0xc684c658`. All fifteen vaults gave the same result.

| Order | When it takes effect | The guardian |
|---|---|---|
| New curator and allocator | at once | can't cancel it |
| Half of all later interest to an account the owner names | at once | can't cancel it |
| No new deposits | at once | can't cancel it |
| A longer wait, up to 14 days | at once | can't cancel it |
| A shorter wait | after the vault's wait, 3 or 7 days | can cancel it |
| Another guardian, or none | after the same wait | can cancel it |
| A cap for a new market | after the same wait | can cancel it |

One cancellation doesn't stop the other orders. The new curator orders caps for five markets of his own, and the guardian cancels the first. The curator orders that one again at once, and after the wait the other four pass.

The run sends each order from the owner's or the guardian's address. Output: `stop-0a0e559b.txt` and `stop-c684c658.txt`. Run it: `RPC=<archive node> python stop.py <owner> <vault> [<vault> ...]`, with anvil and the Python packages eth-account, eth-abi and eth-utils.
