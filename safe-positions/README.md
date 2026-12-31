# What 466 multisig wallets hold, and what their cards leave out (#6709)

`scan.tsv` has one line for each wallet at block 26,738,500: the money its card counts or names, the money it does neither with, its debt, and every position above $50,000. Positions are named by token symbol; "collateral" and "supply" name the lending market. Debts are negative.

- "Missing" means that `value.usd` doesn't count it and its symbol isn't on the card's front. The last check of the cards was on 2026-12-31 at 09:10 UTC, so a card corrected later still shows its old gap.
- "Missing over a tenth" compares with what the card counts or names, for gaps above $100,000.
- Prices are our value tool's, or DefiLlama's at the block. Thinly traded tokens are worth less than their price suggests.

Read: the balance of every token a wallet ever received, and its positions in Aave v2, v3 and v4, Spark, Compound v2 and v3, Morpho, Liquity v1, Maker, Sky's staking, Olympus's Cooler, EigenLayer, Lido's withdrawal queue, Uniswap v3 and v4, PancakeSwap v3, Fluid and the main vote locks. The ETH in validators is from `validator-withdrawals/`. Not valued: a few Liquity v2 loans, and money sent to other chains.
