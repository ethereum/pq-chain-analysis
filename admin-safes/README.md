# Admin Safes: what forged owner keys can take

Runs for the cards `*-admin-owner-keys` of #209, on a fork of block 26,738,500. Test keys are written into each Safe's
owner list and sign with ECDSA; with one key fewer the Safe refuses.

`RPC=<archive node> forge test -vv` in a folder with these files under `test/`.

- `Sp1Route.t.sol`, `output-sp1-gateway.txt`: SP1's PLONK gateway. Two keys add a route to a verifier that accepts
  anything; Mantle's oracle then stores a false state and its portal and bridge pay 12 hours later. The state is sent
  from Mantle's proposer account, so that key has to be forged too.
- `AdminSafes.t.sol`, `output-admin-safes.txt`: M^0's hub portal, three CCIP pools, SSV Network, Mezo's bridge, Synthetix's
  escrow and pumpBTC's minters.
- `Fbtc.t.sol`, `output-fbtc.txt`: FBTC, whose Safe has a guard that makes the order wait three days.
