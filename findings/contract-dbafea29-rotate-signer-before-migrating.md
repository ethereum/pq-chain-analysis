---
id: contract-dbafea29-rotate-signer-before-migrating
format: 2
title: Executor withdrawals stop if Wormhole guardians take real code
status: confirmed
severity: HIGH
justification: "If seven guardians' accounts take real code, depositors' USDC locks; only guardians can upgrade the core."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xdbafea29d1d6e033b786c4edb229088119c32931"
  name:
  project:
  label:
  code: decompiled
  code_url: code/080a7033e85e148417dbf9e60a208bcf32c2371f2af1e703cc3b550b9c141dda.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Have Wormhole's guardians upgrade the core's signature check, or install a new set, before seven guardians' accounts take real code."
evidence_level: bytecode
sources:
- who: "skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42, Ergo"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the decompiled path verifies its messages through Wormhole core, whose 13-of-19 guardian ECDSA quorum anyone submits; no direct setter replaces that verifier, so users cannot make migrated guardians vouch (third-party); seven migrations stop the path; INFORMATIONAL migration notice; every check re-ran ok on the node; no duplicate card for this address and pattern"
  claims: "17adc77ecf2d9e8c45eed9196cf2bc12a13e00cf493c095fa692613802c62cd7"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH on reading: another party loses, nothing but the guardians' 13-of-19 vote (rotate, current-only) prevents it, and no single key is needed (19 keys at the block). Card corrected to say who loses. Checks re-ran."
  claims: "f75f9681fdacb715626f2921340159736c5c4af7bb05cd3ba27b8748e95fc342"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 19 checks and the header facts re-ran ok at the card's block. The verifier reads Wormhole core with no setter or upgrade, and the yield contract that pays depositors carries this verifier's address in its own 21,388-byte code with no setter, so only the guardians' own guardian-set upgrade could prevent the loss. By the owner's answer of 2026-12-25 the signers' own vote is no update by a live admin or owner, so the CRITICAL row applies: no update path, and depositors lose funds or have them locked for good."
  claims: "7f3c8a9de253abdadd638641c1caf7227479885ad0aa43302385255a5ddfdc0d"
related: []
unfixed: third-party
checks:
- id: core-upgrade
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: contracts/Governance.sol
  line: 27
  has: 'function submitContractUpgrade(bytes memory _vm) public {'
  says: a governance message that the guardians sign installs new code in the core
  for:
  - justification
  - action
  - notes
- id: core-upgrade-run
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/19c080520c3f6cfc33b52b5ad0fc9ce9712fb84f/verifier-upgrades/README.md'
  says: on a fork, 13 of 19 stand-in guardians upgrade the core and its answers then come from the new code; 12 are refused
  for:
  - justification
  - action
  - notes
