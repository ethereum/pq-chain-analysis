# Who trusts a card that shows little

Block 26,732,540. Fork tests: `RPC=<archive node> forge test`, Cancun rules or later.

- `OneSigStargate.t.sol`: five test keys, added as signers of OneSig 0xbe634b03, sign one batch that points six
  Stargate pools at the attacker, who then draws each pool's whole balance. Four signatures revert; without the batch
  a pool refuses the attacker.
- `AllowanceModule.t.sol`: a test key given the same allowance as a live delegate of Safe 0x2bf916f8 signs a transfer;
  any sender submits it and 1,000 ETH leave the Safe. Another key's signature reverts.
- `allow.py`, `capped.py`: open allowances of every Safe that set one, each Safe and token capped by its balance.
- `graph.py`, `graph2.py`: which carded addresses contracts with money keep in storage or code, directly and through
  one contract in between.
- `CardCollateral.t.sol`: a test key set as executor of coordinator 0x2a607055 and another as the only admin of collateral
  contract 0xef92b8af sign one withdrawal; an account with no role sends it and takes all 5,518,603 USDC. Either
  signature alone is refused.
- `collateral.py`: every collateral contract of factory 0x31ebf703, its admin threshold and its USDC and USDT.
- `CardCollateralFix.t.sol`: the credit line's admin allows updateCoordinator or updateImplementation, then the operator
  Safe names a new coordinator or new shared code; without the first step the call is refused.
- `QuoteValidator.t.sol`: with a test key in place of the one fixed in validator 0x0c1f8536, one signed order each takes
  all USDT, USDC, WETH and WBTC of wallet 0x724c1cb2 through the 1inch router; another key is refused.
