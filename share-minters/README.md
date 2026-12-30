# Contracts that mint vault shares on a message from another chain

Run on 2026-12-30 on a fork of block 26,738,500, for #209, by parithosh:01a257b2-46d3. `Tellers.t.sol` is the test, `tellers-run.txt` its output. Run it with `RPC=<archive node> FOUNDRY_EVM_VERSION=cancun forge test -vv`.

Each run puts test keys in the place of the signers of the four verifiers (DVNs) a route requires, has them attest one message, delivers it, and redeems the minted shares through the vault's withdrawal queue. The test keys stand for keys a quantum attacker would recover. Six keys are enough on the routes run.

| Teller | Route | Minted | Worth, in the asset asked for | Vault held of it | Paid out | Who settles |
|---|---|--:|--:|--:|--:|---|
| Ether.Fi Liquid ETH `0x9aa79c84` | Optimism (30111) | 25,000 shares | 25,100.68 weETH | 3,897.15 weETH | 3,896.76 weETH | an operator account, after 1 hour |
| Ether.Fi Liquid USD `0x4de413a2` | Optimism (30111) | 2,000,000 shares | 2,389,882 USDC | 32,296.82 USDC | 32,293.59 USDC | an operator account, after 1 hour |
| Ether.Fi Liquid BTC `0x8ea0b382` | Optimism (30111) | 20 shares | 20.65 eBTC | 7.88 eBTC | 7.88 eBTC | an operator account, after 1 hour |
| ether.fi BTC `0x6ee3aacc` | 30362 | 3,000 shares | 3,013.70 WBTC | 8.67 WBTC | 8.67 WBTC | the holder alone, after 1 day |
| Staked ETHFI `0x35dd2463` | Optimism (30111) | 1,000,000 shares | 1,208,082.88 ETHFI | 95,895,586.92 ETHFI | 1,208,082.88 ETHFI | the holder alone, after 1 hour |

In every run the forger's own balance is what "paid out" gives. Where the vault held less than the shares are worth, the run asks for what it held.

Controls, on all five: with one of the four verifiers missing the message cannot be committed; a delivery from an unknown sender is refused; one share unit above the route's limit is refused at delivery; a request is not settled before its waiting time has passed.

The limits are per route and all routes are open together. A run mints up to the limit on every route in one block: 25,050 shares of Liquid ETH (2 routes), 2,100,000 of Liquid USD (2), 21 of Liquid BTC (2), 3,081 of eBTC (6) and 3,050,000 of Staked ETHFI (4). The routes from Scroll of Liquid ETH, Liquid USD, Liquid BTC and Staked ETHFI, and that from chain id 30331 of eBTC, use one other verifier in place of one of the four.

The operator accounts `0xdb834545` and `0xd23086c4` that settle requests are plain accounts, so their keys can be recovered too. The runs send the settlement from those accounts.

Not run: a second mint after the limit has refilled, a sale of the shares on a market, and a pause by the team.
