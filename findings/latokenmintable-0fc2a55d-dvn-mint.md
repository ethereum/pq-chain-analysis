---
id: latokenmintable-0fc2a55d-dvn-mint
format: 2
title: "Forged bridge messages mint LA without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x0fc2a55d5bd13033f1ee0cdd11f60f7efe66f467"
  name: "LATokenMintable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0fc2a55d5bd13033f1ee0cdd11f60f7efe66f467#code
  proxy_of: "0xeb26a99e65b5905f0d65d019ac6616443dc0611c"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x3ae7f48024d50f6d3903fccc73733f386a590c1c"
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
  source: "0xeb26a99e65b5905f0d65d019ac6616443dc0611c"
  file: "vendor/layerzero/oft-evm-upgradeable/contracts/oft/OFTCustomUpgradeable.sol"
  line: 91
  has: '_oftMint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0x0fc2a55d5bd13033f1ee0cdd11f60f7efe66f467"
  fn: "token()(address)"
  is: "0x0fc2a55d5bd13033f1ee0cdd11f60f7efe66f467"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0x0fc2a55d5bd13033f1ee0cdd11f60f7efe66f467"
  fn: "symbol()(string)"
  is: "LA"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x0fc2a55d5bd13033f1ee0cdd11f60f7efe66f467"
  fn: "totalSupply()(uint256)"
  is: 995969437140929000000000000
  says: "the supply here is 995,969,437 LA"
  for: [evidence-3, notes]
- id: peer
  call: "0x0fc2a55d5bd13033f1ee0cdd11f60f7efe66f467"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0xd68ee7ebdcd0a42955814a4f689434ff4ee42f1b035507e99e80ea2d59eb8f07"
  says: "a sender is set for Solana, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x0fc2a55d5bd13033f1ee0cdd11f60f7efe66f467", 30168]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Solana counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000000fc2a55d5bd13033f1ee0cdd11f60f7efe66f46700000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e30"
  says: "a message from Solana counts with three required verifiers and two of three optional ones"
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
- id: quorum-d56e4eab
  call: "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-06559ee3
  call: "0x06559ee34d85a88317bf0bfe307444116c631b67"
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
  args: ["0x0fc2a55d5bd13033f1ee0cdd11f60f7efe66f467"]
  is: "0x2336af8d44d7ef6f72e37f28c9d5bb9a926a1cf6"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000000fc2a55d5bd13033f1ee0cdd11f60f7efe66f467000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e30"
  from: "0x2336af8d44d7ef6f72e37f28c9d5bb9a926a1cf6"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000000fc2a55d5bd13033f1ee0cdd11f60f7efe66f467000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e30"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: safe
  call: "0x2336af8d44d7ef6f72e37f28c9d5bb9a926a1cf6"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "that account is a Safe that needs two of its owners"
  for: [what, notes]
- id: safe-owners
  call: "0x2336af8d44d7ef6f72e37f28c9d5bb9a926a1cf6"
  fn: "getOwners()(address[])"
  is: ["0x7469d4fbca1ed8a7f35b5b858e5784c268363a01", "0x40732f05338127789651bfca9a8b27e6eca33729", "0xe4348d6d98bb720b1e50f8af52479226cd54d3c2", "0x2ae1ef741adf6e72eca8df416adbf8c5a218f680"]
  says: "the Safe's 4 owners"
  for: [what, notes]
- id: safe-used
  call: "0x2336af8d44d7ef6f72e37f28c9d5bb9a926a1cf6"
  fn: "nonce()(uint256)"
  is: 87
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
- id: quorum-3a4636e9
  call: "0x3a4636e9ab975d28d3af808b4e1c9fd936374e30"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: run-cheapest
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8c1f22ae751d86166068635b6cedc345aec0e020/minter-routes/keys.txt"
  says: "the run on a fork with the fewest keys: seven mint, and one verifier short is refused"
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
  code: "0x7469d4fbca1ed8a7f35b5b858e5784c268363a01"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: delegate-owner-2
  code: "0x40732f05338127789651bfca9a8b27e6eca33729"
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
  claims: "e5c7cbbc722ee44279b962145c0e8dd293149a0a413e25e7b3fff5c61cb9d26a"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 6 inbound routes re-read: Solana 7 keys is the minimum (others 12); delegate = owner Safe 2-of-4, two plain keys, switch works, stranger refused. Run: 7 mint, one short refused."
  claims: "f8eadbee208c2e941739631205c2fb68daaaf2c3a1cd3eb8da4f2067406e8a0c"
related: [dvn-06559ee3-dvn-ecdsa-signers, dvn-06559ee3-rotate-signer-before-migrating, dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

LA is minted on LayerZero messages from other chains. One from Solana counts once five verifiers sign it with ECDSA keys; no other route needs fewer. With seven of those keys, or two of the Safe that can first switch the verifiers, a quantum attacker mints LA at will, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0xeb26a99e65b5905f0d65d019ac6616443dc0611c#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Solana through once five verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt), test keys in the verifiers' place mint 995,969,437 LA. Before, the supply was 995,969,437.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTCustomUpgradeable.sol line 91. On the route run, Solana, that takes three required verifiers and two of three optional ones: 0x589dedbd, 0xa59ba433, 0xd56e4eab, 0x06559ee3, 0x38027580. Together they need eight keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0x2336af8d, a Safe that needs two of four owners, sets the verifiers. The Safe has sent 87 transactions.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 1,490 bytes
- EIP-1967 implementation slot at block 26,738,500: 0xeb26a99e65b5905f0d65d019ac6616443dc0611c
- EIP-1967 admin slot at block 26,738,500: 0x3ae7f48024d50f6d3903fccc73733f386a590c1c
- Sourcify for 0x0fc2a55d5bd13033f1ee0cdd11f60f7efe66f467: verified, name TransparentUpgradeableProxy
- Sourcify for 0xeb26a99e65b5905f0d65d019ac6616443dc0611c: verified, name LATokenMintable
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 995,969,437 LA; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: a pause by the team.
- Fewest keys: seven, through Solana, with 0x589dedbd, 0xa59ba433, 0xd56e4eab, 0x06559ee3, 0x3a4636e9 (run-cheapest). The account that can switch the verifiers needs two, fewer than that (switch).

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found by listing every contract that mints on a message from another chain (#209); judgment, checks and runs written.
- 2026-12-30: #6579: confirmed by a second reader (not the finder): every fact and check re-read at the block; MEDIUM stands. The sentence on the other routes was dropped: no check reads them.
- 2027-01-02: the front counts the fewest forged keys by either path: the weakest route, or switching the verifiers first (#7194).
