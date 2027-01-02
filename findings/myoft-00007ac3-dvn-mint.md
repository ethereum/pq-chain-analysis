---
id: myoft-00007ac3-dvn-mint
format: 2
title: "Forged bridge messages mint UP without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x00007ac313f4f4c1ad809e8a4ca42bc613aa0000"
  name: "MyOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x00007ac313f4f4c1ad809e8a4ca42bc613aa0000#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x456dd076ee7d33ba41d831018664bdd90c6b67a4"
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
  source: "0x00007ac313f4f4c1ad809e8a4ca42bc613aa0000"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0x00007ac313f4f4c1ad809e8a4ca42bc613aa0000"
  fn: "token()(address)"
  is: "0x00007ac313f4f4c1ad809e8a4ca42bc613aa0000"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0x00007ac313f4f4c1ad809e8a4ca42bc613aa0000"
  fn: "symbol()(string)"
  is: "UP"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x00007ac313f4f4c1ad809e8a4ca42bc613aa0000"
  fn: "totalSupply()(uint256)"
  is: 50003446372823000000000000
  says: "the supply here is 50,003,446 UP"
  for: [evidence-3, notes]
- id: peer
  call: "0x00007ac313f4f4c1ad809e8a4ca42bc613aa0000"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000000008d2175f9aeaddb2430c26f8a6f73c5a0000"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x00007ac313f4f4c1ad809e8a4ca42bc613aa0000", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000000007ac313f4f4c1ad809e8a4ca42bc613aa00000000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from BNB Chain counts with two required verifiers and two of three optional ones"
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
  args: ["0x00007ac313f4f4c1ad809e8a4ca42bc613aa0000"]
  is: "0x456dd076ee7d33ba41d831018664bdd90c6b67a4"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000000007ac313f4f4c1ad809e8a4ca42bc613aa0000000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0x456dd076ee7d33ba41d831018664bdd90c6b67a4"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000000007ac313f4f4c1ad809e8a4ca42bc613aa0000000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: safe
  call: "0x456dd076ee7d33ba41d831018664bdd90c6b67a4"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "that account is a Safe that needs three of its owners"
  for: [what, notes]
- id: safe-owners
  call: "0x456dd076ee7d33ba41d831018664bdd90c6b67a4"
  fn: "getOwners()(address[])"
  is: ["0x2010161b0ecf277908beac2ff80538cda9b4090b", "0x01444f55dd8d6b5ac61e0676b7c9476e52f069c6", "0xb17ec02641cbb05932041853ffec86a7191e91cc", "0x4334c72283c03215706ff4a5a0604c2ea82cb1ae", "0x276dbda1cccbd41e83ef37a4ce9ef0961c8c9f2b"]
  says: "the Safe's 5 owners"
  for: [what, notes]
- id: safe-used
  call: "0x456dd076ee7d33ba41d831018664bdd90c6b67a4"
  fn: "nonce()(uint256)"
  is: 2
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
  code: "0x2010161b0ecf277908beac2ff80538cda9b4090b"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: delegate-owner-2
  code: "0x01444f55dd8d6b5ac61e0676b7c9476e52f069c6"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: delegate-owner-3
  code: "0xb17ec02641cbb05932041853ffec86a7191e91cc"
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
  claims: "b673677bbde6a6d45ed5da62395bd990d1699132a766431a717509ad3cc7d752"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both routes (BNB, Solana) need 5 keys: required 589dedbd 2 + a4fe5a5b 1, optional 373a6e5c 1 + a59ba433 1; the delegate Safe needs 3; run: 5 mint, 1 short refused."
  claims: "0a59196a0e585382fca5c0e3b69c18fa2cb826a5019d0ae6dbe4173e142926b0"
related: [dvn-373a6e5c-dvn-ecdsa-signers, dvn-373a6e5c-rotate-signer-before-migrating, dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a4fe5a5b-dvn-ecdsa-signers, dvn-a4fe5a5b-rotate-signer-before-migrating]
---

## What happens

UP is minted on LayerZero messages from other chains. One from BNB Chain counts once four verifiers sign it with ECDSA keys; no other route needs fewer. With five of those keys, or three of the Safe that can first switch the verifiers, a quantum attacker mints UP at will, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0x00007ac313f4f4c1ad809e8a4ca42bc613aa0000#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt), test keys in the verifiers' place mint 50,003,446 UP. Before, the supply was 50,003,446.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85. On the route run, BNB Chain, that takes two required verifiers and two of three optional ones: 0x589dedbd, 0xa4fe5a5b, 0x373a6e5c, 0x38027580. Together they need six keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0x456dd076, a Safe that needs three of five owners, sets the verifiers. The Safe has sent 2 transactions.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 12,539 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0x456dd076ee7d33ba41d831018664bdd90c6b67a4
- Sourcify for 0x00007ac313f4f4c1ad809e8a4ca42bc613aa0000: verified, name MyOFT
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 50,003,446 UP; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: a pause by the team.
- Fewest keys: five, through BNB Chain, with 0x589dedbd, 0xa4fe5a5b, 0x373a6e5c, 0xa59ba433 (run-cheapest). The account that can switch the verifiers needs three, fewer than that (switch).

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found by listing every contract that mints on a message from another chain (#209); judgment, checks and runs written.
- 2026-12-30: #6579: confirmed by a second reader (not the finder): every fact and check re-read at the block; MEDIUM stands. The sentence on the other routes was dropped: no check reads them.
- 2027-01-02: the front counts the fewest forged keys by either path: the weakest route, or switching the verifiers first (#7194).
