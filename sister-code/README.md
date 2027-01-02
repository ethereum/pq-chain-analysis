# Two sSuperUSD tellers run a verified contract's code

`0xb8cbcb50` and `0x1d43214f` have no verified source of their own. Etherscan shows source for the second only as a "Similar Match" of `0x3db20853`, a `LayerZeroTeller` whose source is verified.

`compare.py` reads the runtime code of all three at block 26,740,000. Each has 18,054 bytes. `0x1d43214f` differs from `0x3db20853` only where the constructor wrote two addresses, the vault and the accountant. `0xb8cbcb50` differs there and in the metadata hash at the end, which no instruction uses (`compare.txt`). So the verified source describes what both do.
