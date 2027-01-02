---
id: deadtoken-f0197f10-dvn-mint
format: 2
title: "Forged bridge messages mint DEAD without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xf0197f10ea542a67914ecc0ec5304dc9df1faf6f"
  name: "DeadToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf0197f10ea542a67914ecc0ec5304dc9df1faf6f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x6f8b4f05434df0f1af51f3e27a34b36dc8fbbac3"
value:
  usd: 3
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0xf0197f10ea542a67914ecc0ec5304dc9df1faf6f"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xf0197f10ea542a67914ecc0ec5304dc9df1faf6f"
  fn: "symbol()(string)"
  is: "DEAD"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xf0197f10ea542a67914ecc0ec5304dc9df1faf6f"
  fn: "totalSupply()(uint256)"
  is: 1107814631438000000000000
  says: "the supply here is 1,107,814 DEAD"
  for: [evidence-3, notes]
- id: "peer-scroll"
  call: "0xf0197f10ea542a67914ecc0ec5304dc9df1faf6f"
  fn: "peers(uint32)(bytes32)"
  args: [30214]
  is: "0x000000000000000000000000f0197f10ea542a67914ecc0ec5304dc9df1faf6f"
  says: "a sender is set for Scroll, so its messages are accepted"
  for: [what, notes]
- id: "peer-megaeth"
  call: "0xf0197f10ea542a67914ecc0ec5304dc9df1faf6f"
  fn: "peers(uint32)(bytes32)"
  args: [30398]
  is: "0x000000000000000000000000f0197f10ea542a67914ecc0ec5304dc9df1faf6f"
  says: "a sender is set for MegaETH, so its messages are accepted"
  for: [what, notes]
- id: "peer"
  call: "0xf0197f10ea542a67914ecc0ec5304dc9df1faf6f"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000f0197f10ea542a67914ecc0ec5304dc9df1faf6f"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [notes]
- id: "peer-arbitrum"
  call: "0xf0197f10ea542a67914ecc0ec5304dc9df1faf6f"
  fn: "peers(uint32)(bytes32)"
  args: [30110]
  is: "0x000000000000000000000000f0197f10ea542a67914ecc0ec5304dc9df1faf6f"
  says: "a sender is set for Arbitrum, so its messages are accepted"
  for: [notes]
- id: "peer-optimism"
  call: "0xf0197f10ea542a67914ecc0ec5304dc9df1faf6f"
  fn: "peers(uint32)(bytes32)"
  args: [30111]
  is: "0x000000000000000000000000f0197f10ea542a67914ecc0ec5304dc9df1faf6f"
  says: "a sender is set for Optimism, so its messages are accepted"
  for: [notes]
- id: "peer-base"
  call: "0xf0197f10ea542a67914ecc0ec5304dc9df1faf6f"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x000000000000000000000000f0197f10ea542a67914ecc0ec5304dc9df1faf6f"
  says: "a sender is set for Base, so its messages are accepted"
  for: [notes]
- id: "library-scroll"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xf0197f10ea542a67914ecc0ec5304dc9df1faf6f", 30214]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Scroll counts"
  for: [evidence-2, notes]
