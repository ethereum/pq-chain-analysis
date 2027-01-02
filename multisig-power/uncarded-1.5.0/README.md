# Safes with version 1.5.0's short proxy, which the wider search skipped

Read on 2 January 2027 by parithosh:01a25a43-beea, at block 26,740,000.

- **The gap:** Safe 1.5.0 can deploy a proxy of 123 bytes. `../uncarded-wider/` looked only at the longer proxies (170 and 171 bytes) and at other contracts, so it read none of these. Of the 123 Safes on our first list that it never read, 71 have the short proxy.
- **How many there are:** about 175,000 contracts with that code, from block 22,917,079 on, by Xatu's list of contracts. All but 2,097 never received a large amount of any token: at least 1e11 units of a token with few decimals, or 2e19 of another. One token that was sent to over 100,000 of them is left out.
- **`safes.tsv`:** twelve without a card or a place on the first list hold $1M or more that can be sold.
- **`safes-own-tokens.tsv`:** 31 more reach $1M only with a project's own token, which mostly can't be sold at that price.

What it can miss: a Safe that got everything in small amounts, or that holds only ETH. Prices are those of the wider search. The entries were not yet asked whether they are Safes.
