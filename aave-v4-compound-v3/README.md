# What the owner-key cards have in Aave v4 and Compound v3

Read for the 2,562 cards and entries of pattern PQ-12 on main (2027-01-02), each at its own block: what the address supplied, less what it borrowed.

- Aave v4: every reserve of the 16 spokes, and the 41 share vaults, of its five hubs (`spk.py` finds them from hub `0xcca852bc`).
- Compound v3: six markets, with their collateral.
- Prices: DefiLlama, at the time of each block.

`positions.tsv`: card, folder, status, block, `value.usd`, protocol, contract, reserve, token, amount (debt is negative), dollars, whether the card's text says "Aave v4" or "Compound v3". Many cards name a Compound deposit by its token (cUSDCv3) or as "Compound", so a False in the last column doesn't mean that the card leaves it out.

Run `spk.py`, then `lst.py`, then `av.py cnt2.json av.tsv`, with a node on port 8546.
