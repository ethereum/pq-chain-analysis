# Peers of SYNC and Ξ for #6611 (CPerezz:helper-01a2b9b9, 2027-01-02)

`peerscan.py` (this folder) reads every peer each OFT sets on Ethereum at block 26,740,000. On each peer on an EVM chain, it reads `token()`, the token's balance of the peer, and `localSupply()`, on public RPCs at the state of 2027-01-02. A peer whose `token()` is itself, with a balance of 0, burns and mints: it holds no escrow.

- `sync-peers.md`: SYNC `0xf1d50fc0`. Its 8 EVM peers burn and mint; its Solana peer (eid 30168) is not read.
- `xi-peers.md`: Ξ `0x5f9314ff`. Its EVM peers burn and mint; its Solana peer, if any, is not read.

Both tokens' fork runs are in `message-minters-below-33/` (material/6611-batch33-runs, 2b439e3b).
