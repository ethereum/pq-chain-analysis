# Whose tokens Native's bridge `0xcebfc5df` holds (#6921)

Read at block 26,700,000. The bridge holds 13,167.98 USDT and 8,787.85 USDC. That is exactly the sum of its 18 open orders: orders with an `OrderCreated` event (1,294 in all) and neither `Claimed` nor `Refunded`.

**Every one of the 18 was filled on the other chain,** so the people who swapped have been paid. `destOrder(recipient, quoteId)` of the bridge there says "completed" for each, read on 2027-01-01 at public nodes of BNB Chain and Base. What the bridge still holds is owed to the market maker named in each order (`settler`).

| Market maker | Open orders | Owed | Share | Who it is |
|---|--:|--:|--:|---|
| `0x129b3d9a` | 15 | $18,500.62 | 84% | the operator's own, see below |
| `0x26a56528` | 3 | $3,455.21 | 16% | nothing ties it to the operator: funded by `0x1eb1ada2`, which is also its settler in Native's vault |

**Why `0x129b3d9a` is the operator's:** the account `0xbf381e1c` ran seven transactions of the bridge's owner, Safe `0x83fc28e6` (the first is `0xcb3cb349…1f57`). The same account sent `0x129b3d9a` its first ETH (`0x21d6c583…8b26`), and the bridge's refund account `0xfccbaff3` its first ETH too (`0xc2b75d52…1c9a`).

| Order | Market maker | Amount | To chain | Bridge there | Filled (UTC) |
|---|---|--:|--:|---|---|
| `0x799e43a04da640b382f016d8470709fc` | `0x129b3d9a` | 4,029.96 USDT | 56 | `0x5b933868` | 2026-05-14 14:21 |
| `0xd714f208d9324c569a8afb8f63113c31` | `0x129b3d9a` | 3,065.80 USDC | 56 | `0x5b933868` | 2026-05-14 16:08 |
| `0xf3783aa7b4cc4499bb0c4944af812000` | `0x129b3d9a` | 2,999.87 USDT | 56 | `0x5b933868` | 2026-05-14 12:49 |
| `0x1bf357e548b9453b893e0e6acb9b9786` | `0x129b3d9a` | 2,265.70 USDC | 8453 | `0xa11f7cde` | 2026-05-14 13:46 |
| `0x836dbb0dbad747e7ba0402507ce0e817` | `0x26a56528` | 1,916.86 USDT | 56 | `0x5b933868` | 2026-05-14 11:36 |
| `0x74ae6007525a449795271cb0fb6de386` | `0x129b3d9a` | 1,892.05 USDT | 56 | `0x5b933868` | 2026-05-14 14:08 |
| `0xf84b6ce2afed4a5499e5bcf82d87d603` | `0x129b3d9a` | 1,268.00 USDT | 56 | `0x5b933868` | 2026-05-14 17:40 |
| `0x5b98bfda04bb4d03aa5cc2e4f62709e7` | `0x129b3d9a` | 1,067.40 USDC | 8453 | `0xa11f7cde` | 2026-05-14 14:49 |
| `0xf833617af96b4f12bbf60a946cc68a29` | `0x26a56528` | 1,000.00 USDC | 8453 | `0xa11f7cde` | 2026-05-14 11:34 |
| `0x42c9e9068c9e472db44a696ba06e2781` | `0x129b3d9a` | 856.55 USDC | 56 | `0x5b933868` | 2026-05-14 13:00 |
| `0x03a6889812ba4e19a795bccb7534ceca` | `0x26a56528` | 538.35 USDT | 56 | `0x5b933868` | 2026-05-14 12:28 |
| `0xd91efb8b2bc645bd9ac7dad5a9c553ff` | `0x129b3d9a` | 522.89 USDT | 56 | `0x5b933868` | 2026-05-14 16:39 |
| `0x40bf8d9997a14f95a8154e56b9bd3a2a` | `0x129b3d9a` | 500.00 USDC | 8453 | `0xa11f7cde` | 2026-05-14 17:30 |
| `0x6cd1bdf63a444cf49cc03f6321092e1f` | `0x129b3d9a` | 12.00 USDC | 56 | `0x5b933868` | 2026-03-02 07:45 |
| `0xdc4cac5f685243ab859dbd536619e625` | `0x129b3d9a` | 5.10 USDC | 56 | `0x5b933868` | 2026-03-02 06:57 |
| `0x9a85cb95c68b4033ba7ada6c553ba36a` | `0x129b3d9a` | 5.10 USDC | 56 | `0x5b933868` | 2026-03-02 06:59 |
| `0xe0ec68ef403b4feab152900899ff4944` | `0x129b3d9a` | 5.10 USDC | 56 | `0x5b933868` | 2026-03-02 07:20 |
| `0x7cab277add3948e69e8178e5e6b569e4` | `0x129b3d9a` | 5.10 USDC | 8453 | `0xa11f7cde` | 2026-03-02 07:29 |

Bridge on BNB Chain (56): `0x5b933868f5e710070b146213ed2cd71628e465c1`. On Base (8453): `0xa11f7cde7402093ff4d24a91fd8cdcc8aa0c96a8`.
