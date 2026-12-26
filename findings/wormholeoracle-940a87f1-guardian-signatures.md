---
id: wormholeoracle-940a87f1-guardian-signatures
format: 2
title: "LI.FI intent escrow pays solvers on forgeable Wormhole signatures"
status: confirmed
severity: MEDIUM
justification: "Forged guardian signatures release open deposits; without a proof, an order refunds only once it expires."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x940a87f18ceb24e58c447851cbb3a57c6fa8d52c"
  name: "WormholeOracle"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x940a87f18ceb24e58c447851cbb3a57c6fa8d52c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x712e90032d8f44be276a903e1769d64dd1c7f45a"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have new orders name an oracle with post-quantum signatures, and let open orders expire and refund."
evidence_level: source
checks:
- id: "core"
  call: "0x940a87f18ceb24e58c447851cbb3a57c6fa8d52c"
  fn: "WORMHOLE()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the oracle reads the guardians from Wormhole's core bridge"
  for: [what, evidence-1]
- id: "own-match"
  source: "0x940a87f18ceb24e58c447851cbb3a57c6fa8d52c"
  file: "src/integrations/oracles/wormhole/external/callworm/WormholeVerifier.sol"
  line: 124
  has: "address signatory = ecrecover(hash, v, r, s);"
  says: "the oracle recovers each guardian signature itself"
  for: [what, evidence-1, justification]
- id: "store"
  source: "0x940a87f18ceb24e58c447851cbb3a57c6fa8d52c"
  file: "src/integrations/oracles/wormhole/WormholeOracle.sol"
  line: 97
  has: "_attestations[remoteChainId][remoteSenderIdentifier][application][payloadHash] = true;"
  says: "a verified message marks the fill as proven"
  for: [what, evidence-1]
- id: "ask"
  source: "0x00fc00edbe7c003b006f870068c548940000223e"
  file: "src/input/escrow/InputSettlerEscrowLIFI.sol"
  line: 77
  has: "IInputOracle(inputOracle).efficientRequireProven(proofSeries);"
  says: "the escrow asks the order's oracle for the proof"
  for: [what, evidence-1]
- id: "pay"
  source: "0x00fc00edbe7c003b006f870068c548940000223e"
  file: "src/input/escrow/InputSettlerEscrow.sol"
  line: 622
  has: "SafeERC20.safeTransfer(IERC20(token), destination, amount);"
  says: "the escrow then pays the deposit out"
  for: [what, evidence-1, justification]
- id: "core-impl"
  storage: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000003c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  says: "the core bridge runs implementation 0x3c3d457f"
  for: [evidence-2, notes]
- id: "ecdsa"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Messages.sol"
  line: 93
  has: "if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){"
  says: "the core bridge recovers each guardian signature with ecrecover"
  for: [what, evidence-2, justification]
- id: "quorum"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "quorum(uint256)(uint256)"
  args: ["19"]
  is: 13
  says: "a message needs 13 of 19 guardian signatures"
  for: [what, evidence-2]
- id: "set-now"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  is: 8
  says: "guardian set 8 is current at the block"
  for: [notes]
- id: "set-before"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  at: 26600000
  is: 7
  says: "set 7 was current 100,000 blocks earlier, so the guardians still sign and replace their set"
  for: [notes]
- id: "rotate"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 79
  has: "function submitNewGuardianSet(bytes memory _vm) public {"
  says: "a new guardian set is installed by a governance message"
  for: [notes]
- id: "current-only"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 198
  has: "if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {"
  says: "only the current guardian set signs that message"
  for: [notes]
- id: "refund-expiry"
  source: "0x00fc00edbe7c003b006f870068c548940000223e"
  file: "src/input/escrow/InputSettlerEscrow.sol"
  line: 443
  has: "_validateTimestampHasPassed(order.expires);"
  says: "refund needs only that the order has expired"
  for: [evidence-3, justification, notes, action]
- id: "refund-user"
  source: "0x00fc00edbe7c003b006f870068c548940000223e"
  file: "src/input/escrow/InputSettlerEscrow.sol"
  line: 446
  has: "_resolveLock(orderId, order.inputs, order.user, OrderStatus.Refunded);"
  says: "the refund pays the inputs back to the order user"
  for: [evidence-3, justification, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ab11-ece8-73f9-b015-e8cbd3a15c0e, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the release or pricing path is source or decompile checked, the consumer has no switch away from the core verifier, and the rating case under the ruling on live signers is stated with the card's checks"
  claims: "6642944f20cc28146d2046aa99c76d7c765f988d7495c113414a57977ccb701a"
- who: "skylenet:T-01a2adcf-94dd-72d5-8900-c1788eb7eab9, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified escrow refunds an expired order to its user with no oracle, and each new order names its own input oracle, so users can leave and new orders can avoid this oracle."
  claims: "3cd7cb5e700333e17b2185052d439ebdae2509c217c565955bb0fec8fd5a5396"
related:
- wormhole-98f3c9e6-guardian-signatures
- wormholeoracle-940a87f1-rotate-signer-before-migrating
---

## What happens

This oracle tells LI.FI's intent escrow that an order was filled on another chain. It counts Wormhole's guardians itself: 13 of 19 ECDSA signatures. A quantum attacker who derives 13 guardian keys can prove false fills and collect every open deposit whose order names this oracle.

## Evidence

- [receiveMessage](https://etherscan.io/address/0x940a87f18ceb24e58c447851cbb3a57c6fa8d52c#code) stores a fill as proven once the guardians' signatures pass; the [escrow](https://etherscan.io/address/0x00fc00edbe7c003b006f870068c548940000223e#code) pays the solver on that proof.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- Anyone can [refund](https://etherscan.io/address/0x00fc00edbe7c003b006f870068c548940000223e#code) an open order to its user once it has expired, with no oracle; a new order can name another oracle.

## Reviewer notes

### Mechanism

receiveMessage calls parseAndVerifyVM of the contract's own WormholeVerifier, which reads the guardian set from the core bridge, recovers each signature with ecrecover (144) and stores the payload hashes. The escrow's finalise calls efficientRequireProven on the oracle an order names and then sends the deposit to the solver. The owner only maps chain IDs. An order names its oracle when it is opened, so new orders can choose another. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover.

### Checks

- eth_getCode at block 26,700,000: 8,986 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x712e90032d8f44be276a903e1769d64dd1c7f45a
- Sourcify for 0x940a87f18ceb24e58c447851cbb3a57c6fa8d52c: verified, name WormholeOracle
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: deposits whose orders name another oracle.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Who can fix it: nobody can change this oracle's check, but users can leave by themselves: the escrow's refund needs no oracle, only that the order has expired, and each new order names the oracle it trusts. So MEDIUM under R1/R2 (the owner, 2026-12-25).

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the fix and the case under the ruling on live signers stated with the checks the card has; MEDIUM kept (exposure rubric, step 3).
- 2026-12-25: #5330: MEDIUM kept under R1/R2 (the owner, 2026-12-25), on users leaving by themselves, no longer on the Wormhole guardians.
