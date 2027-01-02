---
id: boomcrossassit-ce7c3b5e-dvn-mint
format: 2
title: "Forged bridge messages mint BOOM without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xce7c3b5e058c196a0eaaa21f8e4bf8c2c07c2935"
  name: "BOOMCrossAssit"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xce7c3b5e058c196a0eaaa21f8e4bf8c2c07c2935#code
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
impact: funds-loss
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0xce7c3b5e058c196a0eaaa21f8e4bf8c2c07c2935"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xce7c3b5e058c196a0eaaa21f8e4bf8c2c07c2935"
  fn: "symbol()(string)"
  is: "BOOM"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xce7c3b5e058c196a0eaaa21f8e4bf8c2c07c2935"
  fn: "totalSupply()(uint256)"
  is: 35391908709000000000000
  says: "the supply here is 35,391 BOOM"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xce7c3b5e058c196a0eaaa21f8e4bf8c2c07c2935"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000ce7c3b5e058c196a0eaaa21f8e4bf8c2c07c2935"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xce7c3b5e058c196a0eaaa21f8e4bf8c2c07c2935", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000ce7c3b5e058c196a0eaaa21f8e4bf8c2c07c29350000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with four required verifiers, no optional one"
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
  args: ["0xce7c3b5e058c196a0eaaa21f8e4bf8c2c07c2935"]
  is: "0xe62226b7a25ea0d0cfe4c0001f473d0556750017"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000ce7c3b5e058c196a0eaaa21f8e4bf8c2c07c2935000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xe62226b7a25ea0d0cfe4c0001f473d0556750017"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000ce7c3b5e058c196a0eaaa21f8e4bf8c2c07c2935000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0xe62226b7a25ea0d0cfe4c0001f473d0556750017"
  is: "empty"
  says: "that account is a plain key"
  for: [what, notes]
- id: "delegate-sent"
  nonce: "0xe62226b7a25ea0d0cfe4c0001f473d0556750017"
  min: 2
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0xce7c3b5e058c196a0eaaa21f8e4bf8c2c07c2935"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8e809afa1e9fe08fabf05bcc14b68134f6ae5072/message-minters-below-24/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8e809afa1e9fe08fabf05bcc14b68134f6ae5072/message-minters-below-24/MintersBelow24.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: run-switch
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b8b12176d532662c8950763748dd767f9fe10742/minter-homes-7507/run.txt"
  says: "the run on a fork: that account names itself the only verifier, and a message it invented mints"
  for: [what, justification, notes]
- id: run-switch-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b8b12176d532662c8950763748dd767f9fe10742/minter-homes-7507/M7507.t.sol"
  says: "the test that made it"
  for: [notes]
- id: home
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b8b12176d532662c8950763748dd767f9fe10742/minter-homes-7507/README.md"
  says: "every route's verifiers, and what the other chains' ends mint or lock"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BOOM: one route, four verifiers, six keys; the plain key 0xe62226b7 may switch them and the run mints with it alone; the owner is the zero address; BNB Chain locks nothing"
  claims: "197a80b0bde87aa7915272d96041aa2b26c546f75c40be7818dc1fedef991312"
related: []
---

## What happens

This contract is the LayerZero bridge of BOOM: it mints BOOM when a message from BNB Chain says so. The message counts once four verifiers have signed it with ECDSA keys. With six keys, or just the plain key 0xe62226b7, which can first switch the verifiers, a quantum attacker mints BOOM at will.

## Evidence

- [Its code](https://etherscan.io/address/0xce7c3b5e058c196a0eaaa21f8e4bf8c2c07c2935#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/8e809afa1e9fe08fabf05bcc14b68134f6ae5072/message-minters-below-24/run-1.txt), test keys in the verifiers' place mint 35,391 BOOM, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

A sender is set for one chain, BNB Chain. Who can change it: 0xe62226b7, a plain account that has sent 2 transactions, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 21,274 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xce7c3b5e058c196a0eaaa21f8e4bf8c2c07c2935: verified, name BOOMCrossAssit
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Every route was read: none asks for fewer than six keys (home). Not run: the other routes.
- Where forged BOOM can go: On BNB Chain the other end mints too and locks none (home).
- Another way in: 0xe62226b7 alone can name other verifiers and have any message mint (switch, run-switch), and is ECDSA too. That is fewer than the six keys the verifiers need.
- The owner is the zero address, so this key alone can act for the app.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the other way in, every route and where the forged tokens can go (#7507).
