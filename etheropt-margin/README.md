# Etheropt `0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26`: what frees a user's margin (#6132)

Two test users deposit 10 ETH each and trade one option of chain 0, in one `eth_call` at block 26,438,999. Nothing is sent. The buyer's funds and available funds, in ETH:

| What happens after the trade | Funds | Available |
|---|---|---|
| Before the trade | 10 | 10 |
| After the trade | 10 | 6 |
| `expire` signed by another key | 10 | 6 |
| A withdrawal of all 10 | 10 | 6 |
| `expire` signed by the stored key (a test key was put in its slot) | 6 (the trade's loss is paid) | 6 |
| The opposite trade, which the other user signs | 10 | 10 |

So only the stored key's signature settles a position. The other way out is a trade that another user agrees to.

Run: `ETH_RPC_URL=<archive node> uv run --with eth_abi --with pycryptodome --with eth_keys python etheropt-margin/margin.py`
