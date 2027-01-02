---
id: lbr-ed1167b6-dvn-mint
format: 2
title: "Forged LayerZero messages mint LBR without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint LBR at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xed1167b6dc64e8a366db86f2e952a482d0981ebd"
  name: "LBR"
  project: lybra
  label:
  code: verified
  code_url: https://etherscan.io/address/0xed1167b6dc64e8a366db86f2e952a482d0981ebd#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x078dc81e05ceb1e1743b9b5215b3bc83afd9f8c0"
value:
  usd: 200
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
  source: "0xed1167b6dc64e8a366db86f2e952a482d0981ebd"
  file: "@layerzerolabs/solidity-examples/contracts/token/oft/v2/OFTV2.sol"
  line: 40
  has: "_mint(_toAddress, _amount);"
  says: "a delivered transfer mints the amount it states"
  for: [what, evidence-1]
- id: "token"
  call: "0xed1167b6dc64e8a366db86f2e952a482d0981ebd"
  fn: "token()(address)"
  is: "0xed1167b6dc64e8a366db86f2e952a482d0981ebd"
  says: "it is the token itself, LBR"
  for: [what]
- id: "supply"
  call: "0xed1167b6dc64e8a366db86f2e952a482d0981ebd"
  fn: "totalSupply()(uint256)"
  is: 92911555232257509448373008
  says: "the supply here is 92,911,555 LBR"
  for: [evidence-3, notes]
- id: "remote"
  call: "0xed1167b6dc64e8a366db86f2e952a482d0981ebd"
  fn: "trustedRemoteLookup(uint16)(bytes)"
  args: [110]
  is: "0xa23e44aea714fbbc08ef28340d78067b9a8cad73ed1167b6dc64e8a366db86f2e952a482d0981ebd"
  says: "a sender is trusted on Arbitrum"
  for: [what, notes]
- id: "receive-version"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveVersion(address)(uint16)"
  args: ["0xed1167b6dc64e8a366db86f2e952a482d0981ebd"]
  is: 5
  says: "the app receives through library version 5"
  for: [evidence-2, notes]
- id: "library"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveLibraryAddress(address)(address)"
  args: ["0xed1167b6dc64e8a366db86f2e952a482d0981ebd"]
  is: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  says: "that is ReceiveUln301, which counts LayerZero v2's verifiers"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x43ea4fa9000000000000000000000000ed1167b6dc64e8a366db86f2e952a482d0981ebd000000000000000000000000000000000000000000000000000000000000006e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Arbitrum counts once four verifiers confirm it"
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
- id: "owner"
  call: "0xed1167b6dc64e8a366db86f2e952a482d0981ebd"
  fn: "owner()(address)"
  is: "0x078dc81e05ceb1e1743b9b5215b3bc83afd9f8c0"
  says: "its owner"
  for: [what, evidence-2, justification, action, notes]
- id: "owner-safe"
  call: "0x078dc81e05ceb1e1743b9b5215b3bc83afd9f8c0"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "a Safe that needs three signatures"
  for: [what, evidence-2, notes]
- id: "switch"
  call: "0xed1167b6dc64e8a366db86f2e952a482d0981ebd"
  data: "0xcbed8b9c0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000006e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x078dc81e05ceb1e1743b9b5215b3bc83afd9f8c0"
  is: "0x"
  says: "the owner can set the verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0xed1167b6dc64e8a366db86f2e952a482d0981ebd"
  data: "0xcbed8b9c0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000006e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000204f776e61626c653a2063616c6c6572206973206e6f7420746865206f776e6572"
  says: "another account is refused"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b2f97523c9361a0b31a034fc95ccb0828decdd96/lz1-minters-2/run-1.txt"
  says: "the run on a fork: minted with test keys, refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b2f97523c9361a0b31a034fc95ccb0828decdd96/lz1-minters-2/Lz1Minters2.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "routes"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/43371ce6cb32dd47f0d4e295ca00c89ca085b6a5/minter-routes-7502/routes.txt"
  says: "every LayerZero v1 chain id from 101 to 459 read for a trusted sender, with each route's verifiers and keys"
  for: [what, notes]
- id: "routes-script"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/43371ce6cb32dd47f0d4e295ca00c89ca085b6a5/minter-routes-7502/lz1routes.py"
  says: "the script that read them"
  for: [notes]
- id: "lz-endpoint-owner"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "owner()(address)"
  is: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  says: "LayerZero's OneSig owns the endpoint"
  for: [notes]
- id: "lz-threshold"
  call: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  fn: "threshold()(uint256)"
  is: 5
  says: "the OneSig acts on five of its nine signers"
  for: [notes]
- id: "lz-signers"
  call: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  fn: "totalSigners()(uint256)"
  is: 9
  says: "it has nine signers"
  for: [notes]
- id: "library-owner"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  fn: "owner()(address)"
  is: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  says: "LayerZero's OneSig owns the receive library"
  for: [notes]
- id: "safe-owners"
  call: "0x078dc81e05ceb1e1743b9b5215b3bc83afd9f8c0"
  fn: "getOwners()(address[])"
  is: ["0x97134a1ebc0443888fb3917f82e373edc5a49cf4", "0xed9ee0981a3b6829b62efd154a5091374e683590", "0xcd11e73c2768cba31214ff700f2e2106d3c0563d", "0x0187e05e0c1203330704a53bf2b571f35033fa68", "0x092bb3d9170674b9db0975b94c58eca3534842c0", "0xd2d6f08e24d761b4279d607f8632f9c6ea400216"]
  says: "the Safe's owners"
  for: [what, notes]
