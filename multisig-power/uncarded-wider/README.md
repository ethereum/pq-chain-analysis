# Multisigs without a card that the first scan could not see

The first list (`../uncarded-safes-1m.tsv`) read ETH and about forty tokens. This one starts from 889 tokens: every token pegged to a currency, ether, bitcoin or gold, every fund, receipt, vault share and deposit token worth $3M or more on Ethereum, and every other token worth $30M or more. State is block 26,740,000.

- `safes.tsv`: Safes with $1M or more that can be sold, on no card and not in the first list.
- `safes-own-supply.tsv`: Safes whose value is a token of which the listed wallets together hold over 1%. Such a holding can't be sold at the listed price, so it is counted apart.
- `others.tsv`, `others-own-supply.tsv`: the same for multisigs and timelocks that are not Safes.

A `+` after a token says that the wallet holds over half of its supply; whether that is worth its price is decided when the card is written. A `*` marks a holding counted apart.

How: `pairs.py` decodes the (wallet, token) pairs that Xatu's transfers give for contracts that once received a large transfer (`pref.txt` holds the tokens and the thresholds, $20,000 to $200,000). `bal.py` reads the balances, `kind.py` asks each contract whether it is a Safe, `lists.py` sorts.

What it can miss: a wallet that got everything in small transfers, minimal proxies other than Safes, NFT and position holdings, and a multisig that never received one of these tokens.
