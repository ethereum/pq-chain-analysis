---
id: swiftsource-57a6f5cd-guardian-signatures
format: 2
title: "Mayan Swift pays out open orders on forgeable Wormhole signatures"
status: confirmed
severity: CRITICAL
justification: "Forged guardian signatures release every open deposit; Mayan can pause new orders, but can't change the check."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x57a6f5cd80de31c83c7e927db299ed24ae2d4714"
  name: "SwiftSource"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x57a6f5cd80de31c83c7e927db299ed24ae2d4714#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Pause new orders, close the open ones, and move to a contract that checks post-quantum signatures."
evidence_level: source
checks:
- id: "core"
  call: "0x57a6f5cd80de31c83c7e927db299ed24ae2d4714"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract's verifier is Wormhole's core bridge"
  for: [what, evidence-1]
- id: "verify"
  source: "0x57a6f5cd80de31c83c7e927db299ed24ae2d4714"
  file: "src/swift/SwiftSource.sol"
  line: 338
  has: "(IWormhole.VM memory vm, bool valid, string memory reason) = wormhole.parseAndVerifyVM(encodedVm);"
  says: "unlockSingle has the core bridge verify the message"
  for: [what, evidence-1, justification]
- id: "unlock-fn"
  source: "0x57a6f5cd80de31c83c7e927db299ed24ae2d4714"
  file: "src/swift/SwiftSource.sol"
  line: 337
  has: "function unlockSingle(bytes memory encodedVm) nonReentrant public {"
  says: "anyone may submit the message"
  for: [evidence-1, notes]
- id: "pay"
  source: "0x57a6f5cd80de31c83c7e927db299ed24ae2d4714"
  file: "src/swift/SwiftSource.sol"
  line: 245
  has: "IERC20(tokenIn).safeTransfer(receiver, deNormalizeAmount(netAmount, decimals));"
  says: "the deposit goes to the receiver named in the message"
  for: [what, evidence-1, justification]
- id: "pause-ok"
  call: "0x57a6f5cd80de31c83c7e927db299ed24ae2d4714"
  data: "0xbedb86fb0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x4f9994ea413f8e0335f7058da99a421420a2697a"
  is: "0x"
  says: "the contract's guardian can pause new orders with setPause(true)"
  for: [action, notes]
- id: "pause-no"
  call: "0x57a6f5cd80de31c83c7e927db299ed24ae2d4714"
  data: "0xbedb86fb0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x0000000000000000000000000000000000001234"
  reverts_with: "0x82b42900"
  says: "another account's setPause reverts with the Unauthorized error"
  for: [notes]
- id: "guardian-live"
  nonce: "0x4f9994ea413f8e0335f7058da99a421420a2697a"
  min: 23
  says: "the guardian account has sent transactions"
  for: [notes]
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
- id: "balance-0"
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x57a6f5cd80de31c83c7e927db299ed24ae2d4714"]
  is: "675040000000000"
  says: "the contract holds this WETH balance"
  for: [whose]
- id: "fixed-core"
  source: "0x57a6f5cd80de31c83c7e927db299ed24ae2d4714"
  file: "SwiftSource.sol"
  line: 30
  has: "IWormhole public immutable wormhole;"
  says: "the core bridge address is fixed at construction"
  for: [evidence-3, justification, notes]
- id: "pause-orders"
  source: "0x57a6f5cd80de31c83c7e927db299ed24ae2d4714"
  file: "SwiftSource.sol"
  line: 79
  has: "if (paused) {"
  says: "a pause is checked when an order is created"
  for: [evidence-3, notes, justification]
- id: "refund-message"
  source: "0x57a6f5cd80de31c83c7e927db299ed24ae2d4714"
  file: "SwiftSource.sol"
  line: 259
  has: "wormhole.parseAndVerifyVM(encodedVm);"
  says: "a refund needs a verified message too"
  for: [evidence-3, notes]
- id: "rescue-message"
  source: "0x57a6f5cd80de31c83c7e927db299ed24ae2d4714"
  file: "SwiftSource.sol"
  line: 386
  has: "IWormhole(wormhole).parseAndVerifyVM(encodedVm);"
  says: "the guardian account's rescue needs a verified message too"
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: the verified source shows unlockSingle paying an open order's deposit to the receiver the message names, and only the guardian's setPause call passes, so the pause stops the service but changes no check"
  claims: "2539549f79640ba0ccc7bb7a02bf76af809590b3d0838b18a616fd8444b2ea8c"
- who: "skylenet:T-01a2adcf-94dd-72d5-8900-c1788eb7eab9, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source fixes the Wormhole core, pauses only new orders, and requires a verified message to unlock, refund or rescue, so a forged quorum takes open deposits and users cannot exit."
  claims: "4d765bff9c6221f0364203f81494c2b9e66731221d11aab608bfcfbef3146b01"
related:
- wormhole-98f3c9e6-guardian-signatures
- swiftsource-57a6f5cd-rotate-signer-before-migrating
---

## What happens

This contract holds users' deposits for cross-chain swaps. It pays a deposit to the solver named in a Wormhole message, and Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys can take every open order's deposit.

## Evidence

- [unlockSingle](https://etherscan.io/address/0x57a6f5cd80de31c83c7e927db299ed24ae2d4714#code) has Wormhole's core bridge verify a message, then pays the order's deposit to the receiver the message names.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- [Mayan's guardian account](https://etherscan.io/address/0x57a6f5cd80de31c83c7e927db299ed24ae2d4714#code) can pause new orders, but no function changes the verifier of unlocks, and the contract is not a proxy.

## Reviewer notes

### Mechanism

unlockSingle calls wormhole.parseAndVerifyVM, requires the emitter to be the order's destination chain and Swift contract, and unlockOrder pays the deposit to unlockReceiver. unlockCompressedBatch does the same for many orders, and refundOrder pays the trader named in a message. The core bridge's address is immutable and no function changes the verifier of unlocks; only a fast refund asks refundVerifier instead. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover.

### Checks

- eth_getCode at block 26,700,000: 22,282 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x57a6f5cd80de31c83c7e927db299ed24ae2d4714: verified, name SwiftSource
- value at block 26,700,000: 0.00 ETH + 1 priced token = $1
- Ruled out: the guardian (an operator account) taking deposits by itself: its rescue also needs a Wormhole message and pays a fixed vault.
- Ruled out: a balance-move simulation of the unlock: it pays an existing order's deposit, and the orders' storage is not state a check can set, so the payout proof is the verified source (safeTransfer to the receiver the message names) beside the custody balance read.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Who can fix it: Mayan's guardian account can pause, but a pause stops new orders only. An open order is released or refunded only on a guardian-signed message, which is an ordinary payout, so users can't leave without the forgeable keys. Its rescue needs such a message as well. The refund verifier can be replaced, but not the one that unlocks ask. Wormhole's guardians can change their keys and upgrade the core bridge by messages they sign, which would end the forgery (see the core bridge's card). They're outside this contract's administration, so under R1/R2 (the owner, 2026-12-25) that doesn't lower the rating.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the guardian's setPause gate and its liveness read at the block; MEDIUM kept (exposure rubric, step 3: the fix is the guardians' key rotation).
- 2026-12-25: #5330: MEDIUM to CRITICAL under R1/R2 (the owner, 2026-12-25): nothing on this contract's own side can change the check, and the Wormhole guardians' keys are no longer counted as its fix.
