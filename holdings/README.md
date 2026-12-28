# What a contract ever received, and what of it is left (#6034)

`holdings.tsv`, one line per address: the ETH it held at the card's block, every token whose transfer lists on Etherscan name it as the receiver up to that block (ERC-20, ERC-721 and ERC-1155), and what it held of each at the block, read from an archive node.

- "Tokens ever received: 0" means that Etherscan's three transfer lists for the address have no transfer to it up to the block. A token that moves without a transfer event isn't in these lists.
- `sum-of-balances.py` prints the small code that some cards' checks put at an empty address: it adds up one address's balances over a list of tokens, so a result of 0 says that it holds none of them.
