# Who paid in, and what they were paid back

A second reading of the 193 wallets whose card says `operator` or `mixed` (31 December 2026), after a helper of the census
found that one payer had only relayed a cross-chain mint and one owner had returned the wallet's own money (#6716).

- `readings.tsv`: per card, what came in, what the owners paid in and took out, and the same for every payer the card names.
  Etherscan's full lists up to block 26,738,500, every token with a DefiLlama price at that block, in dollars. Tokens
  without a price aren't counted. What an owner supplied through a protocol (a mint) isn't in `owners_in`.
- `an.py` reads the lists and the receipts of mints; `cmp3.py` compares with the cards; `det.py` splits a payer by token;
  `cctp.py` reads the sender named in a Circle message.

Result: #6921, 31 December 2026, "I read all 193 wallets again".

Checks of the lists themselves:

- `norm.py`: rows of one block that two pages both held were counted twice, because each row carries `confirmations`. It
  touched 12 lists and no owner's or payer's amount. `es.py` is the reader with that corrected.
- `bal.py`, `eth.py`: the sum of the rows against the node's balance, per token and for ETH. `loce.py` finds the blocks
  of a gap.
- `dep.py`: who paid the stakes whose withdrawal address is one of these wallets (eight of them). Validators' payouts
  have no row in Etherscan's lists.
