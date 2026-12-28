---
id: contract-705d9f3f-guardian-signatures
format: 2
title: "Swap escrow pays locked ETH out on forgeable Wormhole signatures"
status: confirmed
severity: MEDIUM
justification: "Forged guardian signatures release every locked order; without a message, orders refund only after their deadline."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x705d9f3fc95b4b1cec0dc951b2f097839068a933"
  name:
  project:
  label:
  code: decompiled
  code_url: code/dcbb90cd5addafc2710ca6c5e8200c97cf68789927000dbe0332b843ce360517.sol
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
  call: "0x705d9f3fc95b4b1cec0dc951b2f097839068a933"
  fn: "WORMHOLE()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract's verifier is Wormhole's core bridge"
  for: [what, evidence-1]
- id: "calls-core"
  bytecode: "0x705d9f3fc95b4b1cec0dc951b2f097839068a933"
  has: "0xc0fd8bde"
  says: "the code calls the core bridge's parseAndVerifyVM"
  for: [what, evidence-1, justification]
- id: "releasefunds-fn"
  selector: "0x705d9f3fc95b4b1cec0dc951b2f097839068a933"
  fn: "releaseFunds(bytes)"
  says: "the contract releases an order on a message"
  for: [what, evidence-1, justification]
- id: "refund-fn"
  selector: "0x705d9f3fc95b4b1cec0dc951b2f097839068a933"
  fn: "refund(bytes32)"
  says: "an order can be refunded to its user"
  for: [action, notes, evidence-3, justification]
- id: "real-tx"
  tx: "0x19397d4d357af8793f98e3566bc0061f1da2369d9720dd636a7e593e2487857d"
  to: "0x705d9f3fc95b4b1cec0dc951b2f097839068a933"
  ok: true
  says: "a real release passed on a guardian-signed message"
  for: [evidence-1, notes]
- id: "core-constant"
  bytecode: "0x705d9f3fc95b4b1cec0dc951b2f097839068a933"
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
- id: "refund-open"
  selector: "0x705d9f3fc95b4b1cec0dc951b2f097839068a933"
  fn: "refund(bytes32)"
  says: "an order can be refunded with no message"
  for: [evidence-3, justification, notes]
- id: "paused-error"
  bytecode: "0x705d9f3fc95b4b1cec0dc951b2f097839068a933"
  has: "0x13d0ff5960e31b"
  says: "the code carries the error its refund and release raise while paused: Paused()"
  for: [notes, action]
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
  note: "tools/verify_card.py, another model, from --prepare: the decompiled path pays an open deal's or order's deposit to the solver the message names, the core address is a code constant, and the emergencyRefund or refund path bounds the loss to open deals"
  claims: "f95100cc912cef7836a3d3f57d294208ddec1a910b7c1264809d3742af79fa9a"
- who: "skylenet:T-01a2adcf-94dd-72d5-8900-c1788eb7eab9, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source pays a locked order on a forged Wormhole message, while refund returns it to the user after the deadline with no message, and the contract is not paused at the block."
  claims: "e050c7c0f467acdcb5e1c41aef650cf96ee4ff6c70470adb92dcf0723edc7b4d"
related:
- wormhole-98f3c9e6-guardian-signatures
- contract-705d9f3f-rotate-signer-before-migrating
---

## What happens

This escrow locks users' ETH and tokens for swap orders and pays them to the solver named in a Wormhole message. Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys can take every locked order.

## Evidence

- [releaseFunds](code/dcbb90cd5addafc2710ca6c5e8200c97cf68789927000dbe0332b843ce360517.sol) has Wormhole's core bridge verify a message, then pays the locked order to the solver it names.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- [refund](code/dcbb90cd5addafc2710ca6c5e8200c97cf68789927000dbe0332b843ce360517.sol) returns a locked order to its user after the order's deadline, with no message, as long as the contract is not paused.

## Reviewer notes

### Mechanism

Decompiled code, an earlier build of the verified SimpleDexLockV2. releaseFunds calls the core bridge's parseAndVerifyVM and pays a locked order, less the fee, to the solver in the message. refund returns an order to its user after the deadline. No function changes the core bridge's address and the contract is not a proxy. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover.

### Checks

- eth_getCode at block 26,700,000: 9,367 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,700,000: 0xdcfc2b8890e95028a018f3499d4e5b3a1a452501
- Sourcify and Etherscan for 0x705d9f3fc95b4b1cec0dc951b2f097839068a933: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: the refund path helping a user whose order a forged message has already paid out.
- Ruled out: a balance-move simulation of the release: the escrow holds nothing at the block, and a release pays an existing deal's deposit, so the payout proof is the decompiled path beside the zero balance read.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Who can fix it: nobody can change the check, but every order can leave by itself: refund needs no message, only that the order's deadline has passed and the contract is not paused. So once no new orders open, all of them can be out before a forgery is possible. So MEDIUM under R1/R2 (the owner, 2026-12-25).

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the core address is a code constant and the emergencyRefund path reads at the block; MEDIUM kept (exposure rubric, step 3: the fix is the guardians' key rotation).
- 2026-12-25: #5330: MEDIUM kept under R1/R2 (the owner, 2026-12-25), on users leaving by themselves, no longer on the Wormhole guardians.
