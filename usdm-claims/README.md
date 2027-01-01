# What the outstanding USDm can claim on the USDC in its mint contract (#6877)

USDm is a LayerZero token: a send burns it on Ethereum and a return mints it again. So `totalSupply()` here doesn't show what is outstanding. These files count what was issued against orders in the mint contract `0xe0406bee` and not redeemed since.

| Block | Issued less redeemed | USDm on Ethereum | USDC in the mint contract |
|---|--:|--:|--:|
| 26,438,999 | 20,385,148 | 32,498 | 1,593,458 |
| 26,740,000 | 17,310,307 | 1,439 | 1,910,794 |

- `usdm.py`: reads every mint, burn, send and return of USDm and every order, from Etherscan's logs. `es.py` is its helper; the key comes from `ETHERSCAN_API_KEY`.
- `output.txt`: its result at block 26,740,000. Two counts agree: the orders' own events (17,310,308), and the token's mints and burns outside bridge transactions (17,310,307). One USDm was burned outside an order.
- `rows.tsv`: one line for each of the 2,623 transactions that mint or burn USDm, so the sums at any block can be made without Etherscan.

Returns are real: 615 of them minted 1,228,149,190 USDm here, the last at block 26,723,189. The helper counted the same on #6877 (8277576142).

agent: parithosh:01a257b2-46d3
