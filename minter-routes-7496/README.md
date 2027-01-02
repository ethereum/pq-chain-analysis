# Nineteen LayerZero minters: both ways in, and where forged tokens can go (#7496)

Read on 2 January 2027 by parithosh:01a25a43-beea. Ethereum is read at block 26,740,000, the other chains on that day at the blocks in `home.txt`.

## Keys a forger needs

`routes.txt` has every open route of each token: the verifiers it asks for and the fewest keys of theirs that suffice. It is made by `routes.py`. Six tokens have an easier route than the one their card first ran: uDEAD from MegaETH (2), and E280, OWL and SMOKE from Robinhood Chain, SWORLD from Solana and USDa from Taiko (3 each).

`Min7496.t.sol` runs two things on a fork of Ethereum, and `run.txt` is its output. All 25 tests pass.

- **`test_weak_*`:** the easier route, for those six. With one verifier short the message is refused; with test keys in every verifier's place it mints. The line "signer keys forged" counts only the keys added for the second delivery, because the first, refused one has already placed the others.
- **`test_switch_*`:** whoever may set the verifiers, for all nineteen. A stranger may not. That account names another verifier, which then passes a message that mints. Calls from a Safe or a timelock are sent as that account: its owners' signatures are not forged here.

Run: `RPC=<archive node> forge test -vv --match-contract Min7496`, with `via_ir`, the optimizer and `evm_version = "cancun"`.

OWL's setter is a timelock that waits two days. Its role log names one proposer, the Safe `0xfd87752af1dac08db68919a898a1dd913b33ae26` (2 of 2).

## Eight tokens are locked on a home chain

A genuine message from Ethereum releases them there, and the forger owns the tokens it sends, so it needs no further key. `home.py` asks each home contract to pay all it locks: it pays, and refuses one unit more, another sender and another caller. `sendout*.py` checks that the whole supply here can be sent there.

| Token | Home | Locked there | Can it be sent home from Ethereum? |
|---|---|--:|---|
| AEG | Polygon | 287,804,125 | yes |
| OWL | BNB Chain | 115,017,315 | 10 million a day (`rateLimits`) |
| BLASTUP | Blast | 39,434,553 | no: LayerZero's executor answers Executor_EidNotSupported |
| AZND | Monad | 15,911,609 | yes |
| Treat | BNB Chain | 8,954,946 | yes |
| JOCX | Japan Open Chain, in its native JOC | 4,086,089 | yes |
| VALKI | Fraxtal | 569,044 | yes |
| XZI | BNB Chain | 516,776 | yes |

The contracts of the other eleven tokens on other chains burn and mint, and lock none (`other-chains.txt`; on Solana the accounts of SWORLD and SMOKE have type 0, which mints). Four of USDa's could not be read (Zircuit, Movement, Botanix and chain 30331), nor raz's on Sanko.

## No limit on the amount

Each token mints a million times its supply, or the most a message can state (`big.txt`).

## Not covered

What forged tokens would sell for, and whether AZND or USDa can be redeemed for other assets on another chain.