- id: rotate
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  line: 79
  has: function submitNewGuardianSet(bytes memory _vm) public {
  says: the Wormhole core installs a new guardian set from a governance message
  for: [justification, action, notes]
- id: current-only
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  lines:
  - 197
  - 199
  has: if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {
  says: a governance message must be signed by the current guardian set
  for: [justification, action, notes]
- id: core
  call: '0xdbafea29d1d6e033b786c4edb229088119c32931'
  fn: wormholeCore()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the contract reads Wormhole core as its verifier'
  for:
  - what
  - evidence-1
- id: verify
  bytecode: '0xdbafea29d1d6e033b786c4edb229088119c32931'
  has: '4b2c77fe'
  says: 'the runtime exposes the withdrawal entry point whose decompiled body calls parseAndVerifyVM'
  for:
  - what
  - evidence-1
- id: no-setter
  selector: '0xdbafea29d1d6e033b786c4edb229088119c32931'
  fn: setWormhole(address)
  absent: true
  says: 'there is no external Wormhole setter'
  for:
  - justification
  - evidence-3
  - action
- id: no-upgrade
  selector: '0xdbafea29d1d6e033b786c4edb229088119c32931'
  fn: upgradeTo(address)
  absent: true
  says: 'there is no upgrade function'
  for:
  - justification
  - evidence-2
- id: no-upgrade2
  selector: '0xdbafea29d1d6e033b786c4edb229088119c32931'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: 'there is no upgrade-and-call function'
  for:
  - justification
  - evidence-2
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Messages.sol
  line: 93
  has: 'if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){'
  says: 'the core recovers each guardian signature with ecrecover'
  for:
  - what
  - justification
  - evidence-1
  - evidence-2
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: '13'
  says: '19 guardians need 13 signatures'
  for:
  - what
  - justification
  - evidence-1
  - evidence-2
- id: idx
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: '8'
  says: 'the current guardian set is set 8'
  for:
  - what
  - notes
- id: "calls-core"
  bytecode: "0xdbafea29d1d6e033b786c4edb229088119c32931"
  has: "0x607ec5ef"
  says: "the code calls the core bridge's parseAndVerifyVM"
  for: [what, notes]
- id: "verify-fn"
  selector: "0xdbafea29d1d6e033b786c4edb229088119c32931"
  fn: "verifyAndConsumeMessage((bytes32,bytes32,address,uint32,bytes32,bytes32,bytes32,bytes32,bytes32,uint32,bytes32,bytes32,bytes32,bytes32,uint256,uint256,uint256,uint64,uint64,bytes32,bool),bytes)"
  says: "the yield contract asks this function"
  for: [what, notes]
- id: "real-tx"
  tx: "0x50c5c308cda55229eda33fa64676757d24e045669656051108507ddd003b9018"
  to: "0xec126f73eb095d29e01fd1b56075c68e5b304197"
  ok: true
  says: "the yield contract made a real withdrawal after a guardian-signed message"
  for: [what, notes]
- id: "real-pay"
  logs: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000009bc0d69628dc985e34c07a4e643a96b88d7e65d7"]
  from: 25568957
  to: 25568957
  min: 1
  says: "the same transaction burned the Aave position behind it"
  for: [what, notes]
- id: "verifier-is"
  call: "0xec126f73eb095d29e01fd1b56075c68e5b304197"
  fn: "withdrawalVerifier()(address)"
  is: "0xdbafea29d1d6e033b786c4edb229088119c32931"
  says: "the yield contract asks this verifier"
  for: [what, justification, notes]
- id: "verifier-fixed"
  bytecode: "0xec126f73eb095d29e01fd1b56075c68e5b304197"
  has: "0xdbafea29d1d6e033b786c4edb229088119c32931"
  says: "this verifier's address is part of the yield contract's code"
  for: [justification, notes]
- id: "no-exit"
  call: "0xec126f73eb095d29e01fd1b56075c68e5b304197"
  data: "0x574f48d6d9a25ab7ab50b3c5f5509505638c72c4f2e4373e4dad66df74fe0a5f173b46f500000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000"
  from: "0x6d0c8d799c4e041ea45e02e456a36a360f3bc142"
  reverts_with: "0xfeb2c7a9"
  at: 25568862
  says: "a position's own owner can't withdraw it without a guardian-signed message: VerifiedWithdrawalRequired()"
  for: [justification, notes]
- id: "no-exit-other"
  call: "0xec126f73eb095d29e01fd1b56075c68e5b304197"
  data: "0x574f48d6d9a25ab7ab50b3c5f5509505638c72c4f2e4373e4dad66df74fe0a5f173b46f500000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000d00d"
  reverts_with: "0x23019e67"
  at: 25568862
  says: "another account is refused earlier, so the first call came from the position owner: NotController()"
  for: [notes]
- id: "no-verifier-setter"
  selector: "0xec126f73eb095d29e01fd1b56075c68e5b304197"
  fn: "setWithdrawalVerifier(address)"
  absent: true
  says: "the yield contract has no setter for the verifier"
  for: [notes]
---

## What happens

This verifier tells a yield contract that a withdrawal was approved on another chain, and only then does that contract pay a depositor. Whoever submits it can't make a guardian vouch, so once seven of the 19 guardians' accounts take real code, no message passes and the deposits stay locked.

## Evidence

- [Contract](code/080a7033e85e148417dbf9e60a208bcf32c2371f2af1e703cc3b550b9c141dda.sol) verifies messages with Wormhole core before acting.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](code/080a7033e85e148417dbf9e60a208bcf32c2371f2af1e703cc3b550b9c141dda.sol) has no function that replaces Wormhole core.

## Reviewer notes

### Mechanism

Depositors of the yield contract lose. It carries this verifier's address in its code, and a position's owner who withdraws directly is refused with VerifiedWithdrawalRequired().

The message path calls the Wormhole core's parseAndVerifyVM before changing state. Relayers supply the guardian signatures. The Wormhole verifier is fixed in the code. Under EIP-8151 a guardian whose account has real code recovers nothing here and cannot vouch, so once seven of the 19 have migrated the 13-signature quorum fails and the path stops for users; with six or fewer, the rest can still rotate the set. The check set reads the verifier, the verification path, the fixed setting and the guardian quorum. The update is a guardian-set upgrade in the Wormhole core (submitNewGuardianSet), signed by the current set's 13-of-19 quorum: one guardian migrating leaves 18 of 19, enough for 13. The core itself can be upgraded by a message that 13 of its 19 guardians sign (submitContractUpgrade), and the new code then answers the check made here (core-upgrade-run).

### Checks

- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The verifier setting is checked for a replacement path: The Wormhole verifier is fixed in the code.

### History

- 2026-12-20: scaffolded by tools/new_finding.py.
- 2026-12-20: #4017 (second reader): confirmed from the decompiled path; corrected the face to the 13-of-19 quorum (seven migrated guardians stop it).
- 2026-12-25: INFORMATIONAL to HIGH by R4 (the lead's reading, 2026-12-25), not CRITICAL: the guardians replace their keys by a 13-of-19 guardian-set upgrade.
- 2026-12-25: #5360 (second reader): HIGH rests on the lead's reading (#5325, 13:05 UTC), not yet confirmed by the owner. The card now says who loses and why nothing else prevents it.
- 2026-12-26: HIGH to CRITICAL by the owner's answer of 2026-12-25: the signers' own key change is no update by a live admin or owner (R4).
- 2026-12-27: #5701: CRITICAL to HIGH by the census session's reading on #5690 (#5330's Q1) and R4: Wormhole's guardians can upgrade the core's check.
