# What the forged keys of token controllers take

Each run forks mainnet at block 26,740,000, puts test keys in the places of as many owners as the wallet needs, and counts what the attacker ends up with. Before that it checks that a stranger, keys that are not owners, and one key fewer are refused.

| Token | Wallet | Keys | What they do | Output |
|---|---|---|---|---|
| USD1 | `0x6a8dc6db` | 3 of 5 | replace the code: take any holder's tokens, write new ones | `USD1.txt` |
| USD1 | `0x0d190b74` | 3 of 6 | mint through USD1's governor contract; one plain key, `0x87e00175`, may mint too | `USD1_mint.txt` |
| U | `0x59f94ade` | 2 of 4 | the same, and mint as its owner | `U.txt` |
| USDY | `0x1a694a09` | 4 of 7 | the same, and mint by role; with the key of a registered customer, Ondo redeems | `USDY.txt` |
| XLA | `0x478ab16b` | 3 of 5 | replace the code; a named minter can't mint, because the supply is at its cap | `XLA.txt`, `XLA_role.txt` |
| STRK | `0xb18bb767` | 3 of 6 | name a minter | `STRK.txt` |
| KITE | `0x725e318e` | 4 of 6 | name the wallet the only verifier of bridge messages, approve a false one | `KITE.txt` |
| USAT | `0x62b3a0f6` | 3 of 5 | mint, and replace the code | `USAT.txt` |

- **The attacker's code** keeps the old code working and adds two functions that write balances (`Evil` in `Base.sol`).
- **Sales:** every pool on Uniswap v2, v3 and v4, Sushi and Pancake v3 of the token against fourteen large tokens (`pools.py`), and Curve's pools for USD1 and USAT. A sale stops once the price has moved a hundredfold, or ninefold in a pool with the finest steps, so the amounts are lower bounds. Payments under 1 unit are not listed one by one; the totals include them.
- **Not run:** lending markets that take these tokens, and what new tokens could do on other chains.

Run: `RPC=<archive node> forge test -vv --match-contract Seven`, with the two Solidity files under `test/`.
