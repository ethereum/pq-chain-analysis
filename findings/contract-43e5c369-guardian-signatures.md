---
id: contract-43e5c369-guardian-signatures
format: 2
title: "Early Mayan Swift pays out orders on forgeable Wormhole signatures"
status: confirmed
severity: MEDIUM
justification: "Forged guardian signatures release every open deposit; Wormhole's guardians can still change their keys."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x43e5c369163395b9da8ba855f8fbc2edd25cecc2"
  name:
  project:
  label:
  code: decompiled
  code_url: code/4aa819b05d1a8799376bd9ac381bec0da5ec3bc33e951fad3aade770c365aa8d.sol
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 6
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Keep new orders paused and close the open ones until Wormhole's guardians sign with post-quantum keys."
evidence_level: source
checks:
- id: "core"
  call: "0x43e5c369163395b9da8ba855f8fbc2edd25cecc2"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract's verifier is Wormhole's core bridge"
  for: [what, evidence-1]
- id: "calls-core"
  bytecode: "0x43e5c369163395b9da8ba855f8fbc2edd25cecc2"
  has: "0xc0fd8bde"
  says: "the code calls the core bridge's parseAndVerifyVM"
  for: [what, evidence-1, justification]
- id: "unlocksingle-fn"
  selector: "0x43e5c369163395b9da8ba855f8fbc2edd25cecc2"
  fn: "unlockSingle(bytes)"
  says: "the contract unlocks one order on a message"
  for: [what, evidence-1, justification]
- id: "unlockbatch-fn"
  selector: "0x43e5c369163395b9da8ba855f8fbc2edd25cecc2"
  fn: "unlockBatch(bytes)"
  says: "the contract unlocks a batch of orders on a message"
  for: [evidence-1, notes]
- id: "real-tx"
  tx: "0xb5bec236250c11924e0b5702c6ccb4784e742c9ea14b9e86c66852594910ea84"
  to: "0x43e5c369163395b9da8ba855f8fbc2edd25cecc2"
  ok: true
  says: "a real refund passed on a guardian-signed message"
  for: [evidence-1, notes]
- id: "guardian"
  call: "0x43e5c369163395b9da8ba855f8fbc2edd25cecc2"
  fn: "guardian()(address)"
  is: "0x95d50ebee133c14e2355c7a72b254b3b6eeed6bc"
  says: "the contract's guardian at the block"
  for: [notes]
- id: "pause-ok"
  call: "0x43e5c369163395b9da8ba855f8fbc2edd25cecc2"
  data: "0xbedb86fb0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x95d50ebee133c14e2355c7a72b254b3b6eeed6bc"
  is: "0x"
  says: "the contract's guardian can pause new orders with setPause(true)"
  for: [action, notes]
- id: "pause-no"
  call: "0x43e5c369163395b9da8ba855f8fbc2edd25cecc2"
  data: "0xbedb86fb0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x0000000000000000000000000000000000001234"
  reverts_with: "0x82b42900"
  says: "another account's setPause reverts with the Unauthorized error"
  for: [notes]
- id: "guardian-live"
  nonce: "0x95d50ebee133c14e2355c7a72b254b3b6eeed6bc"
  min: 40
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
- id: "balance-0"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x43e5c369163395b9da8ba855f8fbc2edd25cecc2"]
  is: "6000000"
  says: "the contract holds this USDC balance"
  for: [whose]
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
  claims: "7b4ba18fd80130cd947b68e910e0ac13454c074a4380a7f198e8120e0da8135d"
related:
- wormhole-98f3c9e6-guardian-signatures
- contract-43e5c369-rotate-signer-before-migrating
---

## What happens

This early Mayan Swift contract holds users' deposits for cross-chain swaps and pays a deposit to the solver named in a Wormhole message. Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys can take every open order's deposit.

## Evidence

- [unlockSingle and unlockBatch](code/4aa819b05d1a8799376bd9ac381bec0da5ec3bc33e951fad3aade770c365aa8d.sol) have Wormhole's core bridge verify a message, then pay the deposits it names.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- The guardians [install a new set](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) by a message the current set signs; guardian set 8 has replaced set 7.

## Reviewer notes

### Mechanism

Decompiled code. unlockSingle, unlockBatch and refundOrder call the core bridge's parseAndVerifyVM and pay the ETH or tokens of the orders the message names. Pausing stops new orders only. No function changes the core bridge's address and the contract is not a proxy. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover. The guardians replace their set by a message the current set signs, so the lasting fix sits there: post-quantum guardian keys, checked by an upgraded core bridge (see its card). The core bridge's address is fixed in the code, and the consumer's own guard is the guardian's setPause (only the guardian's call passes), which stops new orders but changes no check; no call switches it to another verifier. Rated MEDIUM (exposure rubric, step 3): the fix is the guardians' key rotation, several parties acting. By the ruling on live signers: the signers are Wormhole's guardians, whose governance can change both the keys and, through the core, the verification.

### Checks

- eth_getCode at block 26,700,000: 24,180 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x43e5c369163395b9da8ba855f8fbc2edd25cecc2: not verified
- value at block 26,700,000: 0.00 ETH + 1 priced token = $6
- Ruled out: the operator taking deposits by itself: no function without a message pays an order.
- Ruled out: a balance-move simulation of the unlock: it pays an existing order's deposit, and the orders' storage is not state a check can set, so the payout proof is the decompiled and source-checked path beside the custody balance read.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the guardian, its setPause gate and its liveness read at the block; MEDIUM kept (exposure rubric, step 3: the fix is the guardians' key rotation).
