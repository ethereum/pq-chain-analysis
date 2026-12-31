# Five wallets whose signers nobody can change, with validators: who paid in

Read on 2026-12-31 for #7037, up to block 26,740,000. ETH from Xatu's call traces (`canonical_execution_traces`, each transfer once), tokens from Etherscan's lists read to their end. "Deposit addresses" are the Forwarder contracts the wallet itself created (`canonical_execution_contracts`, factory = the wallet); each passes what it gets on to the wallet.

| Wallet | Deposit addresses it created | Accounts that paid into those | Accounts the wallet paid | On both sides |
|---|--:|--:|--:|--:|
| `0xd6a062ca` | 69,346 | at least 14,465 | 18,005 | at least 1,765 |
| `0x212b32f8` | 50,086 | 1,868 | 3,485 | 288 |
| `0x15a28b17` | 1,548 | not counted | 47 | 0 paid in directly |
| `0x8c6bbdef` | 0 | | 3 | 0 |
| `0x004c2681` | 0 | | 7 | 1, another wallet of the same group |

- **`0xd6a062ca` and `0x212b32f8` take deposits for thousands of accounts and pay them out again.** That is how a service keeps its customers' money. Their stake was paid from the same wallets: `0xd6a062ca` sent 8,960 ETH to Figment's depositor `0xf0075b3c`. How much of either wallet is the service's own isn't shown.
- **`0x15a28b17`:** 3,116 of its 3,204 ETH came through one deposit address, `0xb40e0767`, whose first payments are all from one account, `0xf7d58e67`. That shows one large payer and not whose money it is.
- **`0x8c6bbdef`:** 42,013.55 of 42,067 ETH came from `0x1157a207` in four payments from block 23,070,747 on; the wallet then staked 40,992 ETH. `0x1157a207` is a plain account that at least 926 accounts paid 8.8 million ETH in all. It passes money on for many, so it says nothing about the owner.
- **`0x004c2681`:** 71,168 ETH came from `0x70b2128d` and 9,324 from `0x10a9309c`, two wallets of the same kind. The first ETH was `0x10a9309c`'s, in block 16,543,847. 63,893 of the 64,193 ETH that `0x10a9309c` ever got came from `0x941b4fdb`, a plain account that 6,045 accounts paid and that paid 6,862, 616 of them on both sides. So the money comes from a service's common account; whether the staked part is its customers' or its own isn't shown.
