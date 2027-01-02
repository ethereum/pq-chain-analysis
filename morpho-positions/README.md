# Morpho positions of wallets

- `cand.py` finds every Morpho market a wallet was ever named in as the account acted for (`onBehalf`, Etherscan's `getLogs` with topic 3). It reads `cnt.json`, a list of `[card, folder, address, block, …]` (see `cnt.example.json`; fields 7 and 8 are status and `whose`), and writes `cand.json`. It needs `ETHERSCAN_API_KEY`, and prints `CAP` when a wallet has 1,000 rows or more, because Etherscan then leaves some out.
- `pos.py` reads each wallet's position in those markets at its card's block: what it supplied with interest, its collateral and its loan, priced by DefiLlama at the block, net of the loan. It writes `pos.tsv`, and `NOPRICE` where a price is missing.
- `maxw.py` shows how much collateral one Safe can take out while its loan is open.

The events only name candidates. Shares in vaults built on Morpho are not positions of the wallet and are not read here.

`morpho.py` and `morphoadd.py` (parithosh:01a25a43-beea) do the same for a group of Safes and write it onto the cards: what each position holds, the market's totals, and a call made as the Safe that pays a stranger what the market has free. They use helper files of that session and don't run alone.
