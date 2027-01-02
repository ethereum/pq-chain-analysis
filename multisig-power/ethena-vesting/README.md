# Ethena's vesting contracts: what four owner keys of `0xdedc15fa` can take

Block 26,740,000 (30 December 2026, 02:00 UTC). By parithosh:01a25a43-beea, 2027-01-02.

The Safe `0xdedc15fa923d4e147875c63c0a97f85f178dfe96` (4 of 10) owns five contracts that pay out vested ENA and sENA. With four forged owner signatures all five can be emptied at once, with no wait.

| Contract | Holds | At the block's price |
|---|---|---|
| `0x2146aa5807d96e6b2922a149cee870f17347f1d0` | 1,157,784,934 ENA | $135.6M |
| `0x54b8c65f0635fd91c8729dd3269c630d9aed54e5` | 81,634,934 ENA | $9.6M |
| `0x00d851badd3432adeeaf65dedc309c9f078f4c5a` | 18,905,411 sENA | $2.2M |
| `0x42b6d0829f83d3e064ce4c8a1ec044b22ffa05d7` | 13,490,886 sENA | $1.6M |
| `0xa4d47a2ca5f11175323155e1258bb15932f0534c` | 11,243,968 sENA | $1.3M |

Together $150.3M. Prices: DefiLlama for 02:00 UTC that day, $0.117116 for ENA and $0.118845 for sENA. The repository's tool prices neither, so no card's `value.usd` counts this. 1.24 billion ENA is 8% of all ENA, so selling it would push the price far down: read the sum as what it is marked at.

## What was run, and what was only read

All five are copies of `0xb7486b5bd2d14714950b082eafebe9822a1d96ee`, whose source isn't published. Two kinds of evidence:

- Run on a fork (`EthenaVest.t.sol`, output in `run.txt`): four test keys in the owners' places empty all five; the real owners, three keys and a stranger are refused. Four keys can also replace the list that claims are checked against. After the owner calls the function `0xe74e34a0`, the contract is frozen: the Safe itself can no longer withdraw, replace that list or change the module, and a recipient's real claim still pays the same 2,500,000 ENA.
- Read from the decompiled code (`decompiled.txt`, heimdall 0.9.2, which garbles parts of it): only the owner can withdraw; the contract keeps back `totalReservedAmount`, which is 0 on all five; no function ends a freeze. There is no wait, second role or pause in it. The Safe has no guard and no module.

## Whose money it is

Recipients claim month by month. A claim shows the contract one grant (an amount, a start and an end) and a proof that the grant is on the list. Until someone claims, a grant is known only to whoever keeps the list: the chain holds just its root. So how much of the balance recipients had already earned on that day can't be read, nor how much is still Ethena's to take back.
