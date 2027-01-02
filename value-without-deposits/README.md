# Owner-keys cards whose `value.usd` leaves out deposits

Counted on 2 January 2027 by parithosh:01a257b2-46d3, for cards of pattern PQ-12 with `basis: held` whose name ends in owner keys, on `main` at about 00:40 UTC. Since 1 January the value tool counts what a wallet has in Aave, Spark and the vaults it lists, net of the debt it owes the same lender (#6905). Cards filed before keep the older figure, which leaves those deposits out.

`list.tsv` has every card where the difference is over $1 million, largest first. `vals2.py` read each wallet at its own card's block with the tool's own list and prices. The 43 largest were read again with the tool itself and gave the same figures.

Staked ETH, trading positions and other lenders are in neither figure.
