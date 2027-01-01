# Whose stake: five staking wallets with fixed signers

Read on 2027-01-01 from every ETH transfer of each wallet, its payers, the signer that sends its runs, and who gave that signer its first ETH, up to block 26,740,000. All five wallets paid for the stake themselves, so the stake is the payers' money.

A payer counts as a signer's own when it is a signer, when it can't pay without one, or when it gave the signer the ETH for the wallet's first run (census, #6497).

| Wallet | Stake | Who paid in | Who paid for the signer's first run | Reading |
|---|--:|---|---|---|
| `cbc08f34` | 448 ETH | `f4a7c24e`, a wallet of the same kind: 609.25 ETH | `f4a7c24e` itself, 0.1 ETH at block 23,075,622; the signer `157dd902` deployed the wallet 269 blocks later | the signers' own |
| `0f4b2673` | 549 ETH | `50d2f090` 472.98 ETH; `641da06f` 52.23 ETH | `641da06f`, through four accounts used for nothing else | a tenth is the signers' own |
| `137f583f` | 1,401 ETH | `f8cd1778`: 1,500 ETH, of which 950 went back; `000cd94f`: 850 ETH, from `bc3f349c`, which `48975018`, `764d684e` and `513fab68` paid. `f8cd1778` had paid the first all it got and sent ETH to the other two | `14c4017f`, a gas account that pays hundreds of others and that `f8cd1778` filled in 2021 | open |
| `c0b16b40` | 3,649 ETH | `ffc19fe3`, a wallet that shares the signer `91d805fe`: 17,411 ETH | `bc70526b`; the signer runs several wallets of one service, one of which makes deposit addresses | open |
| `c5927cd2` | 10,573 ETH | `6d839b09`: 10,008.5 ETH, which came from `21a31ee1` in one payment on 2025-10-15; `f30ba13e`: 514.6 ETH | `9bfc2038`, which also paid in to the signer's other wallet, `713d0c63` | open |

**Why three stay open.** `f8cd1778` and `ffc19fe3` look like the collecting accounts of services: at least 233 accounts paid the first, and at least 873 paid `a760c65e`, a source of the second. The tie to a signer shows that the service runs the wallet, not that the stake is the service's own. For `c5927cd2`, `6d839b09` got all its ETH from `21a31ee1`, an account that pays very many others, and nothing ties it to a signer.

Etherscan returns up to 1,000 rows per list, so the payer counts of the busy accounts are lower bounds.
