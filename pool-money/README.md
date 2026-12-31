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
