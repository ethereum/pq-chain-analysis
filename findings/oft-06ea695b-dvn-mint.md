---
id: oft-06ea695b-dvn-mint
format: 2
title: "Forged bridge messages mint hemiBTC without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x06ea695b91700071b161a434fed42d1dcbad9f00"
  name: "OFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x06ea695b91700071b161a434fed42d1dcbad9f00#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x694fa0816999da16e8783c0f5cde68c13a33c4e6"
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
  source: "0x06ea695b91700071b161a434fed42d1dcbad9f00"
  file: "node_modules/@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0x06ea695b91700071b161a434fed42d1dcbad9f00"
  fn: "token()(address)"
  is: "0x06ea695b91700071b161a434fed42d1dcbad9f00"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0x06ea695b91700071b161a434fed42d1dcbad9f00"
  fn: "symbol()(string)"
  is: "hemiBTC"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x06ea695b91700071b161a434fed42d1dcbad9f00"
  fn: "totalSupply()(uint256)"
  is: 1978432800
  says: "the supply here is 19.78 hemiBTC"
  for: [evidence-3, notes]
- id: peer
  call: "0x06ea695b91700071b161a434fed42d1dcbad9f00"
  fn: "peers(uint32)(bytes32)"
  args: [30329]
  is: "0x000000000000000000000000defa4a253a0ec96a2e6d74a409b3b348924bf390"
  says: "a sender is set for Hemi, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x06ea695b91700071b161a434fed42d1dcbad9f00", 30329]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Hemi counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000006ea695b91700071b161a434fed42d1dcbad9f000000000000000000000000000000000000000000000000000000000000007679"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from Hemi counts with one required verifier and two of three optional ones"
  for: [what, evidence-2, justification]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-38027580
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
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
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x06ea695b91700071b161a434fed42d1dcbad9f00"]
  is: "0x694fa0816999da16e8783c0f5cde68c13a33c4e6"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000006ea695b91700071b161a434fed42d1dcbad9f00000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076790000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0x694fa0816999da16e8783c0f5cde68c13a33c4e6"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000006ea695b91700071b161a434fed42d1dcbad9f00000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076790000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: delegate-threshold
  call: "0x694fa0816999da16e8783c0f5cde68c13a33c4e6"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "that account is a Safe that needs this many signatures"
  for: [what, notes]
- id: delegate-owners
  call: "0x694fa0816999da16e8783c0f5cde68c13a33c4e6"
  fn: "getOwners()(address[])"
  is: ["0x9aca8c83b2c44427934cd04b5458623ebced6ffa", "0xb97296ba97d4fa5e5c52b5081a853358f12cc85b", "0xb862184e29a79888d92c6c3278bedcf2bfdd2a77", "0x5ccfadc39a76d9040090e6cb43940c2c6bd75091", "0xce1ac9f03e9f2e86183be6996c31a02bd423b04c"]
  says: "the Safe's owners"
  for: [what, notes]
- id: run
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/0b3be3cb92845775960c70f1c64d530fbc17450b/message-minters-below/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/0b3be3cb92845775960c70f1c64d530fbc17450b/message-minters-below/MintersBelow.t.sol"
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
  code: "0x9aca8c83b2c44427934cd04b5458623ebced6ffa"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: delegate-owner-2
  code: "0xb97296ba97d4fa5e5c52b5081a853358f12cc85b"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: delegate-owner-3
  code: "0xb862184e29a79888d92c6c3278bedcf2bfdd2a77"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
sources:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: hemiBTC mints at OFT.sol:85; our rerun minted the 19.78 supply again on five test keys and refused one verifier short; the delegate Safe is 3 of 5 plain keys, no module or guard."
  claims: "377b465a764cf8c8d00ee8b4a4193095a1aa53453d1d0150e9cd438946571b66"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 6 routes need 4 keys: 589dedbd 2 + a4fe5a5b 1 + a59ba433 1 (Monad uses 8fafae7d, also 2); the delegate Safe needs 3 of 5 plain keys; run 4 mint, 1 short refused."
  claims: "b2210141126f178299dd1af793ed09b169b9f742adf574c1ff21add58fed6ea0"
related: [dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a4fe5a5b-dvn-ecdsa-signers, dvn-a4fe5a5b-rotate-signer-before-migrating]
---

## What happens

hemiBTC is minted on LayerZero messages from other chains. One from Hemi counts once three verifiers sign it with ECDSA keys; no other route needs fewer. With four of those keys, or three of the Safe that can first switch the verifiers, a quantum attacker mints hemiBTC at will.

## Evidence

- [Its code](https://etherscan.io/address/0x06ea695b91700071b161a434fed42d1dcbad9f00#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Hemi through once three verifiers have signed it.
- In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/0b3be3cb92845775960c70f1c64d530fbc17450b/message-minters-below/run-1.txt), test keys in the verifiers' place mint 19.78 hemiBTC. Before, the supply was 19.78.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85. On the route run, Hemi, that takes one required verifier and two of three optional ones: 0x589dedbd, 0x38027580, 0xa4fe5a5b. Together they need five keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0x694fa081, a Safe that needs 3 of its 5 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 20,626 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0x694fa0816999da16e8783c0f5cde68c13a33c4e6
- Sourcify for 0x06ea695b91700071b161a434fed42d1dcbad9f00: verified, name OFT
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 19.78 hemiBTC; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: a pause by the team.
- Fewest keys: four, through Hemi, with 0x589dedbd, 0xa4fe5a5b, 0xa59ba433 (the same number on its five other routes; run from Arbitrum) (run-cheapest). The account that can switch the verifiers needs three, fewer than that (switch).

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2026-12-30: confirmed for #6671 by a second reader, who reran the test on another node session: the supply minted again, one verifier short refused.
- 2027-01-02: the front counts the fewest forged keys by either path: the weakest route, or switching the verifiers first (#7194).
