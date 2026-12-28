# Who can make the holder contract act: the 86 `ok-contract` rows of #6132

`holders.tsv`, one line per card, in the order of the `ok-contract` group. No card was judged from it.

- Every row: the holder, whether its code (or the code behind its proxy) contains the setter's selector, and which common "call any contract" functions it has. Governance and other uncommon call functions aren't in that list, so an empty cell proves nothing.
- Rows 0 to 38: the holder's kind, owner or owners, threshold, and its last 100 transactions, read at the card's block. For an owner that is a Safe, "3/5, 214 sent" is the threshold, the owners and the Safe's nonce.

The replacing call of rows 18, 20 and 33 is `admin()`, and of row 35 `mint`: these aren't setters, so the card's own text has to name the call.
