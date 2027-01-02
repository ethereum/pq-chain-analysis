---
id: katoftupgradeable-8f051ca7-dvn-mint
format: 2
title: "Forged bridge messages mint KAT without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x8f051ca72a3440d83b18e71c3e59676203ab8f91"
  name: "KATOFTUpgradeable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8f051ca72a3440d83b18e71c3e59676203ab8f91#code
  proxy_of: "0xd5390300c5db71f80d46f0fa9983fc72d4d1e3da"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xeb8f9227f5e6012fd4e0d52461a6cd0226a0275f"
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
  source: "0xd5390300c5db71f80d46f0fa9983fc72d4d1e3da"
  file: "@layerzerolabs/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol"
  line: 94
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x8f051ca72a3440d83b18e71c3e59676203ab8f91"
  fn: "symbol()(string)"
  is: "KAT"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x8f051ca72a3440d83b18e71c3e59676203ab8f91"
  fn: "totalSupply()(uint256)"
  is: 2872007641573000000000000
  says: "the supply here is 2,872,007 KAT"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x8f051ca72a3440d83b18e71c3e59676203ab8f91"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x000000000000000000000000d5390300c5db71f80d46f0fa9983fc72d4d1e3da"
  says: "a sender is set for Base, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x8f051ca72a3440d83b18e71c3e59676203ab8f91", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Base counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000008f051ca72a3440d83b18e71c3e59676203ab8f9100000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000f000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000038654142f5e672ae86a1b21523aafc765e6a1e08000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  says: "a message from Base counts with two required verifiers, and three of 4 optional"
  for: [what, evidence-2, justification]
- id: "quorum-373a6e5c"
  call: "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4"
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
- id: "quorum-38027580"
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-38654142"
  call: "0x38654142f5e672ae86a1b21523aafc765e6a1e08"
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
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x8f051ca72a3440d83b18e71c3e59676203ab8f91"]
  is: "0xd0673f989bc3ba9314d0aaf28bfc84e99b7898cc"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000008f051ca72a3440d83b18e71c3e59676203ab8f91000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000f000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000038654142f5e672ae86a1b21523aafc765e6a1e08000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  from: "0xd0673f989bc3ba9314d0aaf28bfc84e99b7898cc"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000008f051ca72a3440d83b18e71c3e59676203ab8f91000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000f000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000038654142f5e672ae86a1b21523aafc765e6a1e08000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xd0673f989bc3ba9314d0aaf28bfc84e99b7898cc"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0xd0673f989bc3ba9314d0aaf28bfc84e99b7898cc"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "it is a Safe that needs 3 of its 6 owners"
  for: [notes]
- id: "owner"
  call: "0x8f051ca72a3440d83b18e71c3e59676203ab8f91"
  fn: "owner()(address)"
  is: "0xd0673f989bc3ba9314d0aaf28bfc84e99b7898cc"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/77ba8c6f7805cfb1ff14780de4eaeb6c58e1b206/message-minters-below-7/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/77ba8c6f7805cfb1ff14780de4eaeb6c58e1b206/message-minters-below-7/MintersBelow3.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "delegate-owners"
  call: "0xd0673f989bc3ba9314d0aaf28bfc84e99b7898cc"
  fn: "getOwners()(address[])"
  is: ["0x21a2db679b4e9f6183e3143cc7dcfef955b400a6", "0x6f8cc67a7f6c61e4047ac4870583899cc1fbd08a", "0x4a658d678804dd0a4ad0a2c26ad4f4eb2517154b", "0xa697656ac37ee1f59a8a5318f61601b4c208960d", "0x73d8846324b30477ea3ac055589e40f39de497f8", "0xa43901c63f7702c407378e55e0d0eb4064a2ae31"]
  says: "the owners of that Safe"
  for: [notes]
- id: "delegate-owner-1"
  code: "0x21a2db679b4e9f6183e3143cc7dcfef955b400a6"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-2"
  code: "0x6f8cc67a7f6c61e4047ac4870583899cc1fbd08a"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-3"
  code: "0x4a658d678804dd0a4ad0a2c26ad4f4eb2517154b"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-4"
  code: "0xa697656ac37ee1f59a8a5318f61601b4c208960d"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-5"
  code: "0x73d8846324b30477ea3ac055589e40f39de497f8"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-6"
  code: "0xa43901c63f7702c407378e55e0d0eb4064a2ae31"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "home-peer"
  call: "0x8f051ca72a3440d83b18e71c3e59676203ab8f91"
  fn: "peers(uint32)(bytes32)"
  args: [30375]
  is: "0x0000000000000000000000008f051ca72a3440d83b18e71c3e59676203ab8f91"
  says: "the contract on Katana that this one sends to"
  for: [what, notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8853f2d842c7bbb8f53feb86e68f061dbede18a2/minter-homes-3/README.md"
  says: "the contract on Katana locks 134.6 million KAT and pays all of it out on a genuine message from here"
  for: [what, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: KAT: two required and three of four optional verifiers, seven keys; a 3-of-6 Safe can switch them; the run mints the supply again; Katana's contract pays out its lock"
  claims: "46a907b817d517a4b6aa8676efb48301ed0f6f7fd661a68d6a2f718ad72062cf"
related: []
---

## What happens

This contract is the LayerZero bridge of KAT: it mints KAT when a message from Base says so. The message counts once five verifiers have signed it with ECDSA keys. A quantum attacker who recovers seven keys mints KAT at will. Sent home to Katana, they release the 134.6 million KAT locked there.

## Evidence

- [Its code](https://etherscan.io/address/0xd5390300c5db71f80d46f0fa9983fc72d4d1e3da#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Base through once five verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/77ba8c6f7805cfb1ff14780de4eaeb6c58e1b206/message-minters-below-7/run-1.txt), test keys in the verifiers' place mint 2,872,007 KAT, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 94.

Peers are set for 2 chains; the run uses Base. Who can change it: 0xd0673f98, a Safe that needs 3 of 6 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 2,739 bytes
- EIP-1967 implementation slot at block 26,740,000: 0xd5390300c5db71f80d46f0fa9983fc72d4d1e3da
- EIP-1967 admin slot at block 26,740,000: 0xeb8f9227f5e6012fd4e0d52461a6cd0226a0275f
- Sourcify for 0x8f051ca72a3440d83b18e71c3e59676203ab8f91: verified, name TransparentUpgradeableProxy
- Etherscan for 0xd5390300c5db71f80d46f0fa9983fc72d4d1e3da: verified, name KATOFTUpgradeable
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- A shorter way in: three keys of that Safe can name other verifiers at once (switch), and are ECDSA too. That is fewer than the seven keys the verifiers need.
- Where forged KAT can go: its home contract on Katana locks 134.6 million KAT and pays out to whoever sends KAT home. That message is genuine, so no further key is needed (home, read on that chain on 2 January 2027). So a forger takes the originals too, not only new tokens.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added where the forged tokens can go and another way in (#7391).
