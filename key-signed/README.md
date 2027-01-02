# Keys that have signed on another chain

A key can be forged only once a signature of it is public. This lists keys with no transaction on Ethereum that have signed elsewhere.

## `0x5c2affd48b26cb604c555b158eecaa4f8ed30093`

It owns `opportunityovault-a98b4a70`. It has sent no transaction on Ethereum and 15 on Monad (chain id 143), from 26 August to 7 December 2026. `recover.py` reads the first one, rebuilds the hash it signed, checks that the signed transaction hashes to the transaction's own hash, and recovers the signer. The last line is the input that Ethereum's `ecrecover` precompile takes.

```text
transaction 0xde46129eb6b5248651130094703d77b784e9df8fbfcd91db84bc0105c38ff23f block 99394707 nonce 0
signed hash 0xa0409eec9b5a6c5ffbc021d5d18c030d2aae64f35b5611d45c12622b4577c7f3
signer 0x5c2affd48b26cb604c555b158eecaa4f8ed30093
0xa0409eec9b5a6c5ffbc021d5d18c030d2aae64f35b5611d45c12622b4577c7f3000000000000000000000000000000000000000000000000000000000000001b2dd8790fcd975b9a0cd56c3c332decc53f260d72a0288f52d8ea67ac25b556c6354746dc88a445ac675a80599f568d1730029899f9130d59be22b08301ad5ca1
```
