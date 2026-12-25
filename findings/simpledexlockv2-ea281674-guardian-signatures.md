---
id: simpledexlockv2-ea281674-guardian-signatures
format: 2
title: "Swap escrow pays locked orders out on forgeable Wormhole signatures"
status: confirmed
severity: MEDIUM
justification: "Forged guardian signatures release every locked order; Wormhole's guardians can still change their keys."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xea281674593a5243e45ef351207d09ff9dfc9cec"
  name: "SimpleDexLockV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xea281674593a5243e45ef351207d09ff9dfc9cec#code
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
action: "Pause new orders and refund the open ones until Wormhole's guardians sign with post-quantum keys."
evidence_level: source
checks:
- id: "core"
  call: "0xea281674593a5243e45ef351207d09ff9dfc9cec"
  fn: "WORMHOLE()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract's verifier is Wormhole's core bridge"
  for: [what, evidence-1]
- id: "verify"
  source: "0xea281674593a5243e45ef351207d09ff9dfc9cec"
  file: "src/SimpleDexLockV2.sol"
  line: 277
  has: "(IWormhole.Vm memory vm, bool valid, string memory reason) = WORMHOLE.parseAndVerifyVM("
  says: "releaseFunds has the core bridge verify the message"
  for: [what, evidence-1, justification]
- id: "emitter"
  source: "0xea281674593a5243e45ef351207d09ff9dfc9cec"
  file: "src/SimpleDexLockV2.sol"
  line: 284
  has: "if (vm.emitterAddress != SOLANA_AUCTION_PROGRAM) revert Unauthorized();"
  says: "the message must come from the Solana auction program"
  for: [notes]
- id: "pay"
  source: "0xea281674593a5243e45ef351207d09ff9dfc9cec"
  file: "src/SimpleDexLockV2.sol"
  line: 318
  has: "IERC20(token).safeTransfer(solver, solverAmount);"
  says: "the locked tokens go to the solver named in the message"
  for: [what, evidence-1, justification]
- id: "refund"
  source: "0xea281674593a5243e45ef351207d09ff9dfc9cec"
  file: "src/SimpleDexLockV2.sol"
  line: 332
  has: "if (block.timestamp < order.deadline) revert InvalidDeadline();"
  says: "an order can be refunded to its user after its deadline"
  for: [action, notes]
- id: "real-tx"
  tx: "0x74559c4f53143e6553ebe1b2103421d77b891047f4c67116656d209f7c810a40"
  to: "0xea281674593a5243e45ef351207d09ff9dfc9cec"
  ok: true
  says: "a real release passed with a guardian-signed message"
  for: [evidence-1, notes]
- id: "core-constant"
  bytecode: "0xea281674593a5243e45ef351207d09ff9dfc9cec"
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
  for: [evidence-3, notes]
- id: "set-before"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  at: 26600000
  is: 7
  says: "set 7 was current 100,000 blocks earlier, so the guardians still sign and replace their set"
  for: [evidence-3, justification]
- id: "rotate"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 79
  has: "function submitNewGuardianSet(bytes memory _vm) public {"
  says: "a new guardian set is installed by a governance message"
  for: [evidence-3, justification, action]
- id: "current-only"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 198
  has: "if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {"
  says: "only the current guardian set signs that message"
  for: [evidence-3, notes]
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
  claims: "952470b5e3f13e3a69b5914c40a02860c2e499b3652df751faafdfb705108af2"
- who: "skylenet:T-01a2ab11-ece8-73f9-b015-e8cbd3a15c0e, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the verified source shows releaseFunds paying a locked order to the solver the message names, the core address is a code constant, and the refund path after the deadline bounds the loss to open orders"
  claims: "96bbcc31045029ea6ffa312a60c744519368cd8efe82edd5c1fddf2d41b0501a"
related:
- wormhole-98f3c9e6-guardian-signatures
- simpledexlockv2-ea281674-rotate-signer-before-migrating
---

## What happens

This escrow locks users' tokens for swap orders and pays them to the solver named in a Wormhole message. Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys can take every locked order.

## Evidence

- [releaseFunds](https://etherscan.io/address/0xea281674593a5243e45ef351207d09ff9dfc9cec#code) has Wormhole's core bridge verify a message, then pays the order's tokens to the solver the message names.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- The guardians [install a new set](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) by a message the current set signs; guardian set 8 has replaced set 7.

## Reviewer notes

### Mechanism

releaseFunds calls WORMHOLE.parseAndVerifyVM, requires the emitter to be the auction program on Solana and pays a locked order, less the fee, to the solver in the message. The core bridge's address is fixed at construction and no function changes it. After its deadline the refund path returns an order to its user without a signature, so only open orders are at risk. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover. The guardians replace their set by a message the current set signs, so the lasting fix sits there: post-quantum guardian keys, checked by an upgraded core bridge (see its card). The consumer has no switch away from the core address and no pause in its code; after an order's deadline the refund path returns it to its user without a signature, so a forged release only reaches the orders still open. Rated MEDIUM (exposure rubric, step 3): the fix is the guardians' key rotation, several parties acting. By the ruling on live signers: the signers are Wormhole's guardians, whose governance can change both the keys and, through the core, the verification.

### Checks

- eth_getCode at block 26,700,000: 8,367 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,700,000: 0xdcfc2b8890e95028a018f3499d4e5b3a1a452501
- Sourcify for 0xea281674593a5243e45ef351207d09ff9dfc9cec: verified, name SimpleDexLockV2
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: locked orders being out of the operator's reach only: the message alone pays them out.
- Ruled out: a balance-move simulation of the release: the escrow holds nothing at the block, and a release pays an existing order's locked tokens, so the payout proof is the verified source beside the zero balance read.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the core address is a code constant and the refund path reads at the block; MEDIUM kept (exposure rubric, step 3: the fix is the guardians' key rotation).
