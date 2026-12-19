---
id: contract-ba115ee7-fixed-gas-recovery
format: 2
title: Unopened PowH3D betting game's fixed 3,000-gas proof check would settle no bet
status: candidate
severity: CRITICAL
justification: The 3,000 gas given to the signature check is a constant in code with no proxy and no upgrade function.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba115ee707a8aa5739ba3ea63e630709ae97299a'
  code: decompiled
  code_url: code/0xead4781e392994ee2de8bdf38857ab2c0f94e17a1cb8bfddccbfdfb74455e03b.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 180
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Owner: keep the game closed (do not call 0xc87ea9c0) once EIP-8151 is live; bets it took could not settle,
  and the code cannot change.'
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0xba115ee707a8aa5739ba3ea63e630709ae97299a'
  has: 60208160808360006001610bb8f19250
  says: the call to the signature-recovery precompile (address 1) gets a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ledger
  bytecode: '0xba115ee707a8aa5739ba3ea63e630709ae97299a'
  has: 7fb956469c5c9b89840d55b43537e66a98dd4811ea0a27224272c2e5622911e8
  says: the code holds Provable's fixed Ledger public key, checked in the proof
  for:
  - what
- id: no-proxy
  storage: '0xba115ee707a8aa5739ba3ea63e630709ae97299a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0xba115ee707a8aa5739ba3ea63e630709ae97299a'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: conn
  storage: '0xba115ee707a8aa5739ba3ea63e630709ae97299a'
  slot: '0x0'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the contract stores the Provable connector
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xba115ee707a8aa5739ba3ea63e630709ae97299a'
  is: '100000000000000000'
  says: ETH held at the block
  for:
  - whose
- id: owner
  storage: '0xba115ee707a8aa5739ba3ea63e630709ae97299a'
  slot: '0x15'
  is: '0x000000000000000000000000223c62ec77fcaef904aed678cfe327174b88b5f6'
  says: slot 21 holds the owner 0x223c...b5f6
  for:
  - action
  - evidence-2
  - what
  - whose
- id: ocode
  code: '0x223c62ec77fcaef904aed678cfe327174b88b5f6'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - evidence-2
  - what
- id: ononce
  nonce: '0x223c62ec77fcaef904aed678cfe327174b88b5f6'
  is: 48
  says: the owner has sent transactions
  for:
  - action
  - evidence-2
  - what
- id: open-sel
  bytecode: '0xba115ee707a8aa5739ba3ea63e630709ae97299a'
  has: 63c87ea9c0
  says: the owner's opening function 0xc87ea9c0 is in the dispatcher
  for:
  - action
  - evidence-2
- id: open-owner
  call: '0xba115ee707a8aa5739ba3ea63e630709ae97299a'
  data: '0xc87ea9c0'
  from: '0x223c62ec77fcaef904aed678cfe327174b88b5f6'
  is: 0x
  says: a simulated opening by the owner succeeds
  for:
  - action
  - evidence-2
  - what
- id: open-plain
  call: '0xba115ee707a8aa5739ba3ea63e630709ae97299a'
  data: '0xc87ea9c0'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - action
  - evidence-2
- id: games
  call: '0xba115ee707a8aa5739ba3ea63e630709ae97299a'
  fn: totalGamesPlayed()(uint256)
  is: '0'
  says: no game was ever played
  for:
  - what
  - whose
- id: betted
  call: '0xba115ee707a8aa5739ba3ea63e630709ae97299a'
  fn: totalAmountBet()(uint256)
  is: '0'
  says: no ETH was ever bet
  for:
  - what
  - whose
- id: p3d
  call: '0xba115ee707a8aa5739ba3ea63e630709ae97299a'
  fn: P3D_address()(address)
  is: '0xb3775fb83f7d12a36e0475abdd1fca35c091efbe'
  says: the game is linked to 0xb377...efbe
  for:
  - notes
- id: p3dname
  call: '0xb3775fb83f7d12a36e0475abdd1fca35c091efbe'
  fn: name()(string)
  is: PowH3D
  says: that contract's name is PowH3D
  for:
  - notes
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender is not a registered callback address at the block
  for:
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - what
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code, which can still register a callback sender
  for:
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - what
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first known sender's transaction count at the block
  for:
  - what
- id: snonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the same count at block 12,000,000
  for:
  - what
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second known sender's transaction count at the block
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count at block 13,000,000 (2021-08-10)
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: 'unchanged since block 14,000,000 (2022-01-13): silent since early 2022'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-ba115ee7, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified PowH3D-linked betting game, never opened: its proof recovers with a fixed 3,000 gas,
    no update path; a failed proof goes to a failure handler that sends no ETH, so no bet would settle once the
    live owner opens it; Provable dormant. Re-rated MEDIUM to CRITICAL by the PQ-14 rule (candidate). Refuter agreed.'
related: []
---

## What happens

Bets settle on a Provable random number whose proof check gives ecrecover a fixed 3,000 gas; under EIP-8151 none settles. No bet was ever placed; its owner can still open the game. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- The [runtime code](https://etherscan.io/address/0xba115ee707a8aa5739ba3ea63e630709ae97299a#code) calls precompile 1 with PUSH2 0x0bb8 (3,000 gas).
- [0xc87ea9c0](https://etherscan.io/address/0xba115ee707a8aa5739ba3ea63e630709ae97299a#code) opens the game for the owner, an account with no code; a simulated call by it succeeds and by anyone else reverts.

## Reviewer notes

### Mechanism

Unverified code. The bet function 0xe71c9697 (payable, minimum 0.1 ETH, caller must be tx.origin) requires the game to be open; 0xc87ea9c0, owner only (slot 21), opens it, keeps a fifth of the 0.1 ETH bankroll and buys PowH3D with part of the rest. Bets are settled in the Provable callbacks (0x27dc297e, 0x38bbfa50), which require the connector's cbAddress as sender and verify the Ledger proof through Oraclize's verifySig, whose safer_ecrecover makes the code's one call to precompile 1 with a constant 3,000 gas (6001610bb8f1). Under EIP-8151 a recovery costs up to 6,100 gas, the call fails and no proof verifies. The decompiled 0x15872d9c lets a bet with no result be refunded after 256 blocks without a proof (a lead, not checked). At the block the game was never opened: no game played, nothing bet, and the contract holds the 0.1 ETH bankroll. No proxy, no upgrade function, no setter for the oracle, proof type or gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a second recovery call: the 3,000-gas call occurs once in the runtime code.
- Ruled out: a path closed for good: the owner, an account with no code, can still open the game (simulated).
- Ruled out: an update path: no proxy slot, no upgradeTo; the owner's other function (0x9967852a) only configures the game before setup.
- Ruled out: the fixed-signer row on this address: the Ledger key is checked only after this same fixed-gas call; it is covered by this card.
- Ruled out: The settle path is dormant, not closed for good: the connector's admin can register a callback sender again.

### Questions

- What a failed proof does in the callbacks (revert, or record a failed result) is not settled from the bytecode; either way no bet settles.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
