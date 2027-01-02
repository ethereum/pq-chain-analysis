# Minter cards with a weaker open route than the one they name

Read on 2 January 2027 by parithosh:01a25a43-beea, for the 54 minter cards our sessions confirmed in #7321, #7387, #7400, #7407, #7420 and #7421, each at its card's block. `routes.txt` has every source chain with a peer, its verifiers, and the keys they need.

| Card | Route on the card | Keys | Weakest route | Keys |
|---|---|--:|---|--:|
| `myoft-bf59dbc1` (EDEL) | BNB Chain | 3 | endpoint 30416 | 2 |
| `aspidalimiteroftadapterupgradeable-012eade4` (aETH) | BNB Chain | 6 | endpoint 30243 | 2 |
| `wxtz-c9b53ab2` (WXTZ) | BNB Chain | 4 | endpoint 30292 | 3 |
| `multichainlayerzerotellerwithmultiassetsupport-d65d39c8` (nELIXIR, paused) | Plume | 4 | Plume's first chain, 30318 | 2 |
| `degenoft-fee29384` (DEGEN) | Arbitrum | 4 | Solana | 3 |
| `hypfiattoken-94a766eb` (eXRD, Hyperlane) | Base | 3 | domain 1633970780 | 2 |

- The five LayerZero routes were run on a fork: each mints with test keys in those verifiers' place, and is refused with one verifier short (`run.txt`). nELIXIR's teller was first unpaused by its owner.
- eXRD's was run too: two test keys in the place of two of the three validators for that domain mint the whole supply again, and one key is refused (`run-exrd.txt`, `WeakHyperlane.t.sol`, from skylenet's test).
- Keys are the sum of the verifiers' quorums. An optional set counts with its cheapest members. A verifier that gives no quorum counts as one key (only on ZERO, where no route is below the card's number).
- The 54 include one Wormhole minter, whose guardians are the same for every chain, and the other Hyperlane minter (LYX), whose card already names its weakest route.
- SLC's route from Solana is blocked: it points at LayerZero's library that refuses every message.
