# Who paid into these Safes, and the owners' share of what they hold today

A Safe or other contract that paid in and is tied to the owners is left out of their share, because where its own money came from is not read here. Read from Etherscan's full lists (ETH, internal transfers, tokens) up to block 26,740,000 by `held/who.py`, a driver for `../../safe-owner-payments/held-today/held.py`. Amounts are at the block's prices, for tokens with a price. The three shares: an outflow takes every source in proportion; the newest money leaves first; what goes to the owners comes off the owners' part first. "Owner side" is the owners now and before, and an account that gave an owner more than half of its ETH when that owner ran the Safe. Money that an exchange's hot wallet sent straight to the Safe counts as an outsider's, because nothing names who asked for it.

## 0x7c5aaa2a20b01df027ad032f7a768ac015e77b86

Holds $27,359,601 in priced tokens. Owners' share: 0.0%, 0.0%, 0.0%. Former owners: 0x13b9a188b5de2e77361656b57ed3b39b24997898, 0x34e7d686494e261fc18608de065851444a299dd3.

| Account | Side | Paid in | Took out | Code, bytes |
|---|---|--:|--:|--:|
| `0x1111111254eeb25477b68fb85ed929f73a960582` |  | $21,540,136 | $20,014,856 | 22484 |
| `0x267be1c1d684f78cb4f6a176c4911b741e4ffdc0` |  | $36,692,381 | $0 | 0 |
| `0xec148a24acd70edb1d2081f541d6704ceaf3d632` |  | $0 | $11,273,828 | 0 |
| minted or burned |  | $5,842,981 | $0 | 0 |
| `0xdd3f50f8a6cafbe9b31a427582963f465e745af8` |  | $0 | $5,388,201 | 12350 |
| `0x9008d19f58aabd9ed0d60971565aa8510560ab41` |  | $1,797,176 | $1,822,717 | 16165 |
| `0x277dd14c04851ea45d98628d3071e9dfa10b1821` |  | $0 | $12,116 | 45 |
| `0x13b9a188b5de2e77361656b57ed3b39b24997898` | former owner | $0 | $3,079 | 0 |
| `0xa4e0faa58465a2d369aa21b3e42d43374c6f9613` |  | $1,675 | $0 | 22142 |

Gave an owner most of its ETH: `0x13b9a188b5de2e77361656b57ed3b39b24997898` to `0xef575c35b84d1bd3d9af7cbd0be89bf3772433f6` (5 of its 5 runs).

Not the owners', by the first count: `0x267be1c1d684f78cb4f6a176c4911b741e4ffdc0` $36,692,381.

