# Whose stake lies behind the staking pools with a card

Read at block 26,740,000. Holders are accounts with more than 0.000001 of the token, summed from every transfer (Xatu, `canonical_execution_erc20_transfers`, distinct by transaction and index). The sums match each token's `totalSupply()`.

| Pool | Card's Safe or contract | Token or claim | Holders | Largest holder |
|---|---|---|--:|---|
| Liquid Collective | `0x8ee3fc0b` | 214,432 LsETH, for 241,376 ETH (`totalUnderlyingSupply()` of `0x8c1bed5b`) | 678 | 61,929 LsETH (29%) |
| Ankr | `0xa3464e1b` | 6,377 ankrETH, for 7,934 ETH at the token's own ratio | 1,619 | 959 ankrETH (15%), the pool itself |
| Swell | `0x20fdf475` | 8,847 swETH, for 10,073 ETH at the token's own rate | 9,948 | 5,052 swETH (57%) |
| Rocket Pool | `0xb8e78388` | 290,399 rETH; the rest is node operators' own ETH, 4,177 registered | 18,283 | 17,472 rETH (6%) |
| Everstake | `0x2bb6304c`, `0x482baa3f` | the pool's accounting contract `0x7a7f0b3c` counts 535,084 ETH of depositors | not read | see below |
| EigenLayer pods | `0x369e6f59`, `0x461854d8` | 563 pods with validators, each with another owner (`podOwner()`) | 563 | |
| EigenLayer stETH strategy | the same | 33,451 accounts paid stETH into it | | |
| StakeWise vault `0xac0f906e` | `0x033e5bae` | 1,358 accounts got shares of the largest vault | | |

Everstake: the last 1,000 transactions to the pool `0xd523794c` before block 26,740,000 begin at block 26,679,432. In them 678 accounts paid in 3,574 ETH, the largest 750 ETH. The pool names the vault `0x19449f0f` as its withdrawal treasury and `0x6be457e0` as the withdrawal address of its validators.

## Two more contracts behind admin Safes

- **Eclipse's bridge treasury `0xd7e4b67e`** (cards of Safes `0x47203424` and `0x7b2c1cbb`): the bridge `0x504392f0` pays ETH in and out of it for people who move ETH to and from the Eclipse rollup. Of its last 1,000 ETH movements inside other transactions before block 26,740,000 (from block 26,174,438), 921 went out, to 424 accounts, 109.8 ETH together.
- **Ampleforth's timelock `0x223592a1`** (card of Safe `0x57981b1e`): it got 2,665,916 USDC from the Safe that is its admin, 500,000 from a Safe `0xc3a94737` and 11,600 as fees, and sent 643,638 away. The Safe had got 2,548,338 of that USDC from `0x9d0f65a3`, after the timelock had handed it 7,437,653 AMPL. So the money is the project's own treasury.

## Six large cards: Mellow's vaults, Ondo's tokens, Centrifuge's JAAA (#7105)

Read at block 26,740,000, holders counted as above. The sums match `totalSupply()`.

**Mellow** (cards of Safes `0xabe20d26`, `0xeb1cafbc`, `0x0dd73341`). Most shares of the inner vaults lie in Lido Earn, whose shares people hold.

| Share token | Supply | Holders | Largest holder |
|---|--:|--:|---|
| strETH `0xcd3c0f51`, of vault `0x277c6a64` | 83,813 | 510 | 82,625 (98.6%), a subvault of Lido Earn ETH (`0xc5901c24`, its `vault()` is `0x6a37725c`) |
| Lido Earn ETH `0xbbfc8683`, of vault `0x6a37725c` | 87,303 | 2,789 | 16,075 (18.4%), the plain account `0xee9535a8` |
| Experimental earnUSD `0x3d561e1e`, of vault `0x0cc65147` | 47,722,894 | 1 | all of it, a subvault of Lido Earn USD (`0xe3e0111e`) |
| Conservative earnUSD `0xd9543aff`, of vault `0xdf0fb76d` | 4,010,275 | 1 | all of it, a subvault of Lido Earn USD (`0x77b9441d`) |
| Lido Earn USD `0x4ce1ac8f`, of vault `0x014e6da8` | 51,465,153 | 553 | 42.9%, a subvault of the strETH vault (`0x181cb55f`) |

