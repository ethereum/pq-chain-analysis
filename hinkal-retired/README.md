# Six Hinkal proof verifiers whose routes are closed

Cards `contract-45926fe3`, `-5099c001`, `-5b3fb770`, `-73567fbb`, `-96a0ea20` and `-96b3597f` (`-groth16-verifiers`).

- **Who called them:** Hinkal's main pool `0x25e5e82f`, through one wrapper contract each. The last calls are in blocks
  25,280,111 to 25,284,084, and XATU's traces show none from there to 26,753,079.
- **A fourth Hinkal contract, `0x13b65fa5`,** used `73567fbb`, `5b3fb770` and `96a0ea20` too, and still registers their
  wrappers. Its helper `0x6d5dfa6e` has taken calls only from the main pool since block 22,817,241, so its transactions
  fail. It holds 0.058 ETH. Its owner `0xc2212d20` could reopen that route; the main pool's owner is `0xbdc77a0c`.
- **What replaced them:** the pool's `verifierMap` names other wrappers for every verifier id the six ever had, at the
  cards' block 26,438,999 and at 26,740,000 (`registry.tsv`). The last change was in block 25,285,711.
- **The other two pools,** `0x2ea81946` and `0x7cb60446`, never registered these wrappers.
- Each of the three pools has its own card for its live verifiers (`hinkal-25e5e82f`, `hinkal-2ea81946`, `hinkal-7cb60446`).
