---
id: simpledexlockv2-d2e8775b-guardian-signatures
format: 2
title: "Swap escrow pays locked orders out on forgeable Wormhole signatures"
status: confirmed
severity: MEDIUM
justification: "Forged guardian signatures release every locked order; without a message, orders refund only after their deadline."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xd2e8775b76001a2999b559961baf77df1903e305"
  name: "SimpleDexLockV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd2e8775b76001a2999b559961baf77df1903e305#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xdcfc2b8890e95028a018f3499d4e5b3a1a452501"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Take no new orders, refund open ones after their deadline (a pause would block that), and move to a post-quantum check."
evidence_level: source
checks:
- id: "core"
  call: "0xd2e8775b76001a2999b559961baf77df1903e305"
  fn: "WORMHOLE()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract's verifier is Wormhole's core bridge"
  for: [what, evidence-1]
- id: "verify"
  source: "0xd2e8775b76001a2999b559961baf77df1903e305"
  file: "src/SimpleDexLockV2.sol"
  line: 277
  has: "(IWormhole.Vm memory vm, bool valid, string memory reason) = WORMHOLE.parseAndVerifyVM("
  says: "releaseFunds has the core bridge verify the message"
  for: [what, evidence-1, justification]
- id: "emitter"
  source: "0xd2e8775b76001a2999b559961baf77df1903e305"
  file: "src/SimpleDexLockV2.sol"
  line: 284
  has: "if (vm.emitterAddress != SOLANA_AUCTION_PROGRAM) revert Unauthorized();"
  says: "the message must come from the Solana auction program"
  for: [notes]
- id: "pay"
  source: "0xd2e8775b76001a2999b559961baf77df1903e305"
  file: "src/SimpleDexLockV2.sol"
  line: 318
  has: "IERC20(token).safeTransfer(solver, solverAmount);"
  says: "the locked tokens go to the solver named in the message"
  for: [what, evidence-1, justification]
- id: "refund"
  source: "0xd2e8775b76001a2999b559961baf77df1903e305"
  file: "src/SimpleDexLockV2.sol"
  line: 332
  has: "if (block.timestamp < order.deadline) revert InvalidDeadline();"
  says: "an order can be refunded to its user after its deadline"
  for: [action, notes, evidence-3, justification]
- id: "real-tx"
  tx: "0x9b3e8053e85248f188a699b6d5467223e8e6b334d46dc6e4f0678fac8a23d0f2"
  to: "0xd2e8775b76001a2999b559961baf77df1903e305"
  ok: true
  says: "a real release passed with a guardian-signed message"
  for: [evidence-1, notes]
- id: "core-constant"
  bytecode: "0xd2e8775b76001a2999b559961baf77df1903e305"
  has: "98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the core bridge's address is a constant in the code, so no call can switch the consumer to another verifier"
  for: [what, notes]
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
- id: "immutable"
  source: "0xd2e8775b76001a2999b559961baf77df1903e305"
  file: "src/SimpleDexLockV2.sol"
  line: 30
  has: "IWormhole public immutable WORMHOLE;"
  says: "the core bridge address is fixed at construction"
  for: [notes]
- id: "refund-deadline"
  source: "0xd2e8775b76001a2999b559961baf77df1903e305"
  file: "src/SimpleDexLockV2.sol"
  line: 332
  has: "if (block.timestamp < order.deadline) revert InvalidDeadline();"
  says: "a refund opens once the order deadline has passed"
  for: [evidence-3, justification, notes]
- id: "refund-paused"
  source: "0xd2e8775b76001a2999b559961baf77df1903e305"
  file: "src/SimpleDexLockV2.sol"
  line: 327
  has: "function refund(bytes32 orderId) external whenNotPaused {"
  says: "anyone can call refund, and a pause blocks it"
  for: [evidence-3, notes, action]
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
  note: "tools/verify_card.py, another model, from --prepare: the verified source shows releaseFunds paying a locked order to the solver the message names, the core address is a code constant, and the refund path after the deadline bounds the loss to open orders"
  claims: "3d7f6c4e654de4153ae4e06f02ffcdec246810a431b7afb8157a4dbf2d6a6886"
- who: "skylenet:T-01a2ab11-ece8-73f9-b015-e8cbd3a15c0e, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the verified source shows releaseFunds paying a locked order to the solver the message names, the core address is a code constant, and the refund path after the deadline bounds the loss to open orders"
  claims: "db0e42697e5812ddedb813026b3f52e9d916435c365201d0c86f14ff997c2443"
- who: "skylenet:T-01a2adcf-94dd-72d5-8900-c1788eb7eab9, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source pays a locked order on a forged Wormhole message, while refund returns it to the user after the deadline with no message, and the contract is not paused at the block."
  claims: "5418a949fad83b94c0c484bc8073a134688c0af86b60737674f91d836b481848"
related:
- wormhole-98f3c9e6-guardian-signatures
- simpledexlockv2-d2e8775b-rotate-signer-before-migrating
---

## What happens

This escrow locks users' tokens for swap orders and pays them to the solver named in a Wormhole message. Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys can take every locked order.

## Evidence

- [releaseFunds](https://etherscan.io/address/0xd2e8775b76001a2999b559961baf77df1903e305#code) has Wormhole's core bridge verify a message, then pays the order's tokens to the solver the message names.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- [refund](https://etherscan.io/address/0xd2e8775b76001a2999b559961baf77df1903e305#code) returns a locked order to its user after the order's deadline, with no message, as long as the contract is not paused.

## Reviewer notes

### Mechanism

releaseFunds calls WORMHOLE.parseAndVerifyVM, requires the emitter to be the auction program on Solana and pays a locked order, less the fee, to the solver in the message. The core bridge's address is fixed at construction and no function changes it. After its deadline anyone can refund an order to its user, so only open orders are at risk. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover.

### Checks

- eth_getCode at block 26,700,000: 8,367 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,700,000: 0xdcfc2b8890e95028a018f3499d4e5b3a1a452501
- Sourcify for 0xd2e8775b76001a2999b559961baf77df1903e305: verified, name SimpleDexLockV2
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: locked orders being out of the operator's reach only: the message alone pays them out.
- Ruled out: a balance-move simulation of the release: the escrow holds nothing at the block, and a release pays an existing order's locked tokens, so the payout proof is the verified source beside the zero balance read.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Who can fix it: nobody can change the check, but every order can leave by itself: refund needs no message, only that the order's deadline has passed and the contract is not paused. So once no new orders open, all of them can be out before a forgery is possible. So MEDIUM under R1/R2 (the owner, 2026-12-25).

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the core address is a code constant and the refund path reads at the block; MEDIUM kept (exposure rubric, step 3: the fix is the guardians' key rotation).
- 2026-12-25: #5330: MEDIUM kept under R1/R2 (the owner, 2026-12-25), on users leaving by themselves, no longer on the Wormhole guardians.