- The vaults pay holders out. Redeem queue `0x095bfaca` of Lido Earn ETH sent 135,118 wstETH to 1,444 accounts, `0xb5984d87` 4,666 wstETH to 581. Redeem queue `0x9e36a74f` of Lido Earn USD sent 45,315,667 USDC to 496 accounts, `0x95092a7a` 9,284,763 USDT to 51 (blocks 24,000,000 to 26,740,000).
- The largest holder of Lido Earn ETH, `0xee9535a8`, was paid 17,048 wstETH there itself (`0x192bfec8…28a1`).
- The fee account `0xccf2daba` holds 249.7 Lido Earn ETH (0.3%) and 90,392 Lido Earn USD (0.2%). The strETH vault's fee account holds none of its shares.

**Ondo** (cards of Safes `0x71a4d411`, `0xcd35671d`). The 78 tokens of `multisig-power/fork/ondo-tokens.tsv`, $698.9 million at its prices, have 25,516 holders, 18,805 of them with $1 or more.

| Holder | Worth | Share | What it is |
|---|--:|--:|---|
| `0xa0533554` | $43.9 million | 6.3% | a plain account, owner not known |
| `0x335fba1f` | $42.3 million | 6.1% | a Safe with seven owners, none of them an owner of Ondo's Safes named here |
| `0x5820f260` | $36.1 million | 5.2% | a Safe with five owners, likewise |
| `0x8f25d6c6` | $31.1 million | 4.4% | a Safe with seven owners, likewise |
| `0x3312cc37` | $30.9 million | 4.4% | Ondo's own Safe: 30,902,785 USDon, 86% of that token |

Holders sell the tokens back through Ondo's `GMTokenManager` (`0x2c158bc4`, `redeemWithAttestation`).

**Centrifuge** (card of Safe `0x97117300`). JAAA `0x5a0f93d0`, 334,127,526 tokens, 22 holders.

| Holder | JAAA | Share | What it is |
|---|--:|--:|---|
| `0x491edfb0` | 124.8 million | 37.4% | Grove's `ALMProxy` |
| `0x5d2c428e` | 105.0 million | 31.4% | not established: no code, never sent a transaction |
| `0xb0ec6c44` | 74.2 million | 22.2% | Aave Horizon's deposits of JAAA |
| `0x798712d8` | 17.3 million | 5.2% | Centrifuge's `PoolEscrow` |
| `0xd7e43ad1` | 3.3 million | 1.0% | Centrifuge's `Escrow` |

The fund's manager `0x42b71ced` issued 192.8 million JAAA to `0x5d2c428e` with no payment in that transaction (`0xcba2d2fd…6df3`), and later took 152 million back out of it and cancelled them (`0x5b876192…4ccf`). That fits an investor who pays off chain, and an account the manager keeps for itself. Nothing on chain tells which, so whose money JAAA is stays open.

## Kiln's vaults and pools, behind Safe `0x418c1f1f` (#6876)

Read at block 26,738,500, holders counted as above; redeemers over each contract's whole life.

**The stake.** The two staking contracts are the withdrawal address of two of Kiln's pools (`pool()`). The pools' shares lie with contracts that each give out a token of their own, and people hold those.

| Staking contract | Pool | Shares | ETH behind them (`totalUnderlyingSupply()`) | Exit queue paid out |
|---|---|--:|--:|--:|
| `0x3a11dfc1` | "Kiln vPool Shares" `0x00a0be1b` | 175,691 | 194,216 | 544,885 ETH to 80,348 accounts (`0x8d6fd650`) |
| `0x116ba62f` | "Coinbase Cloud vPool Shares" `0x8eea6cc0` | 101,769 | 112,588 | 146,051 ETH to 37,617 accounts (`0x86358f7b`) |

| Token on top | Pool | Pool shares held | Holders | Largest |
|---|---|--:|--:|--:|
| On-Chain Staked Ethereum `0x2401c39d` | Kiln | 110,327 (63%) | 40,546 | 4.6% |
| Pooled Staked ETH `0x5db5235b` | Kiln | 50,030 (28%) | 7,679 | 2.4% |
| CoolWallet Staked ETH `0x42ecf9bd` | Kiln | 8,073 (5%) | 991 | 3.1% |
| Crypto.com Defi Wallet ETH `0x437636e4` | Kiln | 2,936 (2%) | 4,634 | 5.7% |
| LC Staked Shared ETH `0xc4dcb059` | Coinbase Cloud | 61,412 (60%) | 10,376 | 2.4% |
| Coinbase Wallet Staked ETH `0x30a4aa1d` | Coinbase Cloud | 36,173 (36%) | 60,448 | 7.4% |
| MEW_Coinbase Staked ETH `0xba1613cf` | Coinbase Cloud | 2,652 (3%) | 534 | 8.1% |

The rest is mostly in the exit queues, for people who asked for their ETH back.

