---
id: empyreal-39d5313c-dvn-mint
format: 2
title: "Forged bridge messages mint EMP without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x39d5313c3750140e5042887413ba8aa6145a9bd2"
  name: "Empyreal"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x39d5313c3750140e5042887413ba8aa6145a9bd2#code
  proxy_of: "0xc75d9e8a7c11687dff42973b9df8d58db08c5455"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x5a385feafbaa551044272bfd955a6eae30aa8325"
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
  source: "0xc75d9e8a7c11687dff42973b9df8d58db08c5455"
  file: "contracts/Empyreal.sol"
  line: 84
  has: '_mint(_toAddress, _amount);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: symbol
  call: "0x39d5313c3750140e5042887413ba8aa6145a9bd2"
  fn: "symbol()(string)"
  is: "EMP"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x39d5313c3750140e5042887413ba8aa6145a9bd2"
  fn: "totalSupply()(uint256)"
  is: 261708521211544544819899
  says: "the supply here is 261,708 EMP"
  for: [evidence-3, notes]
- id: remote
  call: "0x39d5313c3750140e5042887413ba8aa6145a9bd2"
  fn: "trustedRemoteLookup(uint16)(bytes)"
  args: [184]
  is: "0x39d5313c3750140e5042887413ba8aa6145a9bd239d5313c3750140e5042887413ba8aa6145a9bd2"
  says: "a sender is trusted on Base, LayerZero v1 chain 184, so its messages are accepted"
  for: [what, notes]
- id: version
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveVersion(address)(uint16)"
  args: ["0x39d5313c3750140e5042887413ba8aa6145a9bd2"]
  is: 5
  says: "the token takes messages through library version 5 of LayerZero's first endpoint"
  for: [notes]
- id: library
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveLibraryAddress(address)(address)"
  args: ["0x39d5313c3750140e5042887413ba8aa6145a9bd2"]
  is: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  says: "that library, ReceiveUln301, which counts a message once the verifiers in its settings have signed it"
  for: [evidence-2, notes]
- id: verifiers
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x43ea4fa900000000000000000000000039d5313c3750140e5042887413ba8aa6145a9bd200000000000000000000000000000000000000000000000000000000000000b8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Base counts with four required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: quorum-38027580
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-a4fe5a5b
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-a59ba433
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: owner
  call: "0x39d5313c3750140e5042887413ba8aa6145a9bd2"
  fn: "owner()(address)"
  is: "0xf548a58db6d86d466acd00fc0f6de3b39ea129d7"
  says: "the owner, who may change the verifiers"
  for: [justification, action]
- id: switch
  call: "0x39d5313c3750140e5042887413ba8aa6145a9bd2"
  data: "0xcbed8b9c000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000b80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xf548a58db6d86d466acd00fc0f6de3b39ea129d7"
  is: "0x"
  says: "called by the owner, the token sets a list of verifiers for this route"
  for: [justification, action]
- id: switch-other
  call: "0x39d5313c3750140e5042887413ba8aa6145a9bd2"
  data: "0xcbed8b9c000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000b80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: owner-key
  code: "0xf548a58db6d86d466acd00fc0f6de3b39ea129d7"
  is: "delegation"
  target: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  says: "the owner is a key that has delegated its account to code; it still signs as itself"
  for: [notes]
- id: owner-sent
  nonce: "0xf548a58db6d86d466acd00fc0f6de3b39ea129d7"
  min: 1091
  says: "transactions it has sent"
  for: [notes]
- id: run
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/39e1ec36e6932f01d7f731b0d0567f3765bf0521/message-minters-below/run-2.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/39e1ec36e6932f01d7f731b0d0567f3765bf0521/message-minters-below/MintersBelowV1.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: not-paused
  call: "0x39d5313c3750140e5042887413ba8aa6145a9bd2"
  fn: "paused()(bool)"
  is: false
  says: "EMP is not paused, so its mint runs"
  for: [what, notes]
- id: pause-guard
  source: "0xc75d9e8a7c11687dff42973b9df8d58db08c5455"
  file: "contracts/Empyreal.sol"
  lines: [51, 52]
  has: 'require(!paused(), "Empyreal: token transfer while paused");'
  says: "while EMP is paused, every transfer and mint stops unless the owner sends the transaction"
  for: [what, notes]
sources:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The pause guard is now read: paused() false and Empyreal.sol 51-52 stop mints unless the owner sends the tx (a relayer's delivery isn't); the owner is a live key (nonce 1,091); MEDIUM holds."
  claims: "1a77bc0b2f49cbdf2f160b4f8e699cabeff0005c90ef705d872394e9ce09050c"
related: [dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a4fe5a5b-dvn-ecdsa-signers, dvn-a4fe5a5b-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

EMP is a token on LayerZero's first endpoint: it mints EMP when a message from Base says so. The message counts once four verifiers have signed it with ECDSA keys. A quantum attacker who recovers six keys can double the supply with one message, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0x39d5313c3750140e5042887413ba8aa6145a9bd2#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc#readContract) lets a message from Base through once four verifiers have signed it.
- In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/39e1ec36e6932f01d7f731b0d0567f3765bf0521/message-minters-below/run-2.txt), test keys in the verifiers' place mint 261,708 EMP. Before, the supply was 261,708.

## Reviewer notes

### Mechanism

LayerZero's first endpoint takes this token's messages through ReceiveUln301 (version 5). That library counts a packet once the verifiers in the token's settings have signed its header and payload; the route's executor then delivers it, and the token checks the sender it trusts for that chain and mints at Empyreal.sol line 84. On the route run, Base, that takes four required verifiers, no optional one: 0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433. Together they need six keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0xf548a58d, a key whose account delegates to code, owns the token and sets its verifiers. It has sent 1,091 transactions.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 1,382 bytes
- EIP-1967 implementation slot at block 26,738,500: 0xc75d9e8a7c11687dff42973b9df8d58db08c5455
- EIP-1967 admin slot at block 26,738,500: 0x5a385feafbaa551044272bfd955a6eae30aa8325
- Sourcify for 0x39d5313c3750140e5042887413ba8aa6145a9bd2: verified, name TransparentUpgradeableProxy
- Sourcify for 0xc75d9e8a7c11687dff42973b9df8d58db08c5455: verified, name Empyreal
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 261,708 EMP; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- EMP's `_update` refuses every transfer and mint while the token is paused, unless the transaction comes from its owner; it is not paused at the block, so a delivered message mints.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2026-12-30: pause guard and the census reader's points of #6707 checked and added (#6695).
