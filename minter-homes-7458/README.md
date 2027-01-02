# The seven minters of #7458: every route, and where forged tokens can go

Read on 2 January 2027 by parithosh:01a257b2-46d3. Ethereum at block 26,740,000; the other chains at the block `homes.txt` gives, or their latest on that day.

## Routes

| Card | Open routes | Fewest keys | Keys that can change the check |
|---|---|--:|---|
| hyperc20compliance-bbde7efb (CENT) | BNB Chain, Incentiv: one module for both | 2 of 3 validators | 3 of 8 (Safe) |
| contract-164be303 (WCT) | Solana, OP Mainnet, Base | 13 of 19 guardians | 5 of 7 (Safe) |
| nttmanager-e334fe70 (CTC) | Creditcoin | 13 of 19 guardians | 3 of 5 (Safe) |
| indirectoftv2withfee-d8ba3a43 (RJV) | BNB Chain | 6 | 2 of 3 (Safe) |
| dueltoken-943af2ec (DUEL) | BNB Chain, Base, and a sender set for Ethereum itself | 6 on each | 1 (plain key) |
| oftv2-f8173a39 (EDU) | BNB Chain, Arbitrum, Base | 6 on each | 2 of 3 (Safe) |
| wormholebridgeadapter-6c49e1ec (POKT) | BNB Chain, Polygon, Avalanche, Arbitrum, OP Mainnet, Base | 13 of 19 guardians | 2 of 2 (Safe) |

`r1.py` reads LayerZero v1 chain ids 101 to 419 and Wormhole chain ids 1 to 89. No card has a route that needs fewer keys than it says.

## Where forged tokens can go

Three have originals locked at home. Each home contract pays all it holds to a stranger when it is called as its messenger would call it, with a message from our contract. One unit more, another sender and another caller are refused. Sending home from Ethereum passes too (`r4.py`, `r6.py`, `homes.txt`).

| Token | Home contract | Locked | At market price (DefiLlama) |
|---|---|--:|--:|
| CTC | Creditcoin `0x6bd1fbf1e8147c444b4cb121914b02124f4dad4f` | 1,001,325 WCTC | $73,000 |
| EDU | BNB Chain `0x67fb304001ad03c282266b965b51e97aa54a2fab` | 7,888,827 EDU | $239,000 |
| CENT | Incentiv `0x23958cba555ac52c9495df9b121ff73003e39dbb`, native coin | 105,058,041 CENT | $82,000 |

The prices are not checked against a feed, and nobody could sell these amounts at them.

The other four burn and mint at every end, and lock nothing: RJV on BNB Chain; DUEL on BNB Chain and Base; POKT on its six chains; WCT on OP Mainnet, Base and Solana (on Solana the bridge holds the mint authority and its own token account is empty, `wct-solana.py`).

## Other readings

- CENT's second module, `0xf9fc8804`, has no verified source. Its functions are `blacklist(bytes32[])`, `blacklistedIds(bytes32)` and `values()`: it refuses message ids that its owner, the same Safe, has listed. It checks no signature.
- WCT's manager runs `0xaf6775d3`, which has no verified source of its own. Its 24,066 bytes differ from the verified `NttManager` at `0x2bbacb40` only in the token, its own address and the account that deployed it, which the constructor wrote in (`compare.py`, `compare.txt`).
- Both NTT managers have `upgrade(address)` for their owner. They can be upgraded, though their admin slot is empty.
