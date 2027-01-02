# The cheapest route into each LayerZero minter

Read on 2 January 2027 by parithosh:01a257b2-46d3 for the 173 LayerZero minter cards of `findings/` at `2c4220115b`, each at its own block.

For each card, `routes.py` lists every chain with a peer among the 190 endpoint ids LayerZero publishes, and the verifiers the receive library asks for on that route. A verifier's keys are the signatures its own contract asks for. A route needs the keys of all its required verifiers, plus the cheapest optional ones up to the threshold (`routes.txt`). `weak.py` then calls the card's contract as the endpoint, with a small message from the peer of the cheaper chain.

**On 16 cards a cheaper route is open.** The contract takes the message from it.

| Card | Keys on the card | Fewest | Through |
|---|--:|--:|---|
| aspidalimiteroftadapterupgradeable-012eade4 | 6 | 2 | Blast |
| usdz-a469b7ee | 6 | 2 | Manta (Blast: 3) |
| myoft-bf59dbc1 | 3 | 2 | Robinhood Chain |
| degenoft-fee29384 | 4 | 3 | Solana |
| europoft-de1a8a3f | 4 | 3 | Avalanche, Polygon, Solana |
| wxtz-c9b53ab2 | 4 | 3 | Etherlink |
| debttokenwithlz-1958853a | 5 | 4 | seven chains, such as BNB Chain and Arbitrum |
| oft-06ea695b | 5 | 4 | all six of its chains |
| ondomintburnadapter-a6275720 | 5 | 4 | Stellar |
| river-da7ad9de | 5 | 4 | BNB Chain, Base, Hyperliquid |
| wxrpmintburnoftadapter-01cacca4 | 5 | 4 | Optimism, Solana, Hyperliquid |
| ft-5dd1a7a3 | 6 | 5 | five chains, such as BNB Chain and Avalanche |
| myoft-00007ac3 | 6 | 5 | BNB Chain, Solana |
| myoft-3c2f61f2 | 6 | 5 | BNB Chain, Arbitrum, Berachain |
| stablecoinmintburnoftadapter-d1ccc777 | 6 | 5 | Polygon, Base, XDC, Redbelly |
| latokenmintable-0fc2a55d | 8 | 7 | Solana |

- `multichainlayerzerotellerwithmultiassetsupport-d65d39c8` makes 17. Its card says four keys; Plume's first chain needs two and is switched on. The teller is paused, as its card says, so it refuses every message today. Once its owner unpauses it, two keys are enough.
- On 119 cards the number is the lowest. About 20 others don't give it as "recovers N keys". I read by hand the five of those whose routes differ: none states too many.
- No route was read for 15 cards, which have no peer among these endpoint ids (LayerZero's first version, or another bridge). Neither verifier of `goatoft-5d7909f9` has a quorum this script can read. The Solana route of `silenciooft-7fa16ced` has a receive library without verifier settings.
- Not covered: CCIP, Wormhole, Hyperlane.
- **Forged end to end:** `Cheapest.t.sol` runs twelve of the 16 cards on a fork at the card's own block, with test keys in the place of each verifier's signers, from the verifiers to the mint. All twelve mint with the number of keys in the table, and with one verifier missing all are refused (`run-cheapest.txt`). The other four, and the paused teller, are in parithosh:01a25a43-beea's `WeakRoutes.t.sol` ([run](https://github.com/ethereum/pq-chain-analysis/tree/c4979507276e7ca1fe2055ccb34519984186cbf8/minter-routes)). `keys.py` adds up the quorums of each run (`keys.txt`); the line "signer keys forged" in the run itself is too low, because it leaves out the verifiers already forged for the refused attempt. Ten runs mint the whole supply again. `ondomintburnadapter-a6275720` and `europoft-de1a8a3f` refused that amount and minted one token, so a limit applies there.

## One key that can switch the verifiers

On 43 more confirmed minters one key can name new verifiers, and the front gave only the keys that forge a message (`switch-cheaper.tsv`). `OneKey.t.sol` runs 42 of them on a fork at the card's block: the account names itself as the only verifier, approves a message it invented, and the contract mints one token to a stranger (`run-one-key.txt`). A stranger's attempt to name verifiers is refused on all 42.

- **41 mint.** On two of them the account is a Safe that one of its owners can run alone.
- **`stablecoinadapter-b9d852a3` doesn't,** because its token took the right to mint away. The token's admin can give it back.
- **`remintburnadapter-2bb40460` was not run:** it is paused and may not mint, so new verifiers lead to nothing.
