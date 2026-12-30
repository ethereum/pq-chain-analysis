---
id: avalonmintable-5c8d0c48-dvn-mint
format: 2
title: "Forged bridge messages mint AVL without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x5c8d0c48810fd37a0a824d074ee290e64f7a8fa2"
  name: "AvalonMintable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5c8d0c48810fd37a0a824d074ee290e64f7a8fa2#code
  proxy_of: "0x3228995749610bea00b59c44f8d1df21c14027f1"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x1792f73b586f3e931b51826195ff015a23c86009"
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
  source: "0x3228995749610bea00b59c44f8d1df21c14027f1"
  file: "@layerzerolabs/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol"
  line: 94
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0x5c8d0c48810fd37a0a824d074ee290e64f7a8fa2"
  fn: "token()(address)"
  is: "0x5c8d0c48810fd37a0a824d074ee290e64f7a8fa2"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0x5c8d0c48810fd37a0a824d074ee290e64f7a8fa2"
  fn: "symbol()(string)"
  is: "AVL"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x5c8d0c48810fd37a0a824d074ee290e64f7a8fa2"
  fn: "totalSupply()(uint256)"
  is: 293595855443911000000000000
  says: "the supply here is 293,595,855 AVL"
  for: [evidence-3, notes]
- id: peer
  call: "0x5c8d0c48810fd37a0a824d074ee290e64f7a8fa2"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x0000000000000000000000009beee89723ceec27d7c2834bec6834208ffdc202"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x5c8d0c48810fd37a0a824d074ee290e64f7a8fa2", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000005c8d0c48810fd37a0a824d074ee290e64f7a8fa20000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with three required verifiers, no optional one"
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
- id: quorum-a59ba433
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x5c8d0c48810fd37a0a824d074ee290e64f7a8fa2"]
  is: "0xba7468d7accd1bb2e346a003ab1713c3d8c4da6d"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000005c8d0c48810fd37a0a824d074ee290e64f7a8fa2000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xba7468d7accd1bb2e346a003ab1713c3d8c4da6d"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000005c8d0c48810fd37a0a824d074ee290e64f7a8fa2000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: safe
  call: "0xba7468d7accd1bb2e346a003ab1713c3d8c4da6d"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "that account is a Safe that needs four of its owners"
  for: [notes]
- id: safe-owners
  call: "0xba7468d7accd1bb2e346a003ab1713c3d8c4da6d"
  fn: "getOwners()(address[])"
  is: ["0x3b47b6a52e2c5bd4ca23ef7295af7c435e63fc92", "0xcf7bd440e2dca3e71d9777ad911ccb997e1ac260", "0x8d7ee51ec16a0f95c7f241582de8cffb9a4c2293", "0xd955f0c167adbf7d553fc4d59a964a1b115cc093", "0x2557ac54165134d7efd5ab94b750e9e04147beb1"]
  says: "the Safe's 5 owners"
  for: [notes]
- id: safe-used
  call: "0xba7468d7accd1bb2e346a003ab1713c3d8c4da6d"
  fn: "nonce()(uint256)"
  is: 67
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
  claims: "190b4c3d2673cb9d7fdd830b388058627cdf6a5d81f28658f87633daecb0813c"
related: [dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

AVL is a LayerZero token: it mints AVL when a message from BNB Chain says so. The message counts once three verifiers have signed it with ECDSA keys. A quantum attacker who recovers five keys can double the supply with one message, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0x3228995749610bea00b59c44f8d1df21c14027f1#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt), test keys in the verifiers' place mint 293,595,855 AVL. Before, the supply was 293,595,855.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 94. On the route run, BNB Chain, that takes three required verifiers, no optional one: 0x38027580, 0x589dedbd, 0xa59ba433. Together they need five keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0xba7468d7, a Safe that needs four of five owners, sets the verifiers. The Safe has sent 67 transactions.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 2,739 bytes
- EIP-1967 implementation slot at block 26,738,500: 0x3228995749610bea00b59c44f8d1df21c14027f1
- EIP-1967 admin slot at block 26,738,500: 0x1792f73b586f3e931b51826195ff015a23c86009
- Sourcify for 0x5c8d0c48810fd37a0a824d074ee290e64f7a8fa2: verified, name TransparentUpgradeableProxy
- Sourcify for 0x3228995749610bea00b59c44f8d1df21c14027f1: verified, name AvalonMintable
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 293,595,855 AVL; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found by listing every contract that mints on a message from another chain (#209); judgment, checks and runs written.
- 2026-12-30: #6579: confirmed by a second reader (not the finder): every fact and check re-read at the block; MEDIUM stands. The sentence on the other routes was dropped: no check reads them.
