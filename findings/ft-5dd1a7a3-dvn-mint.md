---
id: ft-5dd1a7a3-dvn-mint
format: 2
title: "Forged bridge messages mint FT without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x5dd1a7a369e8273371d2dbf9d83356057088082c"
  name: "FT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5dd1a7a369e8273371d2dbf9d83356057088082c#code
  proxy_of:
  copies: 10
  family: '0x8062c2d6646f1c459825821c9d1e582052bd2e7089367d7087545cf6bab8f4c3'
  upgradeable: "no"
  admin: "0x1118e1c057211306a40a4d7006c040dbfe1370cb"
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
  source: "0x5dd1a7a369e8273371d2dbf9d83356057088082c"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0x5dd1a7a369e8273371d2dbf9d83356057088082c"
  fn: "token()(address)"
  is: "0x5dd1a7a369e8273371d2dbf9d83356057088082c"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0x5dd1a7a369e8273371d2dbf9d83356057088082c"
  fn: "symbol()(string)"
  is: "FT"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x5dd1a7a369e8273371d2dbf9d83356057088082c"
  fn: "totalSupply()(uint256)"
  is: 497119493886504358714301389
  says: "the supply here is 497,119,494 FT"
  for: [evidence-3, notes]
- id: peer
  call: "0x5dd1a7a369e8273371d2dbf9d83356057088082c"
  fn: "peers(uint32)(bytes32)"
  args: [30332]
  is: "0x0000000000000000000000005dd1a7a369e8273371d2dbf9d83356057088082c"
  says: "a sender is set for Sonic, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x5dd1a7a369e8273371d2dbf9d83356057088082c", 30332]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Sonic counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000005dd1a7a369e8273371d2dbf9d83356057088082c000000000000000000000000000000000000000000000000000000000000767c"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Sonic counts with two required verifiers and two of three optional ones"
  for: [what, evidence-2, justification]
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
- id: quorum-373a6e5c
  call: "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4"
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
  args: ["0x5dd1a7a369e8273371d2dbf9d83356057088082c"]
  is: "0x22246a9183ce2ce6e2c2a9973f94aea91435017c"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000005dd1a7a369e8273371d2dbf9d83356057088082c000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000767c0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0x22246a9183ce2ce6e2c2a9973f94aea91435017c"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000005dd1a7a369e8273371d2dbf9d83356057088082c000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000767c0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: safe
  call: "0x22246a9183ce2ce6e2c2a9973f94aea91435017c"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "that account is a Safe that needs three of its owners"
  for: [what, notes]
- id: safe-owners
  call: "0x22246a9183ce2ce6e2c2a9973f94aea91435017c"
  fn: "getOwners()(address[])"
  is: ["0xf9e5af16243041ce3141284d225cafc0fc749a10", "0xb7b543337539219a5a1326acb71dba8bba408bc8", "0x3c42749709bf354b3ae0db29fd2dd88089b21b4e", "0x09e2b49280f1879172b2c3345d08896921707881", "0xd0ca88388d1732594d611535314e9b6745396f5a"]
  says: "the Safe's 5 owners"
  for: [what, notes]
- id: safe-used
  call: "0x22246a9183ce2ce6e2c2a9973f94aea91435017c"
  fn: "nonce()(uint256)"
  is: 38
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
  call: "0x5dd1a7a369e8273371d2dbf9d83356057088082c"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x0000000000000000000000005dd1a7a369e8273371d2dbf9d83356057088082c"
  says: "a sender is set for Base, so its messages are accepted"
  for: [what, notes]
- id: verifiers-base
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000005dd1a7a369e8273371d2dbf9d83356057088082c00000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Base counts with two required verifiers and two of three others"
  for: [what, justification, notes]
- id: quorum-a59ba433
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: run-cheapest
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8c1f22ae751d86166068635b6cedc345aec0e020/minter-routes/keys.txt"
  says: "the run on a fork with the fewest keys: five mint, and one verifier short is refused"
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
  code: "0xf9e5af16243041ce3141284d225cafc0fc749a10"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: delegate-owner-3
  code: "0x3c42749709bf354b3ae0db29fd2dd88089b21b4e"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: delegate-owner-4
  code: "0x09e2b49280f1879172b2c3345d08896921707881"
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
  claims: "06174d2a7cbe8ff1113109754293289fc9f26a4e237869c3cb3af43bfa223a0c"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 5 inbound routes are identical: min 5 keys (2 required + 2 of 3 optional); delegate Safe 3-of-5 has three plain keys, switch works, stranger refused. Run: 5 mint, one short refused."
  claims: "d302c21b3dcf27d0b31f380fe9330fb2aab6ea73e4db1c44a81b35ef530596f8"
related: [dvn-373a6e5c-dvn-ecdsa-signers, dvn-373a6e5c-rotate-signer-before-migrating, dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a4fe5a5b-dvn-ecdsa-signers, dvn-a4fe5a5b-rotate-signer-before-migrating]
---

## What happens

FT is minted on LayerZero messages from other chains. One from Base counts once four verifiers sign it with ECDSA keys; no other route needs fewer. With five of those keys, or three of the Safe that can first switch the verifiers, a quantum attacker mints FT at will, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0x5dd1a7a369e8273371d2dbf9d83356057088082c#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Sonic through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt), test keys in the verifiers' place mint 497,119,494 FT. Before, the supply was 497,119,494.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85. On the route run, Sonic, that takes two required verifiers and two of three optional ones: 0x589dedbd, 0xa4fe5a5b, 0x373a6e5c, 0x38027580. Together they need six keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0x22246a91, a Safe that needs three of five owners, sets the verifiers. The Safe has sent 38 transactions.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 20,003 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0x1118e1c057211306a40a4d7006c040dbfe1370cb
- Sourcify for 0x5dd1a7a369e8273371d2dbf9d83356057088082c: verified, name FT
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 497,119,494 FT; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: a pause by the team.
- Fewest keys: five, through Base, with 0x589dedbd, 0xa4fe5a5b, 0x373a6e5c, 0xa59ba433 (run-cheapest). The account that can switch the verifiers needs three, fewer than that (switch).

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found by listing every contract that mints on a message from another chain (#209); judgment, checks and runs written.
- 2026-12-30: #6579: confirmed by a second reader (not the finder): every fact and check re-read at the block; MEDIUM stands. The sentence on the other routes was dropped: no check reads them.
- 2027-01-02: the front counts the fewest forged keys by either path: the weakest route, or switching the verifiers first (#7194).
