---
id: eptcrossassit-3dc8e2d8-dvn-mint
format: 2
title: "Forged bridge messages mint EPT without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x3dc8e2d80b6215a1bccae4d38715c3520581e77c"
  name: "EPTCrossAssit"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3dc8e2d80b6215a1bccae4d38715c3520581e77c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa0ccd5db3da8ece4e447d096999a625cccdde188"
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
  source: "0x3dc8e2d80b6215a1bccae4d38715c3520581e77c"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x3dc8e2d80b6215a1bccae4d38715c3520581e77c"
  fn: "symbol()(string)"
  is: "EPT"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x3dc8e2d80b6215a1bccae4d38715c3520581e77c"
  fn: "totalSupply()(uint256)"
  is: 5128262544001763000000000000
  says: "the supply here is 5,128,262,544 EPT"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x3dc8e2d80b6215a1bccae4d38715c3520581e77c"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x0000000000000000000000003dc8e2d80b6215a1bccae4d38715c3520581e77c"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x3dc8e2d80b6215a1bccae4d38715c3520581e77c", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000003dc8e2d80b6215a1bccae4d38715c3520581e77c0000000000000000000000000000000000000000000000000000000000007596"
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
  args: ["0x3dc8e2d80b6215a1bccae4d38715c3520581e77c"]
  is: "0xa0ccd5db3da8ece4e447d096999a625cccdde188"
  says: "this account may change the verifiers"
  for: [what, justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000003dc8e2d80b6215a1bccae4d38715c3520581e77c000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xa0ccd5db3da8ece4e447d096999a625cccdde188"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000003dc8e2d80b6215a1bccae4d38715c3520581e77c000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, notes]
- id: "delegate-code"
  code: "0xa0ccd5db3da8ece4e447d096999a625cccdde188"
  is: "contract"
  says: "that account is a contract"
  for: [what, notes]
- id: "delegate-threshold"
  call: "0xa0ccd5db3da8ece4e447d096999a625cccdde188"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "it is a Safe that needs 3 of its 5 owners"
  for: [what, notes]
- id: "safe-owners"
  call: "0xa0ccd5db3da8ece4e447d096999a625cccdde188"
  fn: "getOwners()(address[])"
  is: ["0xcfd042c11efdbe39602dd22034c12c38985a7eed", "0x7e8ba8d9f540ab5db361985587caf5adf06f7e02", "0x38cb9a9fa331dbae24780bba45e252a55ea510bf", "0xe8d26234ef40658201e8ca432a6c9e13ba752126", "0x86eb4c983c67ca1fc00e2b394fc15eef39fce273"]
  says: "the Safe's five owners"
  for: [what, notes]
- id: "owner-sent-cfd0"
  nonce: "0xcfd042c11efdbe39602dd22034c12c38985a7eed"
  min: 1
  says: "transactions this owner has sent"
  for: [what, notes]
- id: "owner-sent-7e8b"
  nonce: "0x7e8ba8d9f540ab5db361985587caf5adf06f7e02"
  min: 1
  says: "transactions this owner has sent"
  for: [what, notes]
- id: "owner-sent-38cb"
  nonce: "0x38cb9a9fa331dbae24780bba45e252a55ea510bf"
  min: 1
  says: "transactions this owner has sent"
  for: [what, notes]
- id: "owner-sent-e8d2"
  nonce: "0xe8d26234ef40658201e8ca432a6c9e13ba752126"
  min: 1
  says: "transactions this owner has sent"
  for: [what, notes]
- id: "owner-sent-86eb"
  nonce: "0x86eb4c983c67ca1fc00e2b394fc15eef39fce273"
  min: 1
  says: "transactions this owner has sent"
  for: [what, notes]
- id: "owner"
  call: "0x3dc8e2d80b6215a1bccae4d38715c3520581e77c"
  fn: "owner()(address)"
  is: "0xa0ccd5db3da8ece4e447d096999a625cccdde188"
  says: "the owner, who sets the senders and the delegate"
  for: [what, notes]
- id: "self-token"
  call: "0x3dc8e2d80b6215a1bccae4d38715c3520581e77c"
  fn: "token()(address)"
  is: "0x3dc8e2d80b6215a1bccae4d38715c3520581e77c"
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
  note: "tools/verify_card.py, another model, from --prepare: One route: four required verifiers need six keys; the 3-of-5 Safe's setConfig passes from the Safe and is refused from another, and all five owners have sent transactions."
  claims: "15f10bc1014a4dff0010e0eddaed1f32c64a42ec505567289e05c032b8740250"
related: []
---

## What happens

EPT is a LayerZero token: it mints EPT when a message from BNB Chain says so. Its route needs six forged verifier keys; fewer, three keys of the Safe that sets them, can switch the verifiers first and mint at will.

## Evidence

- [Its code](https://etherscan.io/address/0x3dc8e2d80b6215a1bccae4d38715c3520581e77c#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once four verifiers' quorums sign it: six keys.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/0bf6b11ece9071d6a80c462778efcdeb1df52155/message-minters-below-26/run-1.txt), test keys in the verifiers' place mint 5,128,262,544 EPT, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

A sender is set for one chain, BNB Chain. Its route takes four required verifiers, 0x38027580 (2 signers), 0x589dedbd (2), 0xa4fe5a5b (1) and 0xa59ba433 (1): six keys. Who can change it: 0xa0ccd5db, a Safe that needs 3 of 5 owners; three keys switch the verifiers first, and the endpoint's setConfig call passes from the Safe and is refused from another account.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 21,274 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xa0ccd5db3da8ece4e447d096999a625cccdde188
- Sourcify for 0x3dc8e2d80b6215a1bccae4d38715c3520581e77c: verified, name EPTCrossAssit
- The route read at block 26,740,000: four required verifiers (2, 2, 1 and 1 keys), six keys; the table lists the delegate's keys.
- Weakest path: the Safe needs 3 of its 5 owners; all five have sent transactions (nonces 1, 1, 2, 2 and 13).
- value.usd is $0: the contract holds no ETH and no priced token; whose stays empty. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: a pause by the team.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: front and checks corrected for the census's front rule (#7194): six verifier keys on the route, or three keys of the Safe that can switch the verifiers first.
