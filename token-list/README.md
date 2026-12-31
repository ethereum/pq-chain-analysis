# Tokens to read a wallet's balances against

`tokens.tsv` holds the tokens on CoinGecko's Ethereum list and those DefiLlama priced in our multisig scans (`in_7002_list` = 1,
5,888: the 5,875 behind #7002 and 13 priced since), plus the priced tokens that later scans found. The price is DefiLlama's at block 26,738,500, and is
empty where it was never asked for. That isn't the same as no price.

`balances.py` reads every balance of a wallet at one block and needs no transfer list. It misses a token that is on
neither list, so add the tokens the wallet was seen to receive. Balances of vault shares, debts and spam need a look
before they count: a price from DefiLlama with a low confidence isn't worth a claim.
