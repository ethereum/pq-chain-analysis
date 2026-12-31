# What Safes hold themselves, beside what they can reach

One line per Safe at block 26,738,500, for Safes with $50,000 or more of their own: every token the Safe ever received,
ETH, and its positions in Aave, Compound, Morpho, Liquity, Uniswap v3 and PancakeSwap v3. Uniswap v4 and Aave v4 are
named when they were read. `card_value_usd` is what the card counted when this ran, usually what the Safe reaches in
other contracts.

Prices are the chain's own feeds, the vaults' own rates, or DefiLlama's at the block. A price says nothing about how
much of a thinly traded token can be sold. A holding isn't tested here: some tokens move only to accounts their issuer
has approved, so send it in a simulation before a card says it can be taken.

- `beea.tsv`: Safe cards of `parithosh:01a25a43-beea` whose money is counted elsewhere.
- `validator-wallets.tsv`: the 133 wallets with validators of `validator-withdrawals/wallets.tsv`, with Uniswap v4 and
  Aave v4. The stake isn't in it.
- `fixed-signer-wallets.tsv`: the 59 wallets of `validator-withdrawals/fixed_signers-output.txt`, without the stake.
- `0x2a2eb5aa` in the second list owns eleven Fluid positions. All are empty at the block.
