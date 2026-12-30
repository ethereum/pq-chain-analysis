---
id: pact-oft-9102a20f-dvn-mint
format: 2
title: "Forged bridge messages mint PACT without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x9102a20f4ad56026eeffa8e121b14a9f7575f43f"
  name: "PACT_OFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9102a20f4ad56026eeffa8e121b14a9f7575f43f#code
  proxy_of: "0x2e3724d03f10dbf09be731c23993d3bd1cddf595"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x379d96d43b4a38eeea6eb50f12d413b14a4a13a1"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: mint
  source: "0x2e3724d03f10dbf09be731c23993d3bd1cddf595"
  file: "@layerzerolabs/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol"
  line: 94
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0x9102a20f4ad56026eeffa8e121b14a9f7575f43f"
  fn: "token()(address)"
  is: "0x9102a20f4ad56026eeffa8e121b14a9f7575f43f"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0x9102a20f4ad56026eeffa8e121b14a9f7575f43f"
  fn: "symbol()(string)"
  is: "PACT"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x9102a20f4ad56026eeffa8e121b14a9f7575f43f"
  fn: "totalSupply()(uint256)"
  is: 19652397117547676560000000000
  says: "the supply here is 19,652,397,118 PACT"
  for: [evidence-3, notes]
- id: peer
  call: "0x9102a20f4ad56026eeffa8e121b14a9f7575f43f"
  fn: "peers(uint32)(bytes32)"
  args: [30108]
  is: "0x081e9fc91f9a890a1b465b5a7763047aa43e39b11359d335733f8247bf45c7a3"
  says: "a sender is set for Aptos, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x9102a20f4ad56026eeffa8e121b14a9f7575f43f", 30108]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Aptos counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000009102a20f4ad56026eeffa8e121b14a9f7575f43f000000000000000000000000000000000000000000000000000000000000759c"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Aptos counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: quorum-373a6e5c
  call: "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-a59ba433
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x9102a20f4ad56026eeffa8e121b14a9f7575f43f"]
  is: "0x7a3ea15df8d0772bd1091717cbbd2fdb935eae91"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000009102a20f4ad56026eeffa8e121b14a9f7575f43f000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759c0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7a3ea15df8d0772bd1091717cbbd2fdb935eae91"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000009102a20f4ad56026eeffa8e121b14a9f7575f43f000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759c0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: safe
  call: "0x7a3ea15df8d0772bd1091717cbbd2fdb935eae91"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "that account is a Safe that needs two of its owners"
  for: [notes]
- id: safe-owners
  call: "0x7a3ea15df8d0772bd1091717cbbd2fdb935eae91"
  fn: "getOwners()(address[])"
  is: ["0x02647a8b355f8513b0c023f8ec3685bfa7ec9718", "0x8fa39803ffeb23da4e2878c1e5e696f14a19c696", "0x8b921106d710d5cfb0666c4cca203d283e13c72e"]
  says: "the Safe's 3 owners"
  for: [notes]
- id: safe-used
  call: "0x7a3ea15df8d0772bd1091717cbbd2fdb935eae91"
  fn: "nonce()(uint256)"
  is: 0
  says: "transactions the Safe has sent"
  for: [notes]
- id: owner-02647a8b
  nonce: "0x02647a8b355f8513b0c023f8ec3685bfa7ec9718"
  min: 3
  says: "this owner is live: transactions it has sent"
  for: [notes]
- id: owner-8b921106
  nonce: "0x8b921106d710d5cfb0666c4cca203d283e13c72e"
  min: 61
  says: "this owner is live: transactions it has sent"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/Minters.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint line, the route's required verifiers and quorums, the setter that switches them (and refuses others), and the pinned fork run, which mints and refuses one verifier short, all re-read"
  claims: "a8a0620f3fb948a3a5e3bf6a6ad3cc44c2bb34e65921feaf659bd4f2ae1d3c62"
related: [dvn-373a6e5c-dvn-ecdsa-signers, dvn-373a6e5c-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

PACT is a LayerZero token: it mints PACT when a message from Aptos says so. The message counts once three verifiers have signed it with ECDSA keys. A quantum attacker who recovers four keys can double the supply with one message, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0x2e3724d03f10dbf09be731c23993d3bd1cddf595#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Aptos through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt), test keys in the verifiers' place mint 19,652,397,118 PACT. Before, the supply was 19,652,397,118.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 94. On the route run, Aptos, that takes three required verifiers, no optional one: 0x373a6e5c, 0x589dedbd, 0xa59ba433. Together they need four keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0x7a3ea15d, a Safe that needs two of three owners, sets the verifiers. The Safe has sent none yet; two of its owners have sent transactions themselves.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 2,739 bytes
- EIP-1967 implementation slot at block 26,738,500: 0x2e3724d03f10dbf09be731c23993d3bd1cddf595
- EIP-1967 admin slot at block 26,738,500: 0x379d96d43b4a38eeea6eb50f12d413b14a4a13a1
- Sourcify for 0x9102a20f4ad56026eeffa8e121b14a9f7575f43f: verified, name VaultProxy
- Sourcify for 0x2e3724d03f10dbf09be731c23993d3bd1cddf595: verified, name PACT_OFT
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 19,652,397,118 PACT; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found by listing every contract that mints on a message from another chain (#209); judgment, checks and runs written.
- 2026-12-30: #6579: confirmed by a second reader (not the finder): every fact and check re-read at the block; MEDIUM stands. The sentence on the other routes was dropped: no check reads them.
