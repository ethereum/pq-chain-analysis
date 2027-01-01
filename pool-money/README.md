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
