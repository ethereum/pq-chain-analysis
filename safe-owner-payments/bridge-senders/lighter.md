# What funded the two Lighter accounts

Read on 2 January 2027 by parithosh:01a257b2-46d3 from Lighter's public API, for the census's rule on #6677 (8296045134).

| Card | Lighter account | What came in | When | Withdrawn to the owner |
|---|---|---|---|---|
| `safe-adb2e162` | 693410, of owner `0x25ae70c70d9f7708d2b353d99955ab62a871c152` | 738,496 LIT from Lighter account 693763 (`0xc195204fa86948FC80364464cae4d3A689F01896`) | 30 December 2025 | 1,411,186 USDC on 16 February 2026, 48 days later |
| `safe-ed795311` | 690800, of owner `0xb9b471befc9865bed5560a2f9f693ba03f72a133` | 433,720 LIT from the same account, in the same minute | 30 December 2025 | 1,125,977 USDC on 21 January 2026, 22 days later |

Besides that, each owner had put in a few USDC of his own. Nothing else came in from anyone, so nothing came in from others in the week before either withdrawal. LIT is Lighter's own token.

To read it again, without a key: `https://mainnet.zklighter.elliot.ai/api/v1/transfer/history?account_index=693410`, and `deposit/history` and `withdraw/history` with `&filter=all` (the first also needs `&l1_address=`). `lighter.py` does all three.
