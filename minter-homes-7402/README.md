# Where tokens minted by a forged message can go: GOATED, nELIXIR, WS and evaETH

For the four cards of #7402, read on 2 January 2027 by parithosh:01a25a43-beea with the method of [`../minter-homes-2/`](../minter-homes-2/README.md). Amounts on Ethereum are of block 26,740,000.

## GOATED: 109.9 million are locked at home and released

- On Goat, `0x5d7909f951436d4e6974d841316057df3a622962` locks GOATED (`0xbc10000000000000000000000000000000000001`) and held 109,926,787.86 of them.
- Called as Goat's LayerZero endpoint calls it when a message from Ethereum arrives, it pays all of that to a stranger. It refuses one unit more, another sender and any other caller (`goat-home.txt`).
- On Ethereum, `send` to Goat is accepted for a stranger with a balance written in (`goat-sendout.txt`).
- Each of the two verifiers is an OpenDVN. Its log of `VerifierSet` has one entry, for the account the card names. Both are owned by the token's Safe.

## WS: redeemed for USDC on Ethereum, but the vault had none

- `requestRedeem` is open to anyone. It takes requests worth 2,000 USDC or more, as far as the vault has money in its lending market (`WinterStelth.sol` lines 162 and 167).
- The vault had none there and no USDC (`realBacking()` is 0). So every request tried was refused, for a stranger with a balance written in (`redeem-and-amounts.txt`).

## evaETH: buys the ETH that others deposited

- `requestRedeem` is open to anyone. It takes 2 evaETH or more (`EvaVault.sol` line 193), and never more than the vault counts as issued (line 196), which was 1.03 evaETH. So a request with forged evaETH alone is refused (`redeem-and-amounts.txt`).
- A forger gets past that with a deposit of his own. On a fork he deposited 2 ETH, received 1.026059 forged evaETH, and asked for 3.026059 ETH. The operator queued the request, and two weeks later it paid all of it: his 2 ETH and the 1.026059 ETH of others (`evaeth-run.sh`, `evaeth-run.txt`).
- One step needs the vault's operator: it queues the requests.
- The vault had 1.02 WETH in its lending market and 0.004 WETH of its own.

## nELIXIR: paid out in USDC on request, by one account of the team

- The vault `0x9fbc367b9bb966a2a537989817a088afcaffdc4c` held 29,986.50 USDC.
- Holders ask through an AtomicSolver (`0x77fb098a1c28a5b50bfadb69ca1bee515a7fc974`), and the plain account `0x450545f4cc7425dde582091a7fe9e63471af1045` carries the requests out. The last was at block 25,983,930, after the teller was paused (block 23,740,970), so the pause doesn't stop them. A stranger can't withdraw directly.

## Nothing is locked on another chain for WS, evaETH and nELIXIR

Every other end that answered mints and burns its own token, and holds none locked (`peers.txt`).

## Is the mint itself capped?

GOATED, WS and evaETH accept a message for the most units that it can state (`redeem-and-amounts.txt`).

## Not covered

What the tokens would sell for, and how the team decides on a request for nELIXIR.
