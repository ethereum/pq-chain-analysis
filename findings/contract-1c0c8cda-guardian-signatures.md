---
id: contract-1c0c8cda-guardian-signatures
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
  address: "0x1c0c8cda49eaf0304791a7258d95089b4543e6fc"
  name:
  project:
  label:
  code: decompiled
  code_url: code/de10454db7a2a83bd16c6619ee39b0df1a17f158e8c37a01e9bbd00d7f5ee589.sol
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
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
  call: "0x1c0c8cda49eaf0304791a7258d95089b4543e6fc"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract's verifier is Wormhole's core bridge"
  for: [what, evidence-1]
- id: "calls-core"
  bytecode: "0x1c0c8cda49eaf0304791a7258d95089b4543e6fc"
  has: "0xc0fd8bde"
  says: "the code calls the core bridge's parseAndVerifyVM"
  for: [what, evidence-1, justification]
- id: "unlocksingle-fn"
  selector: "0x1c0c8cda49eaf0304791a7258d95089b4543e6fc"
  fn: "unlockSingle(bytes)"
  says: "the contract unlocks one order on a message"
  for: [what, evidence-1, justification]
- id: "unlockcompressedbatch-fn"
  selector: "0x1c0c8cda49eaf0304791a7258d95089b4543e6fc"
  fn: "unlockCompressedBatch(bytes,bytes,uint16[])"
  says: "the contract unlocks a batch of orders on a message"
  for: [evidence-1, notes]
- id: "guardian"
  call: "0x1c0c8cda49eaf0304791a7258d95089b4543e6fc"
  fn: "guardian()(address)"
  is: "0x8007b920538e081a527996b90f28936dd8068004"
  says: "the contract's guardian at the block"
  for: [notes]
- id: "pause-ok"
  call: "0x1c0c8cda49eaf0304791a7258d95089b4543e6fc"
  data: "0xbedb86fb0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x8007b920538e081a527996b90f28936dd8068004"
  is: "0x"
  says: "the contract's guardian can pause new orders with setPause(true)"
  for: [action, notes]
- id: "pause-no"
  call: "0x1c0c8cda49eaf0304791a7258d95089b4543e6fc"
  data: "0xbedb86fb0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x0000000000000000000000000000000000001234"
  reverts_with: "0x82b42900"
  says: "another account's setPause reverts with the Unauthorized error"
  for: [notes]
- id: "guardian-live"
  nonce: "0x8007b920538e081a527996b90f28936dd8068004"
  min: 9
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
- id: "no-setter"
  selector: "0x1c0c8cda49eaf0304791a7258d95089b4543e6fc"
  fn: "setWormhole(address)"
  absent: true
  says: "no function sets another Wormhole address"
  for: [evidence-3, justification, notes]
- id: "no-upgrade"
  selector: "0x1c0c8cda49eaf0304791a7258d95089b4543e6fc"
  fn: "upgradeTo(address)"
  absent: true
  says: "the contract has no upgradeTo"
  for: [evidence-3, justification, notes]
- id: "no-upgrade2"
  selector: "0x1c0c8cda49eaf0304791a7258d95089b4543e6fc"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the contract has no upgradeToAndCall"
  for: [evidence-3, justification, notes]
- id: "pause-fn"
  selector: "0x1c0c8cda49eaf0304791a7258d95089b4543e6fc"
  fn: "setPause(bool)"
  says: "the guardian account can pause new orders"
  for: [evidence-3, notes, justification]
- id: "refund-message"
  selector: "0x1c0c8cda49eaf0304791a7258d95089b4543e6fc"
  fn: "refundOrder(bytes,bool)"
  says: "a refund takes a message too"
  for: [notes]
- id: "library"
  bytecode: "0x1c0c8cda49eaf0304791a7258d95089b4543e6fc"
  has: "0x73e0fab0760fa7c554171ce18764337b75ea31b379"
  says: "its one delegatecall goes to this library, whose address is in the code"
  for: [notes]
- id: "rescue-message"
  selector: "0x1c0c8cda49eaf0304791a7258d95089b4543e6fc"
  fn: "rescue(bytes)"
  says: "the operator's rescue takes a message too"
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
  note: "tools/verify_card.py, another model, from --prepare: the decompiled and source-checked path pays an open order's deposit to the receiver the message names, the guardian and its setPause gate read at the block, and only the guardian's call passes"
  claims: "841c18e8d0c05ebd1976a92b43b00803e3172d30608763aa4790511ca0ed954f"
- who: "skylenet:T-01a2adcf-94dd-72d5-8900-c1788eb7eab9, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Decompiled unlocks use the fixed Wormhole core, the guardian only pauses new orders, and refunds and rescues need a verified message, so a forged quorum takes open deposits and users cannot exit."
  claims: "20ddd4615efe749423939e5f50822cc79f23bc26975166c8d393b090c78eaaef"
related:
- wormhole-98f3c9e6-guardian-signatures
- contract-1c0c8cda-rotate-signer-before-migrating
---

## What happens

This contract holds users' deposits for cross-chain swaps and pays a deposit to the solver named in a Wormhole message. Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys can take every open order's deposit.

## Evidence

- [unlockSingle](code/de10454db7a2a83bd16c6619ee39b0df1a17f158e8c37a01e9bbd00d7f5ee589.sol) has Wormhole's core bridge verify a message, then pays the deposit it names.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- [Mayan's guardian account](code/de10454db7a2a83bd16c6619ee39b0df1a17f158e8c37a01e9bbd00d7f5ee589.sol) can pause new orders, but no function changes the verifier of unlocks, and the contract is not a proxy.

## Reviewer notes

### Mechanism

Decompiled code. unlockSingle and unlockCompressedBatch call the core bridge's parseAndVerifyVM and pay the deposits of the orders the message names. refundVerifier, which the operator can replace, covers refunds and is the core bridge too. No function changes the verifier of unlocks and the contract is not a proxy. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover.

### Checks

- eth_getCode at block 26,700,000: 23,116 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x1c0c8cda49eaf0304791a7258d95089b4543e6fc: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: the operator's rescue taking deposits alone: it needs a message too and pays a fixed vault.
- Ruled out: a balance-move simulation of the unlock: it pays an existing order's deposit, and the orders' storage is not state a check can set, so the payout proof is the decompiled and source-checked path beside the custody balance read.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Who can fix it: Mayan's guardian account can pause, but a pause stops new orders only. An open order is released or refunded only on a guardian-signed message, which is an ordinary payout, so users can't leave without the forgeable keys. Its one DELEGATECALL goes to a library whose address is in the code, so the code can't be swapped. Wormhole's guardians can change their keys and upgrade the core bridge by messages they sign, which would end the forgery (see the core bridge's card). They're outside this contract's administration, so under R1/R2 (the owner, 2026-12-25) that doesn't lower the rating.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the guardian, its setPause gate and its liveness read at the block; MEDIUM kept (exposure rubric, step 3: the fix is the guardians' key rotation).
- 2026-12-25: #5330: MEDIUM to CRITICAL under R1/R2 (the owner, 2026-12-25): nothing on this contract's own side can change the check, and the Wormhole guardians' keys are no longer counted as its fix.