- id: "library-megaeth"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xf0197f10ea542a67914ecc0ec5304dc9df1faf6f", 30398]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from MegaETH counts"
  for: [evidence-2, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xf0197f10ea542a67914ecc0ec5304dc9df1faf6f", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [notes]
- id: "library-arbitrum"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xf0197f10ea542a67914ecc0ec5304dc9df1faf6f", 30110]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Arbitrum counts"
  for: [notes]
- id: "library-optimism"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xf0197f10ea542a67914ecc0ec5304dc9df1faf6f", 30111]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Optimism counts"
  for: [notes]
- id: "library-base"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xf0197f10ea542a67914ecc0ec5304dc9df1faf6f", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Base counts"
  for: [notes]
- id: "verifiers-scroll"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000f0197f10ea542a67914ecc0ec5304dc9df1faf6f0000000000000000000000000000000000000000000000000000000000007606"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Scroll counts with 2 required verifiers, no optional one"
  for: [what, evidence-2, justification, notes]
- id: "verifiers-megaeth"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000f0197f10ea542a67914ecc0ec5304dc9df1faf6f00000000000000000000000000000000000000000000000000000000000076be"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from MegaETH counts with 2 required verifiers, no optional one"
  for: [what, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000f0197f10ea542a67914ecc0ec5304dc9df1faf6f0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with 4 required verifiers, no optional one"
  for: [what, notes]
- id: "verifiers-arbitrum"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000f0197f10ea542a67914ecc0ec5304dc9df1faf6f000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Arbitrum counts with 4 required verifiers, no optional one"
  for: [what, notes]
- id: "verifiers-optimism"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000f0197f10ea542a67914ecc0ec5304dc9df1faf6f000000000000000000000000000000000000000000000000000000000000759f"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Optimism counts with 4 required verifiers, no optional one"
  for: [what, notes]
- id: "verifiers-base"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000f0197f10ea542a67914ecc0ec5304dc9df1faf6f00000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Base counts with 4 required verifiers, no optional one"
  for: [what, notes]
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
  args: ["0xf0197f10ea542a67914ecc0ec5304dc9df1faf6f"]
  is: "0x3bdbb84b90abaf52814aab54b9622408f2dca483"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000f0197f10ea542a67914ecc0ec5304dc9df1faf6f000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x3bdbb84b90abaf52814aab54b9622408f2dca483"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000f0197f10ea542a67914ecc0ec5304dc9df1faf6f000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, evidence-2, notes]
- id: "delegate-key"
  code: "0x3bdbb84b90abaf52814aab54b9622408f2dca483"
  is: "empty"
  says: "that account is a plain key"
  for: [what, evidence-2, notes]
- id: "delegate-sent"
  nonce: "0x3bdbb84b90abaf52814aab54b9622408f2dca483"
  min: 89
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0xf0197f10ea542a67914ecc0ec5304dc9df1faf6f"
  fn: "owner()(address)"
  is: "0x6f8b4f05434df0f1af51f3e27a34b36dc8fbbac3"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt"
  says: "the run on a fork for BNB Chain: minted with test keys, and refused with one verifier missing"
  for: [evidence-3, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/MintersBelow11.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "owner-key"
  code: "0x6f8b4f05434df0f1af51f3e27a34b36dc8fbbac3"
  is: "empty"
  says: "the owner is a plain key"
  for: [notes]
- id: "owner-sent"
  nonce: "0x6f8b4f05434df0f1af51f3e27a34b36dc8fbbac3"
  min: 430
  says: "transactions the owner has sent"
  for: [notes]
- id: "cap-rule"
  source: "0xf0197f10ea542a67914ecc0ec5304dc9df1faf6f"
  file: "Dead.sol"
  line: 546
  has: "if (totalSupply() + amount > SUPPLY_CAP) revert MintExceedsCap();"
  says: "the supply cap is checked in the tier mint, not in the bridge credit"
  for: [notes]
- id: "drop-1"
  tx: "0x1db4f6119cf99ebf0111a888bacce7986ca1d58a27047964193c5e6d82751d1e"
  says: "a LayerZero Executor call that delivered 0.001 ETH to this contract"
  for: [whose, notes]
- id: "drop-2"
  tx: "0xf46c66e8483dbe6188d2b124a17609191ea3908c2ae9667ea31457d263dc2eae"
  says: "a second Executor call that delivered 0.001 ETH to this contract"
  for: [whose, notes]
- id: "home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/d01a8ffd56b17bedf1bb54ef3d8485d392e35589/minter-homes-7411/README.md"
  says: "every other end is the token itself and mints; Optimism holds 1 DEAD of its own, nothing locked"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d444-df43-7447-9ae5-19ef0bb62391, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Scroll or MegaETH need two verifier keys, or one forged key of the delegate 0x3bdbb84b, a plain key, which can switch the verifiers first; mint has no cap; forged DEAD has no paying home."
  claims: "17a54522c5349644a5f69ffb0468d4e8c958a5ff345ea7048bb353929615845a"
related: []
---

## What happens

This contract mints DEAD when a message from Scroll or MegaETH says so. Two forged verifier keys on the route from either are enough, or one forged key of the delegate 0x3bdbb84b, a plain key, which can switch the verifiers first. Either way a quantum attacker mints DEAD at will.

## Evidence

- [Its code](https://etherscan.io/address/0xf0197f10ea542a67914ecc0ec5304dc9df1faf6f#code) mints whatever amount a delivered message states.
- [One plain key](https://etherscan.io/address/0x3bdbb84b90abaf52814aab54b9622408f2dca483) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Scroll or MegaETH through once two verifiers have signed it; a message from BNB Chain needs four.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt) on the BNB Chain route, test keys in the verifiers' place mint 1,107,814 DEAD, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 6 chains; the run uses BNB Chain. From Scroll or MegaETH two verifiers must sign, three keys in all; from BNB Chain, Arbitrum, Optimism or Base four must sign, six keys. Who can change it: 0x3bdbb84b, a plain account, sets the verifiers; its owner 0x6f8b4f05, another plain account, sets senders and delegate.

A shorter way in: the account's own key can name other verifiers at once (switch). That is fewer than the three keys the verifiers need.

The bridge mint is the library's `_credit` (OFT.sol line 85), which DeadToken does not override; no cap, pause or rate limit. Its supply cap is checked only in its tier mint (cap-rule).

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 22,358 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x6f8b4f05434df0f1af51f3e27a34b36dc8fbbac3
- Sourcify for 0xf0197f10ea542a67914ecc0ec5304dc9df1faf6f: verified, name DeadToken
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $3
- `value.usd` is what the contract holds; the run minted the supply again, not measured.
- Refused in the run: the same message with one verifier missing.
- Routes read at block 26,740,000: Scroll and MegaETH need two verifiers (three keys); BNB Chain, Arbitrum, Optimism and Base four (six).
- Fewest keys: three, through Scroll or MegaETH (verifiers-scroll, quorum-589dedbd, quorum-a59ba433); the delegate 0x3bdbb84b needs one key, fewer than that (delegate, switch).
- Whose money: the 0.002 ETH came in two 0.001 ETH native drops LayerZero's Executor delivered from messages sent on Scroll (drop-1, drop-2); neither the owner nor the team paid it. It is read as the senders'.
- Guards: no cap, pause or rate limit on the bridge mint; the supply cap is only in the tier mint (cap-rule).
- Where forged DEAD can go: nowhere that pays out something else; every other end is the token itself and mints (home).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the actors behind the delegate and owner, the mint guards and where forged DEAD can go (#7428).
- 2027-01-02: every open route read; the card now names Scroll and MegaETH, whose two verifiers need three keys, the fewest (#7428).
- 2027-01-02: the front counts the fewest forged keys by either path: the weakest route, or switching the verifiers first (#7194).
