---
id: myoft-3f274117-dvn-mint
format: 2
title: "Forged bridge messages mint SWT without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x3f274117f86808d7682bb313fa31a1583c5028aa"
  name: "MyOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3f274117f86808d7682bb313fa31a1583c5028aa#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x3c1765a07bcde6908b1d6ca5bed6e2ea3667d257"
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
- id: "mint"
  source: "0x3f274117f86808d7682bb313fa31a1583c5028aa"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x3f274117f86808d7682bb313fa31a1583c5028aa"
  fn: "symbol()(string)"
  is: "SWT"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x3f274117f86808d7682bb313fa31a1583c5028aa"
  fn: "totalSupply()(uint256)"
  is: 316724138000000000000000001
  says: "the supply here is 316,724,138 SWT"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x3f274117f86808d7682bb313fa31a1583c5028aa"
  fn: "peers(uint32)(bytes32)"
  args: [30106]
  is: "0x0000000000000000000000003f274117f86808d7682bb313fa31a1583c5028aa"
  says: "a sender is set for Avalanche, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x3f274117f86808d7682bb313fa31a1583c5028aa", 30106]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Avalanche counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000003f274117f86808d7682bb313fa31a1583c5028aa000000000000000000000000000000000000000000000000000000000000759a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Avalanche counts with four required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-38027580"
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a4fe5a5b"
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x3f274117f86808d7682bb313fa31a1583c5028aa"]
  is: "0xa20969d592ee6bf0640faa6b4912af4c0f329f10"
  says: "this account may change the verifiers"
  for: [what, justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000003f274117f86808d7682bb313fa31a1583c5028aa000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xa20969d592ee6bf0640faa6b4912af4c0f329f10"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000003f274117f86808d7682bb313fa31a1583c5028aa000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, notes]
- id: "delegate-key"
  code: "0xa20969d592ee6bf0640faa6b4912af4c0f329f10"
  is: "empty"
  says: "that account is a plain key"
  for: [what, notes]
- id: "delegate-sent"
  nonce: "0xa20969d592ee6bf0640faa6b4912af4c0f329f10"
  min: 23
  says: "transactions it has sent"
  for: [what, notes]
- id: "owner"
  call: "0x3f274117f86808d7682bb313fa31a1583c5028aa"
  fn: "owner()(address)"
  is: "0x3c1765a07bcde6908b1d6ca5bed6e2ea3667d257"
  says: "the owner, who sets the senders and the delegate"
  for: [what, notes]
- id: "self-token"
  call: "0x3f274117f86808d7682bb313fa31a1583c5028aa"
  fn: "token()(address)"
  is: "0x3f274117f86808d7682bb313fa31a1583c5028aa"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what, notes]
- id: "routes"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b7b3500e083d99ee9e703b82f534cefd1719a202/minter-routes-7526/routes.txt"
  says: "every route read at block 26,740,000: its peer, verifier set, quorum keys and the delegate's keys"
  for: [what, notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0bf6b11ece9071d6a80c462778efcdeb1df52155/message-minters-below-26/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0bf6b11ece9071d6a80c462778efcdeb1df52155/message-minters-below-26/MintersBelow26.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d5ba-ed74-7567-b273-5eba497448bb, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: One route: four verifiers need six keys; the delegate is a plain key that has sent 23 transactions, its setConfig passes and is refused from another."
  claims: "181f51911e71112dffd41847f936b8a8894b3f58ab608f9c1817baa72d9e098e"
related: []
---

## What happens

SWT is a LayerZero token: it mints SWT when a message from Avalanche says so. Its route needs six forged verifier keys; fewer, one forged key of the delegate that sets them, can switch the verifiers first and mint at will.

## Evidence

- [Its code](https://etherscan.io/address/0x3f274117f86808d7682bb313fa31a1583c5028aa#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Avalanche through once four verifiers' quorums sign it: six keys.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/0bf6b11ece9071d6a80c462778efcdeb1df52155/message-minters-below-26/run-1.txt), test keys in the verifiers' place mint 316,724,138 SWT, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

A sender is set for one chain, Avalanche. Its route takes four required verifiers, 0x38027580 (2 signers), 0x589dedbd (2), 0xa4fe5a5b (1) and 0xa59ba433 (1): six keys. Who can change it: 0xa20969d5, a plain account that has sent 23 transactions, is the delegate: one forged key switches the verifiers first. The owner, a Safe 0x3c1765a0 with 3 of 5 owners, could set another delegate but needs three keys.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,584 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x3c1765a07bcde6908b1d6ca5bed6e2ea3667d257
- Sourcify for 0x3f274117f86808d7682bb313fa31a1583c5028aa: verified, name MyOFT
- The route read at block 26,740,000: four required verifiers (2, 2, 1 and 1 keys), six keys; the table lists the delegate's keys.
- value.usd is $0: the contract holds no ETH and no priced token; whose stays empty. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: a pause by the team.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: front and checks corrected for the census's front rule (#7194): six verifier keys on the route, or one forged key of the delegate that can switch the verifiers first.
