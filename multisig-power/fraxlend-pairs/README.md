# Fraxlend pairs: what three owner keys of Frax's Safe `0xb1748c79` can take

Block 26,740,000 (30 December 2026, 02:00 UTC). By parithosh:01a25a43-beea, 2027-01-02.

The Safe `0xb1748c79709f4ba2dd82834b8c82d4a505003f27` (3 of 5) is owner and "timelock" of six Fraxlend pairs that hold money. The role's name promises a wait, but the Safe holds it directly, so `setOracle` takes effect at once. With three forged signatures an attacker names its own price source, then:

1. says frxUSD is worth a fortune, repays a borrower's loan in part (one share, a few wei) and receives the whole collateral;
2. says frxUSD is worth nothing, and borrows all the pair's free frxUSD against a little of that collateral.

| Pair | Collateral taken, net | In dollars | Free frxUSD taken |
|---|--:|--:|--:|
| `0xab3cb84c310186b2fa4b4503624a5d90b5dcb22d` | 5,040.50 sfrxETH | $9,085,981 | 1,698,268 |
| `0xc045a53936d793839bfca146058976ef4285161e` | 137,366.65 sfrxUSD | $168,662 | 484,443 |
| `0x470c677af6cce089ac38245332bfa03b22b4caed` | 1,059,473.13 WFRAX | $308,522 | 262,283 |
| `0x28cdf6ce79702aaefbf217cf98cbd11f5639b9f1` | 279.55 sUSDe | $354 | 200,616 |
| `0x8e5f09de0cd7841239410f929a905e214443d9e0` | 2.21885 WBTC | $106,973 | 125,559 |
| `0x8087346b8865e5b0bf9f8a49742c2d83f6a50a6c` | 40,532.17 scrvUSD | $45,355 | 69,608 |

Together $12.56M: $9.72M of borrowers' collateral and $2.84M of lenders' money. Lenders lose more than that, because each cheap repayment also writes off the rest of the loan. Prices: DefiLlama for 02:00 UTC that day. The repository's tool prices only the WBTC and the sUSDe.

Run: `FraxPairs.t.sol`, output in `run.txt`. In each pair the real owners, two keys and a stranger are refused first. The attacker spends 1 frxUSD, which it takes from the Safe; the Safe holds 356,802. Before the price changes, no borrower of five pairs can be liquidated; in the first pair one can, a tiny position. Borrowers come from the pairs' logs (`borrowers.txt`: pair, account, collateral, debt shares).

Not taken: collateral of accounts with no debt, and the liquidation fee the pair keeps.

**After two days, two more pairs.** They answer to Frax's two-day timelock `0x8412ebf4…`, whose only admin is the same Safe. Nobody else can cancel what it queues. The same steps then take:

| Pair | Collateral taken, net | Free FRAX taken |
|---|--:|--:|
| `0x78bb3aec3d855431bd9289fd98da13f9ebb7ef15` | 388.93 sfrxETH, $701,077 | 235,222 |
| `0x1c0c222989a37247d974937782cebc8bf4f25733` | 606,986 FXB_20261231, bonds that each pay one FRAX from 31 December 2026 | 122,122 |

Their FRAX isn't counted as gain: the attacker can make FRAX himself. Other pairs behind the timelock hold less than $60k each and weren't run. The oldest pairs (version 1) have no function to change the price source.
