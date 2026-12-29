# Reading of #6263

Each script runs the call that replaces a card's signer, from its real holder and from a stranger, at block 26,438,999. They use the helper `eng.py` of `ok-contract-holders/`.

`r6263.py`: PaidHub, the StakeWise keeper, the Gen.Art minter, the dYdX mirror oracle. `r6263b.py`: Nayms' role holders from its RoleUpdated logs, the issue token's controller, Chainlink's registry, M^0's registrar. `r6263c.py`: Nayms' setEntity with a real entity, and adding a Registrar.
