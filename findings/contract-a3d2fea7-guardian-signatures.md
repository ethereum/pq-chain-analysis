---
id: contract-a3d2fea7-guardian-signatures
format: 2
title: "Deal escrow pays out USDT on forgeable Wormhole signatures"
status: confirmed
severity: MEDIUM
justification: "Forged guardian signatures release every open deal; without a message, depositors can take theirs back only later."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xa3d2fea768b22af36022e94f639ecddcb320dd07"
  name:
  project:
  label:
  code: decompiled
  code_url: code/a27f80097870a7c648bf246964b5b1fe509475a492337f405399ff968bac3552.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa665151933cfa41b1a28681408ec01efdf69ee7d"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Take no new deals, let depositors refund open ones after the seven days, and move to a post-quantum check."
evidence_level: source
checks:
- id: "core"
  call: "0xa3d2fea768b22af36022e94f639ecddcb320dd07"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract's verifier is Wormhole's core bridge"
  for: [what, evidence-1]
- id: "calls-core"
  bytecode: "0xa3d2fea768b22af36022e94f639ecddcb320dd07"
  has: "0x607ec5ef"
  says: "the code calls the core bridge's parseAndVerifyVM"
  for: [what, evidence-1, justification]
- id: "receivemessage-fn"
  selector: "0xa3d2fea768b22af36022e94f639ecddcb320dd07"
  fn: "receiveMessage(bytes)"
  says: "the contract settles a deal on a message"
  for: [what, evidence-1, justification]
- id: "emergencyrefund-fn"
  selector: "0xa3d2fea768b22af36022e94f639ecddcb320dd07"
  fn: "emergencyRefund(uint256)"
  says: "a depositor can take an open deal back later"
  for: [action, notes, evidence-3, justification]
- id: "real-tx"
  tx: "0x9fc15a5549b0914a875d4376f76bbcb70edc9b61676c0fc68f3982981cc35f20"
  to: "0xa3d2fea768b22af36022e94f639ecddcb320dd07"
  ok: true
  says: "a real settlement passed on a guardian-signed message"
  for: [evidence-1, notes]
- id: "real-pay"
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000a3d2fea768b22af36022e94f639ecddcb320dd07"]
  from: 25891659
  to: 25891659
  min: 1
  says: "that settlement paid USDT out of the escrow"
  for: [what, evidence-1, notes]
- id: "core-constant"
  bytecode: "0xa3d2fea768b22af36022e94f639ecddcb320dd07"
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
- id: "grace"
  bytecode: "0xa3d2fea768b22af36022e94f639ecddcb320dd07"
  has: "62093a80"
  says: "the runtime carries the 604,800-second (seven-day) grace period emergencyRefund waits for"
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
  note: "tools/verify_card.py, another model, from --prepare: the decompiled path pays an open deal's or order's deposit to the solver the message names, the core address is a code constant, and the emergencyRefund or refund path bounds the loss to open deals"
  claims: "898b9409495a2652e2106dddb2eb4d6eac9277988553abcfe3a0401097003b3b"
- who: "skylenet:T-01a2adcf-94dd-72d5-8900-c1788eb7eab9, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Decompiled receiveMessage pays on a forged Wormhole message, while the depositor can recover an open deal with emergencyRefund after the seven-day grace period without a message."
  claims: "3d885b6edce3c78818bf260b09de32720e421b599375ee82f7a33376734d38bf"
related:
- wormhole-98f3c9e6-guardian-signatures
- contract-a3d2fea7-rotate-signer-before-migrating
---

## What happens

This escrow holds USDT for deals settled on another chain and pays it out when a Wormhole message says the other side delivered. Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys can take every open deal's money.

## Evidence

- [receiveMessage](code/a27f80097870a7c648bf246964b5b1fe509475a492337f405399ff968bac3552.sol) has Wormhole's core bridge verify a message, then pays the deal's USDT to the address it names.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- A depositor can take an open deal back with [emergencyRefund](code/a27f80097870a7c648bf246964b5b1fe509475a492337f405399ff968bac3552.sol), with no message, once seven days have passed since the deal's stored time.

## Reviewer notes

### Mechanism

Decompiled code. receiveMessage calls the core bridge's parseAndVerifyVM, compares the emitter with the other chain's escrow and pays the deal's deposit out. A depositor can take an open deal back with emergencyRefund seven days after its deadline. No function changes the core bridge's address and the contract is not a proxy. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover.

### Checks

- eth_getCode at block 26,700,000: 5,989 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xa665151933cfa41b1a28681408ec01efdf69ee7d
- Sourcify and Etherscan for 0xa3d2fea768b22af36022e94f639ecddcb320dd07: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: the seven-day refund saving a depositor: a forged message pays out first.
- Ruled out: a balance-move simulation of the release: the escrow holds nothing at the block, and a release pays an existing deal's deposit, so the payout proof is the decompiled path beside the zero balance read.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Who can fix it: nobody can change the check, but depositors can leave by themselves: emergencyRefund needs no message, only the depositor as caller and seven days past the time stored for the deal. So once no new deals open, all of them can be out before a forgery is possible. So MEDIUM under R1/R2 (the owner, 2026-12-25).

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the core address is a code constant and the emergencyRefund path reads at the block; MEDIUM kept (exposure rubric, step 3: the fix is the guardians' key rotation).
- 2026-12-25: #5330: MEDIUM kept under R1/R2 (the owner, 2026-12-25), on users leaving by themselves, no longer on the Wormhole guardians.
