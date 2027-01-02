---
id: river-da7ad9de-dvn-mint
format: 2
title: "Forged bridge messages mint RIVER without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xda7ad9dea9397cffddae2f8a052b82f1484252b3"
  name: "River"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xda7ad9dea9397cffddae2f8a052b82f1484252b3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe7fb85455158bbd3a9f024105852341a0cdde019"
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
  source: "0xda7ad9dea9397cffddae2f8a052b82f1484252b3"
  file: "node_modules/@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0xda7ad9dea9397cffddae2f8a052b82f1484252b3"
  fn: "token()(address)"
  is: "0xda7ad9dea9397cffddae2f8a052b82f1484252b3"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0xda7ad9dea9397cffddae2f8a052b82f1484252b3"
  fn: "symbol()(string)"
  is: "RIVER"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0xda7ad9dea9397cffddae2f8a052b82f1484252b3"
  fn: "totalSupply()(uint256)"
  is: 54487597605315000000000000
  says: "the supply here is 54,487,598 RIVER"
  for: [evidence-3, notes]
- id: peer
  call: "0xda7ad9dea9397cffddae2f8a052b82f1484252b3"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000da7ad9dea9397cffddae2f8a052b82f1484252b3"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xda7ad9dea9397cffddae2f8a052b82f1484252b3", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000da7ad9dea9397cffddae2f8a052b82f1484252b30000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000007000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000003b0531eb02ab4ad72e7a531180beef9493a00dd2000000000000000000000000771d10d0c86e26ea8d3b778ad4d31b30533b9cbf0000000000000000000000008fafae7dd957044088b3d0f67359c327c6200d18000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d8000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  says: "a message from BNB Chain counts with two required verifiers and one of seven optional ones"
  for: [what, evidence-2, justification]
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
- id: quorum-38027580
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xda7ad9dea9397cffddae2f8a052b82f1484252b3"]
  is: "0xe7fb85455158bbd3a9f024105852341a0cdde019"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000da7ad9dea9397cffddae2f8a052b82f1484252b3000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000002400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000007000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000003b0531eb02ab4ad72e7a531180beef9493a00dd2000000000000000000000000771d10d0c86e26ea8d3b778ad4d31b30533b9cbf0000000000000000000000008fafae7dd957044088b3d0f67359c327c6200d18000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d8000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  from: "0xe7fb85455158bbd3a9f024105852341a0cdde019"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000da7ad9dea9397cffddae2f8a052b82f1484252b3000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000002400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000007000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000003b0531eb02ab4ad72e7a531180beef9493a00dd2000000000000000000000000771d10d0c86e26ea8d3b778ad4d31b30533b9cbf0000000000000000000000008fafae7dd957044088b3d0f67359c327c6200d18000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d8000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: safe
  call: "0xe7fb85455158bbd3a9f024105852341a0cdde019"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "that account is a Safe that needs three of its owners"
  for: [what, notes]
- id: safe-owners
  call: "0xe7fb85455158bbd3a9f024105852341a0cdde019"
  fn: "getOwners()(address[])"
  is: ["0xe290cb0116505e405f34255102c2e19f74c65697", "0x40536313fea17363d1185de09e98b000e11aced1", "0x71adbae5ad337365f8b029d7b684d9d92db9126b", "0xb03f417e7fc4cef1bb51b84c755ca0a9e43342f4"]
  says: "the Safe's 4 owners"
  for: [what, notes]
- id: safe-used
  call: "0xe7fb85455158bbd3a9f024105852341a0cdde019"
  fn: "nonce()(uint256)"
  is: 14
  says: "transactions the Safe has sent"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/Minters.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: peer-base
  call: "0xda7ad9dea9397cffddae2f8a052b82f1484252b3"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x000000000000000000000000da7ad9dea9397cffddae2f8a052b82f1484252b3"
  says: "a sender is set for Base, so its messages are accepted"
  for: [what, notes]
- id: verifiers-base
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000da7ad9dea9397cffddae2f8a052b82f1484252b300000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000008fafae7dd957044088b3d0f67359c327c6200d18000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d8000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  says: "a message from Base counts with two required verifiers and one of five others"
  for: [what, justification, notes]
- id: quorum-a4fe5a5b
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: run-cheapest
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8c1f22ae751d86166068635b6cedc345aec0e020/minter-routes/keys.txt"
  says: "the run on a fork with the fewest keys: four mint, and one verifier short is refused"
  for: [what, justification, notes]
- id: run-cheapest-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8c1f22ae751d86166068635b6cedc345aec0e020/minter-routes/Cheapest.t.sol"
  says: "the test that made it"
  for: [notes]
- id: routes
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8c1f22ae751d86166068635b6cedc345aec0e020/minter-routes/routes.txt"
  says: "every LayerZero route into it at the block, with its verifiers and the keys each needs"
  for: [what, notes]
- id: delegate-owner-1
  code: "0xe290cb0116505e405f34255102c2e19f74c65697"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: delegate-owner-2
  code: "0x40536313fea17363d1185de09e98b000e11aced1"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: delegate-owner-3
  code: "0x71adbae5ad337365f8b029d7b684d9d92db9126b"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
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
  claims: "ce22cbe4bf3f387ea18b83a1c743c982c77059aa0870fdb67aafad20133e713a"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Base route: 2 required + 1 optional = 3 verifiers, 4 keys; BNB and Hyperliquid also 4, Sui 5. Fork run mints with 4, refused one short. Safe is 3 of 4 owners, all plain."
  claims: "756558550fe97dc80df742ccd329b24b1497caffac6e1987aefdf5c8df07d606"
related: [dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

RIVER is minted on LayerZero messages from other chains. One from Base counts once three verifiers sign it with ECDSA keys; no other route needs fewer. With four of those keys, or three of the Safe that can first switch the verifiers, a quantum attacker mints RIVER at will.

## Evidence

- [Its code](https://etherscan.io/address/0xda7ad9dea9397cffddae2f8a052b82f1484252b3#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt), test keys in the verifiers' place mint 54,487,598 RIVER. Before, the supply was 54,487,598.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85. On the route run, BNB Chain, that takes two required verifiers and one of seven optional ones: 0x589dedbd, 0xa59ba433, 0x38027580. Together they need five keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0xe7fb8545, a Safe that needs three of four owners, sets the verifiers. The Safe has sent 14 transactions.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 13,084 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0xe7fb85455158bbd3a9f024105852341a0cdde019
- Sourcify for 0xda7ad9dea9397cffddae2f8a052b82f1484252b3: verified, name River
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 54,487,598 RIVER; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: a pause by the team.
- Fewest keys: four, through Base, with 0x589dedbd, 0xa59ba433, 0xa4fe5a5b (run-cheapest). The account that can switch the verifiers needs three, fewer than that (switch).

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found by listing every contract that mints on a message from another chain (#209); judgment, checks and runs written.
- 2026-12-30: #6579: confirmed by a second reader (not the finder): every fact and check re-read at the block; MEDIUM stands. The sentence on the other routes was dropped: no check reads them.
- 2027-01-02: the front counts the fewest forged keys by either path: the weakest route, or switching the verifiers first (#7194).
