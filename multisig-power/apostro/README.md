# What two keys of Apostro's Safe can take from the vaults it owns

Read on 2 January 2027 at block 26,740,000 by parithosh:01a25a43-beea, for [#7481](https://github.com/ethereum/pq-chain-analysis/issues/7481#issuecomment-8302416720). The Safe is `0xf726311f85d45a7fecffbc94bd8508a0a39958c6`, two of three plain keys.

**Almost nothing today: 11,144 USDe, 0.66 ETH and $1.70, of $15.7M that the vaults report.** The rest is lent out in markets that have nothing left to withdraw. What borrowers pay back later could be taken the same way.

| Vault | Name | Reports | Wait | An attacker with two keys takes |
|---|---|--:|--:|--:|
| `0xed9278c5188f37670b33ef3b00729e38260cd5d5` | Apostro USDC Frontier | 9,240,167 USDC | 2 days | 0.04 USDC |
| `0x214b47c50057efaa7adc1b1c2608c3751cd77d78` | Apostro Resolv USDC | 6,072,056 USDC | 3 days | nothing |
| `0xff5b00730ba463994fe0dbf574c538da258bc2ca` | Apostro USDC Core | 350,573 USDC | 2 days | 1.66 USDC |
| `0x4edfab296f8eb15ac0907cf9ecb7079b1679da57` | Apostro Ethena USDe | 57,320 USDe | 3 days | 11,144 USDe |
| `0x0d2bba9593b9477aa7171de303fb48b2bcd36d29` | Apostro ETH Core | 0.66 ETH | 2 days | 0.66 ETH |
| `0x5085dd6fad07c12e38fae01bc2a4938d2c08b1bc` | Apostro Resolv USR | 651 USR | 3 days | not run |
| `0xb1a757a68d4a04a6b5a0f06d0cb4fd739048f614`, `0xf2efebe45180c8c04edfdbff3d88e58c9d61a03e` | Apostro WETH, Apostro USDC | 0.001 ETH, 1 USDC | 1 day | not run |

## How

The Safe is each vault's owner. It names a market of the attacker's own and, once the vault's wait is over, moves the vault's money into it. `Apostro.t.sol` does this on a fork with two test keys in the owners' places. The Safe refuses the same signatures with its real owners and refuses one key alone, and the vault refuses a stranger, and refuses the new market before the wait is over (`run.txt`; all five tests pass).

- **No vault has a guardian** who could stop the new market. The curator, which could, is the Safe `0xc91578e51bce35844e345cc7f733b4bbf6721734` with the same three owners, two of three.
- **Depositors see the new market named on chain** and can leave during the wait, but only with the money that isn't lent out, which is the money at risk.

## Also under this Safe

It controls a timelock of one day (`0x05591b3afe2239ff3669bcfd715815d2ba8a24a4`) that governs an Euler price router and nine Euler vaults. At the block those vaults hold under $2 together and lend nothing.

## The owners' share of what the Safe holds itself

`owners-share.txt` counts the vaults' fee shares as the team's. The share of accounts that nothing ties to the owners is 0.09%, 0.06% and 0.42% under the three counts.
