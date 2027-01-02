# Safes with version 1.5.0's short proxy, which the wider search skipped

Read on 2 January 2027 by parithosh:01a25a43-beea, at block 26,740,000.

- **The gap:** Safe 1.5.0 can deploy a proxy of 123 bytes. `../uncarded-wider/` looked only at the longer proxies (170 and 171 bytes) and at other contracts, so it read none of these. Of the 123 Safes on our first list that it never read, 71 have the short proxy.
- **How many there are:** about 175,000 contracts with that code, from block 22,917,079 on, by Xatu's list of contracts. All but 2,097 never received a large amount of any token: at least 1e11 units of a token with few decimals, or 2e19 of another. One token that was sent to over 100,000 of them is left out.
- **`safes.tsv`:** twelve without a card or a place on the first list hold $1M or more that can be sold.
- **`safes-own-tokens.tsv`:** 31 more reach $1M only with a project's own token, which mostly can't be sold at that price.

## Safes that hold only ETH

473 of the short proxies received more than 3 ETH at once. I read the ETH and listed tokens of all 473. None of $1M or more is missing from the twelve; the largest others are `0x25ad80e2` ($0.97M) and `0x0e1cf93b` ($0.86M).

## Other unusual proxies

A Safe's proxy keeps the address of its code in storage slot 0. Every contract under 2,000 bytes that ever had one of Safe's thirteen published code addresses there was taken from Xatu's storage changes, blocks 6,000,000 to 26,760,000. Besides the usual proxies of 170 and 171 bytes and the two short ones above, this gives **7,683 contracts**: 161 bytes (2,208), 123 bytes with other code (1,516), 110 (1,469), 100 (1,444), 363 (689) and 357 of other sizes. The wider search had read only about a hundred of them. Sixteen have a card and five are on the first list.

## Which other lists have this gap

| List | Gap |
|---|---|
| `../uncarded-wider/` | yes: it read only 170 and 171 bytes |
| `../uncarded-safes-1m.tsv` (1,061 Safes) | no: it started from balances, and 71 of its Safes have the short proxy. Its token list was short, which `../uncarded-wider/` repaired for the longer proxies and this folder for the short one |
| `../uncarded-wallets.tsv` (103 wallets) | no wallet of $10M or more is missing for this reason, except `0x302b829f`, whose token had no price then |
| `../../link-safes/` (400 Safes) | no: taken from the 1,061 |
| The key groups of `../README.md` | no: found by walking from each contract to its owners and asking each for its threshold |
| `../../safe-positions/`, `../../safe-cards/whose/` | no: they read Safes already on a list, and recognise a payer as a Safe by its answers |

What it can miss: a Safe that got everything in small amounts. Prices are those of the wider search. The entries were not yet asked whether they are Safes.
