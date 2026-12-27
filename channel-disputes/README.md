# What a dispute pays when one peer's signature stops recovering

`sim.py` opens a channel on a local fork of block 26,660,000 with two stand-in peers and runs one dispute twice. Peer 0 disputes with an old state both peers signed, and peer 1 answers with a newer one. No real key is used, and nothing is sent to mainnet.

- **Both signatures recover:** as today.
- **Peer 0's doesn't:** peer 0's signature on the newer state is replaced by one from another key. The contract gets an address other than peer 0's, as it does under EIP-8151 once peer 0's account has real code.

| Contract | Channel | Old state | Newer state | Paid when both recover | Paid when peer 0's doesn't |
|---|---|---|---|---|---|
| Celer ledger `0x048ca8bbb55d7734e35cb9ca315e52d3c1bf0545` | 1 ETH from peer 0 | 0.1 to peer 1 | 0.9 to peer 1 | 0.1 and 0.9 | 0.9 and 0.1; the answer reverts with "Check co-sigs failed" |
| Celer channel `0x51c905a93e546728eab9f4f916ef4b3721ef38b7` | 1 GameToken from peer 0, the only token its limits allow | 0.1 to peer 1 | 0.9 to peer 1 | 0.1 and 0.9 | 0.9 and 0.1; the answer reverts with "Check co-sigs failed" |
| The same, after its owner allows ETH deposits | 1 ETH from peer 0 | 0.1 to peer 1 | 0.9 to peer 1 | 0.1 and 0.9 | 0.9 and 0.1; the same error |
| Nitrolite custody `0x14f699f8b31a84cc38617b8c31b78a271099becd` | 1 ETH from each | 1 and 1 | 0.1 and 1.9 | 0.1 and 1.9 | 1 and 1; the answer reverts with InvalidState (`0xbaf3f0f7`) |
