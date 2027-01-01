# The Cosmos Hub side of the three Bad Kids bridges

Three contracts on mainnet mint a wrapped NFT for each token that a proof shows in an escrow on the Cosmos Hub. Read on 2027-01-01 at Hub heights 34,604,753 to 34,604,800, from public nodes.

**Each escrow still takes tokens, the empty one too.** So a forged proof can take the only claim on a token that someone sends there.

| Contract on mainnet | Escrow on the Hub | Holds | Still takes a token |
|---|---|--:|---|
| `0x496f8d31` (BadBridge, older) | `cosmos1x5t4r4ga8a6f6lr4zsgt5l6jw5mmq7nud3tg9hryvp532rdnn55qcer7zh` | 0 | yes |
| `0x8603651e` (BadBridge, newer) | `cosmos1zpetxl65aefgx57zkr9zltc29krs2nndd3pc0nmu482aatz96qds2w3gtt` | 33 | yes |
| `0x55aebb49` (test collection) | `cosmos1g73tt6vae4x5x5yk7uwlwfckzqml7a6kj0pkp7hns5c743z8weusrjf4s0` | 5 | yes |

## How it was tried

A node of the Hub ran a `send_nft` from a real owner of a token to the escrow in its simulation call, which changes nothing and needs no valid signature. The escrow accepted it and recorded the Ethereum recipient each time (`bad-kids.out`, `test-kids.out`; scripts beside them).

## What a forged proof takes

- **The bridge goes one way.** The [source](https://github.com/reecepbcups/bad-bridge-eth/blob/8bd3ef33368a0a88fe275777459298f062c923b2/eth/src/BadBridge.sol) has no burn and no way back to the Hub, so a wrapped NFT never redeems the escrowed one.
- **Each token id can be claimed once.** `submitBatch` keeps the first recipient a proof names for an id. A forger who names himself first holds the only wrapped NFT for that token, and its depositor can't claim.
- **The escrow has no switch to stop deposits** ([source](https://github.com/reecepbcups/bad-bridge-eth/blob/8bd3ef33368a0a88fe275777459298f062c923b2/escrow/src/lib.rs)). Its admin on the Hub, `cosmos1reece3m8g4m3d0qrpj93rnnseudnpzhrey64rr`, can give an escrowed token back to its sender, and can replace the escrow's code. The two BadBridge contracts on mainnet have no admin. `0x55aebb49` has an owner, and its code shows no function that changes the verifier.

The source was read for the two BadBridge escrows, which run the same code (822). The test escrow runs an earlier code (821), whose source was not matched.