**The vaults.** Each vault is its own share token.

| Vault | Holders | Largest | Accounts that redeemed |
|---|--:|--:|--:|
| `0x4d431856` | 1,047 | 9.9% | 2,135 |
| `0xd2011d31` | 1,028 | 9.8% | 2,215 |
| `0xb9e62cb9` | 816 | 7.7% | 1,835 |
| `0x96b22eb7` | 921 | 12.2% | 2,052 |
| `0x334f5d28` | 1,111 | 9.3% | 2,585 |
| `0x2df453aa` | 618 | 18.4% | 1,244 |
| `0x32311453` | 310 | 3.9% | 539 |
| `0xe7bf38c6` | 269 | 28.7% | 578 |
| `0x13a5a916` | 450 | 15.4% | 739 |
| `0x75e4ce66` | 878 | 17.5% | 1,975 |
| `0x9c4e4c15` | 285 | 13.0% | 500 |
| `0xc81ab5de` | 418 | 53.2% | 1,109 |

## StakeWise's vaults, behind the Keeper and the merge checker (#7024, #7025)

Read at block 26,738,500. Shares from every vault's events (Xatu, `canonical_execution_logs`, distinct by block and log index: deposits, moves from StakeWise's old pool, fees, exits), and checked with `getShares()` for every account named here. "Own" is what the vault's admin, its fee account and accounts run by the same keys hold.

| Vault | ETH | Holders | Largest holder | The operator's own |
|---|--:|--:|---|---|
| `0xac0f906e` | 141,335 | 1,435 | 19% | 328 ETH (fees) |
| `0x4fef9d74` (MetaMask's) | 59,248 | 68,294 | 10% | 395 ETH (fees), 0.7% |
| `0xe6d8d8ac` | 58,552 | 8,613 | 7% | 9 ETH |
| `0xb266274f` | 24,515 | 22 | 9%; 66% is on its way out to people who asked for it | 16 ETH |
| `0x663a8c9e` | 8,692 | 3 | 6,156 ETH, Safe `0xcfe9c9a8` | **all of it** |
| `0x4aafdb91` | 8,175 | 31 | 7,208 ETH, account `0xbd540533`, not known | 0 |
| `0x4c09bc47` | 5,924 | 1,915 | 4% | 3 ETH |
| `0xb144b3b2` | 5,595 | 2 | 3,051 ETH, Safe `0xcfe9c9a8` | **all of it** |
| `0xa8cb2e35` | 5,347 | 7 | 2,154 ETH, account `0x508a33e9`, not known | **481 ETH, the admin itself** |
| `0x47fd7ac6` | 5,149 | 1 | 5,148 ETH, account `0x92a02cdc` | **all of it** |
| `0x663580b3` | 3,259 | 38 | 18% | 1 ETH |
| `0x4425bb38` | 2,337 | 4 | 2,127 ETH, multisig `0x66ca70f1`, not known | 0 |
| `0xdbae7490` | 2,101 | 4 | 2,016 ETH, account `0x5bf29561`, not known | 53 ETH (fees) |
| `0x729970a3` | 1,924 | 2 | 1,920 ETH, account `0x19634a3e`, not known | 1 ETH |
| `0xb36fc5e5` | 1,655 | 44 | 29% | 0 |
| `0x8a93a876` | 1,653 | 42 | 1,465 ETH, account `0x28a55c4b`, not known | 0 |
| `0x8216e50b` | 906 | 5 | 896 ETH, the admin | **896 ETH** |
| `0xb1e3ca42` | 750 | 1 | 750 ETH, Safe `0xcfe9c9a8` | **all of it** |
| `0x1b3ce55d` | 478 | 63 | 42% | 5 ETH |
| `0x5610297e` | 441 | 19 | 84% | 4 ETH |
| `0x089a97a8` | 382 | 6 | 58% | 40 ETH |

How the accounts are tied to the operators:

- **`0x47fd7ac6`:** `0x92a02cdc`, which holds all its shares, is one of the two owners of the Safe `0x830b0c3f`, the vault's admin.
- **`0x663a8c9e`, `0xb144b3b2`, `0xb1e3ca42`:** one admin, Safe `0x25854e2a`. The holder `0xb47b3eef` is a Safe whose three owners are all owners of that admin. The holder `0xcfe9c9a8` is a Safe with one owner, `0x93f96d07`, who is also the only owner of `0xcb915b7e`, the fee account of `0x663a8c9e`.

Without MetaMask's vault, the twenty vaults have 280,979 ETH at stake. About 21,600 ETH of it, 8%, is the operators' own.
