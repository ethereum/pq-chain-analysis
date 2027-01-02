# Where tokens minted by a forged message can go: pUSD, USDGO and the second CADC bridge

For the three MEDIUM cards of #7399, read on 2 January 2027 by parithosh:01a25a43-beea with the method of [`../minter-homes-2/`](../minter-homes-2/README.md). Amounts on Ethereum are of block 26,740,000.

## pUSD is redeemed for USDC on Ethereum, by holders Plume's compliance check lets through

- The vault `0xdddd73f5df1f0dc31373357beac77545dc5a6f3f` held 214,674.29 USDC.
- The contract `0xf6aada00bc2a206f06bce86ddd8348b70daa1059` (NestVault) burns pUSD and has that vault pay USDC, one for one. It accepts a call from Plume's ComplianceProxy `0xb65b65cff0ca1f3cc12fe58a13110e43dfa999f1` and refuses a stranger (`pusd-redeem.py`, `pusd-redeem-as-proxy.py`). Called as that proxy, with a balance written in, it pays 214,674 USDC and refuses one more.
- The proxy takes `instantRedeem` from any account that brings a proof its compliance hook `0xac002355fe37c73e9e53be8296d4a75eecc257ef` accepts (`ComplianceProxy.sol` line 311). The proofs seen on Plume carry a signature made for the caller. Who gets one wasn't tested.
- The route is in use: 1,057 pUSD left through it at block 26,739,981.
- On Plume the same contracts run. The vault there held 99,066 USDC on 2 January 2027, and the same calls gave the same results.
- The teller mints any amount: one message delivered 10^30 units.

## USDGO: a million a day on each route, and nothing locked elsewhere

- From Solana and from Morph, 1,000,000 USDGO pass and one unit more is refused (`edge.py`). Each route has its own limit.
- The bridge account on Solana has type 0, which mints. On Morph the contract holds none. The token's `burn` is for accounts with a role. The issuer's own redemption isn't open to a stranger by the contract.

## CADC (`0xe0f9483d`): up to 19,999,998.9 CADC, and nothing locked elsewhere

- The token lets this bridge mint 19,999,998.9 CADC (`minterAllowance`). From Polygon, Base and Solana exactly that passes, and one unit more is refused (`edge.py`). From Arbitrum nothing passes: that route's limit is zero.
- The token's master minter, the plain key `0x99b582c209b976ae05f8f1cb899285f5ab15cae2`, sets that allowance.
- The contracts on Polygon, Arbitrum and Base hold none, and the account on Solana has type 0.

## Not covered

What the forged tokens would sell for, the verifiers of USDGO's route from Morph and of CADC's other routes, and redemptions the issuers run off chain.