- id: "safe-owner-1"
  code: "0x97134a1ebc0443888fb3917f82e373edc5a49cf4"
  is: "empty"
  says: "this owner is a plain key"
  for: [what, notes]
- id: "safe-owner-2"
  code: "0xed9ee0981a3b6829b62efd154a5091374e683590"
  is: "empty"
  says: "this owner is a plain key"
  for: [what, notes]
- id: "safe-owner-3"
  code: "0xcd11e73c2768cba31214ff700f2e2106d3c0563d"
  is: "empty"
  says: "this owner is a plain key"
  for: [what, notes]
- id: "safe-owner-4"
  code: "0x0187e05e0c1203330704a53bf2b571f35033fa68"
  is: "empty"
  says: "this owner is a plain key"
  for: [what, notes]
- id: "safe-owner-5"
  code: "0x092bb3d9170674b9db0975b94c58eca3534842c0"
  is: "empty"
  says: "this owner is a plain key"
  for: [what, notes]
- id: "safe-owner-6"
  code: "0xd2d6f08e24d761b4279d607f8632f9c6ea400216"
  is: "empty"
  says: "this owner is a plain key"
  for: [what, notes]
- id: "project"
  source: "0xed1167b6dc64e8a366db86f2e952a482d0981ebd"
  file: "contracts/lybra/token/LBR.sol"
  line: 16
  has: 'OFTV2("Lybra", "LBR", _sharedDecimals, _lzEndpoint)'
  says: "the verified source names the token Lybra"
  for: [project]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d566-8563-7652-be1b-e161ed8cd94c, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks ok: mint line 40, four verifiers over six keys, Safe 3-of-6 switch passes and is refused from another, run and route scan back the route and key counts"
  claims: "4167e24403aace8a54ecde7e54e13ccb72de4bfc09d00de64e011d52a94732af"
related: [dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a4fe5a5b-dvn-ecdsa-signers, dvn-a4fe5a5b-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

This LayerZero v1 bridge mints LBR when a message from Arbitrum says so. Six forged verifier keys on that route are enough, or three forged keys of the Safe that owns it, which can switch the verifiers first. Either way a quantum attacker mints LBR at will.

## Evidence

- [Its code](https://etherscan.io/address/0xed1167b6dc64e8a366db86f2e952a482d0981ebd#code) mints whatever amount a delivered transfer states.
- [A Safe needing three signatures](https://etherscan.io/address/0x078dc81e05ceb1e1743b9b5215b3bc83afd9f8c0) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc#readContract) lets a message from Arbitrum through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/b2f97523c9361a0b31a034fc95ccb0828decdd96/lz1-minters-2/run-1.txt), test keys in the verifiers' place mint 92,911,555 LBR, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The app is on LayerZero v1's endpoint 0x66a71dce with receive library version 5, ReceiveUln301 0x245b6e8f; the executor calls commitVerification, which delivers the packet through the v1 endpoint. The app checks the sender it trusts for the chain, and its credit mints through the token (@layerzerolabs/solidity-examples/contracts/token/oft/v2/OFTV2.sol line 40). Trusted senders are set for 110 (Arbitrum) (routes); the weakest is Arbitrum (route 110), needing four verifiers and six keys.

Who can change it: the owner, a Safe that needs three of six signatures, sets the verifiers through the app's setConfig: three keys, fewer than the route's six (switch, refused from another). LayerZero's OneSig 0xbe010a7e, five of nine signers, owns the endpoint and the library and can change their defaults (lz-endpoint-owner, lz-threshold, lz-signers): more keys.

Rating: one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 18,133 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL, upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x078dc81e05ceb1e1743b9b5215b3bc83afd9f8c0
- Sourcify for 0xed1167b6dc64e8a366db86f2e952a482d0981ebd: verified, name LBR
- value at block 26,740,000: 0.00 ETH + 1 priced token = $200
- `value.usd` is what the contract holds; what minted tokens would sell for was not measured.
- One verifier short in the run is refused.
- Every LayerZero v1 chain id from 101 to 459 read for a trusted sender (routes): 110; it needs six keys (routes).
- Fewest keys: six, through Arbitrum (route 110), with 0x38027580 (2), 0x589dedbd (2), 0xa4fe5a5b (1), 0xa59ba433 (1) (verifiers, quorums, run). The Safe needs three, fewer than that (switch, owner-safe, safe-owners).
- Runs: Arbitrum (run). Not run: the other routes, which need as many keys or more, and a pause by the team.
- Team: the verified source names the token Lybra (project).
- whose: its 200 USDC is one transfer at block 18,942,820 from 0x21a31ee1, an exchange payout wallet (16 million transactions); a service owns none of what it pays out, and nothing links it to the team, so users.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611).
- 2027-01-02: the front counts the fewest forged keys by either path: the weakest route (Arbitrum), or switching the verifiers first (#7194).
- 2027-01-02: confirmed by skylenet:T-01a2d566-8563-7652-be1b-e161ed8cd94c (#7502): every route read.
- 2027-01-02: whose read from the payers and the split of the balance; see Checks.
