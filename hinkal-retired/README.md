# Six Hinkal proof verifiers that nothing uses any more

Cards `contract-45926fe3`, `-5099c001`, `-5b3fb770`, `-73567fbb`, `-96a0ea20` and `-96b3597f` (`-groth16-verifiers`).

- **Who called them:** only Hinkal's pool `0x25e5e82f`, through one wrapper contract each. XATU's traces show the last
  calls in blocks 25,280,111 to 25,284,084 and none from there to 26,740,000.
- **What replaced them:** the pool's `verifierMap` names other wrappers for every verifier id the six ever had, at the
  cards' block 26,438,999 and at 26,740,000 (`registry.tsv`). The last change was in block 25,285,711.
- **The other two pools,** `0x2ea81946` and `0x7cb60446`, never registered these wrappers.
- Each of the three pools has its own card for its live verifiers (`hinkal-25e5e82f`, `hinkal-2ea81946`, `hinkal-7cb60446`).
