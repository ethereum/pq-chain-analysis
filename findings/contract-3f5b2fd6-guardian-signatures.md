---
id: contract-3f5b2fd6-guardian-signatures
format: 2
title: "Deal escrow pays out stablecoins on forgeable Wormhole signatures"
status: confirmed
severity: MEDIUM
justification: "Forged guardian signatures release every open deal; without a message, depositors can take theirs back only later."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x3f5b2fd6ea72a13d1dfbaa1403c632bc1e5fb98c"
  name:
  project:
  label:
  code: decompiled
  code_url: code/f2443e345f0ea0507cfb4dcc6604179f28fa3c20de303d5184573af8bd94c20a.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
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
  call: "0x3f5b2fd6ea72a13d1dfbaa1403c632bc1e5fb98c"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract's verifier is Wormhole's core bridge"
  for: [what, evidence-1]
- id: "calls-core"
  bytecode: "0x3f5b2fd6ea72a13d1dfbaa1403c632bc1e5fb98c"
  has: "0x607ec5ef"
  says: "the code calls the core bridge's parseAndVerifyVM"
  for: [what, evidence-1, justification]
- id: "receivemessage-fn"
  selector: "0x3f5b2fd6ea72a13d1dfbaa1403c632bc1e5fb98c"
  fn: "receiveMessage(bytes)"
  says: "the contract settles a deal on a message"
  for: [what, evidence-1, justification]
- id: "emergencyrefund-fn"
  selector: "0x3f5b2fd6ea72a13d1dfbaa1403c632bc1e5fb98c"
  fn: "emergencyRefund(uint256)"
  says: "a depositor can take an open deal back later"
  for: [action, notes, evidence-3, justification]
- id: "real-tx"
  tx: "0x956c821c50b3820464dd9edd5dfe7254f1df6e787ede48647eac63fb57112a72"
  to: "0x3f5b2fd6ea72a13d1dfbaa1403c632bc1e5fb98c"
  ok: true
  says: "a real settlement passed on a guardian-signed message"
  for: [evidence-1, notes]
- id: "real-pay"
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000003f5b2fd6ea72a13d1dfbaa1403c632bc1e5fb98c"]
  from: 26255805
  to: 26255805
  min: 1
  says: "that settlement paid USDT out of the escrow"
  for: [what, evidence-1, notes]
- id: "core-constant"
  bytecode: "0x3f5b2fd6ea72a13d1dfbaa1403c632bc1e5fb98c"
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
  call: "0x3f5b2fd6ea72a13d1dfbaa1403c632bc1e5fb98c"
  fn: "GRACE_PERIOD()(uint256)"
  is: "604800"
  says: "GRACE_PERIOD() reads 604,800 seconds, seven days"
  for: [evidence-3, justification, notes]
- id: "refund-caller"
  bytecode: "0x3f5b2fd6ea72a13d1dfbaa1403c632bc1e5fb98c"
  has: "8282541694853303610c8257"
  says: "emergencyRefund compares the caller with an address stored for the deal and reverts on a mismatch"
  for: [notes, evidence-3]
- id: "refund-grace"
  bytecode: "0x3f5b2fd6ea72a13d1dfbaa1403c632bc1e5fb98c"
  has: "62093a808101809111610c6e57421115610c5557"
  says: "emergencyRefund adds 604,800 seconds to a time stored for the deal and reverts unless the block time is past it"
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
  claims: "f9dbef8b39fc460133384a4abba23504f2427f7ce7112d204413559717b11b87"
- who: "skylenet:T-01a2adcf-94dd-72d5-8900-c1788eb7eab9, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Decompiled receiveMessage pays on a forged Wormhole message, while the depositor can recover an open deal with emergencyRefund after the seven-day grace period without a message."
  claims: "ed0dc4c255b15b45b47a8be5197c1d1f166873097bcd60c6f81f2d1914d6c7a0"
related:
- wormhole-98f3c9e6-guardian-signatures
- contract-3f5b2fd6-rotate-signer-before-migrating
---

## What happens

This escrow holds USDT or USDC for deals settled on another chain and pays it out when a Wormhole message says the other side delivered. Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys can take every open deal's money.

## Evidence

- [receiveMessage](code/f2443e345f0ea0507cfb4dcc6604179f28fa3c20de303d5184573af8bd94c20a.sol) has Wormhole's core bridge verify a message, then pays the deal's USDT or USDC to the address it names.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- A depositor can take an open deal back with [emergencyRefund](code/f2443e345f0ea0507cfb4dcc6604179f28fa3c20de303d5184573af8bd94c20a.sol), with no message, once seven days have passed since the deal's stored time.

## Reviewer notes

### Mechanism

Decompiled code. receiveMessage calls the core bridge's parseAndVerifyVM, compares the emitter with the other chain's escrow and pays the deal's deposit out. A depositor can take an open deal back with emergencyRefund seven days after its deadline. No function changes the core bridge's address and the contract is not a proxy. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover.

### Checks

- eth_getCode at block 26,700,000: 6,719 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x3f5b2fd6ea72a13d1dfbaa1403c632bc1e5fb98c: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: the seven-day refund saving a depositor: a forged message pays out first.
- Ruled out: a balance-move simulation of the release: the escrow holds nothing at the block, and a release pays an existing deal's deposit, so the payout proof is the decompiled path beside the zero balance read.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Who can fix it: nobody can change the check, but depositors can leave by themselves: emergencyRefund needs no message, only the depositor as caller and seven days past the time stored for the deal. So once no new deals open, all of them can be out before a forgery is possible. So MEDIUM under R1/R2 (the owner, 2026-12-25).

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the core address is a code constant and the emergencyRefund path reads at the block; MEDIUM kept (exposure rubric, step 3: the fix is the guardians' key rotation).
- 2026-12-25: #5330: MEDIUM kept under R1/R2 (the owner, 2026-12-25), on users leaving by themselves, no longer on the Wormhole guardians.
