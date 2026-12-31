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
- `Sp1More.t.sol`, `output-sp1-derive-celo.txt`: the same new route on SP1's PLONK gateway takes the first $2 million of
  Derive's vault (its limit then refills about $1 million an hour) and, after seven days, all of Celo's bridge and portal.
  Derive runs at block 26,699,984, the block of the batch it copies. Each needs the key of the account that sends batches
  or states.
- `Sp1Avail.t.sol`, `output-sp1-avail.txt`: the same route mints 1,000,000,000,000 AVAIL, with the relayer's key.
