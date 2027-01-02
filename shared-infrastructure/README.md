# Who can switch the verifiers of the MEDIUM minter and bridge cards (#7479)

`readings.json` holds, per card on main at `da5c90b942`, what its contract answers at the card's block: owner, LayerZero delegate, router, Hyperlane module, and the code size of each (0 is a plain key, 23 an account with EIP-7702 code).
The scripts are the ones that read it: `tl.py` (the pools owned by CCIP's timelock), `role.py` and `rev.py` (who can move the mint right, simulated at block 26,740,000), `ism.py` (owners of the routes behind each Hyperlane module), `v1.py` (LayerZero apps whose owner can set the library).
`hist.txt` (by `hist.py`) lists who deployed each pool, each change of owner and each deposit or withdrawal of liquidity; `dep.py` reads what else those deployers made. `susd-usdplus.py` simulates who can take the mint right of sUSD and USD+.
