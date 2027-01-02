# Safes that other contracts name

For #6610 and #6677, 1 January 2027. Usual's own registry names `gnosissafe-dd82875f` as the treasury behind USD0. This search asks which other open Safes a contract names as the place where it keeps users' money.

**What was searched.** 1,179 Safes: every Safe card whose `whose` is open, and the Safes of $1M to $2M that had no card yet.

- **Storage.** Every value written to a contract's storage from block 3,000,000 to 26,740,000 (Xatu, `canonical_execution_storage_diffs`) whose last 20 bytes are one of the addresses. 3,355 contracts, 440 Safes.
- **Code.** Every contract over 300 bytes, from block 7,000,000, whose code carries one of the addresses after a `PUSH20` or a zero-padded `PUSH32`. 391 contracts, 70 Safes.

`hits.tsv` has each pair with the contract's name (Sourcify), the functions that return the Safe at block 26,740,000, and the storage slots. A write in the past doesn't show that the contract still names the Safe; a function that returns it does.

**What it can't show.** 1,413 pairs, for 229 Safes, are with contracts whose source isn't public, and those weren't read. An address packed into a slot before other values is missed. Contracts that hold a Safe in a mapping were read by hand only where the name suggested money of users.

## Safes that hold users' money

| Safe | Named by | As | What it holds |
|---|---|---|---|
| `0xdd82875f` | Usual's registry `0x0594cb5c` | `CONTRACT_TREASURY` | USD0's reserve, $536M (#7352) |
| `0x8306300f` | Frax's `frxETHMinter` `0xbafa44ef` | withdrawal address of the validators it sets up (slot 3, `curr_withdrawal_pubkey`), and owner | the stake behind frxETH: 42,826 ETH, and 2,207 frxETH |
| `0x3312cc37` | Ondo's `USDonConverter` `0x54f5eb3e` | `wallet`, "the wallet that holds both stablecoin and USDon reserves" | 19,996,241 USDC and 30,874,329 USDon |
| `0x24d2486f` | YieldNest's `FlexStrategyDeployer` `0x8e56bb27`, for the strategy `0x115b5064` | `safe` | 3,367 wstETH at Aave, less $3.1M owed; the strategy counts 3,366.7 wstETH |
| `0xf177028c` | Lagoon vault `0x22f99228` (TowerBridge) | `safe` | $4.6M in two vaults; the vault counts 4,560,925 USDC |
| `0xc868bfb2` | Lagoon vault `0x07ed467a` (9Summits flagship ETH) | `safe` | 1,602 spWETH; the vault counts 1,690 ETH |
| `0xc912b568` | the contract that mints Usual's ETH0, `0xaad0a80f` | `TREASURY_MAINNET` in its source | ETH0's reserve, 775.3 wstETH |

Not settled: `0x14bcd9da` owns Stream Finance's four vaults and their wrappers, and may take out what depositors paid in. It holds 35.3M USDC. No contract names it as their reserve.

## Raw files

`searched.txt` is the list of the 1,179 Safes searched. `storage.tsv` has every pair found in storage: the Safe (`v`, without `0x`), the contract, the number of writes, the first block and the slots. `code.tsv` has the pairs found in code. `hits.tsv` is both together, with names and functions, before any cut.
