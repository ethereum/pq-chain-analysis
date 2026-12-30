---
id: derive-b1d1eae6-dvn-mint
format: 2
title: "Forged bridge messages mint DRV without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xb1d1eae60eea9525032a6dcb4c1ce336a1de71be"
  name: "Derive"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb1d1eae60eea9525032a6dcb4c1ce336a1de71be#code
  proxy_of: "0x4909ad99441ea5311b90a94650c394cea4a881b8"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xaa7b17c2539437efa236fed262a5815358ae2cc3"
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
  source: "0x4909ad99441ea5311b90a94650c394cea4a881b8"
  file: "node_modules/@layerzerolabs/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol"
  line: 94
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0xb1d1eae60eea9525032a6dcb4c1ce336a1de71be"
  fn: "token()(address)"
  is: "0xb1d1eae60eea9525032a6dcb4c1ce336a1de71be"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0xb1d1eae60eea9525032a6dcb4c1ce336a1de71be"
  fn: "symbol()(string)"
  is: "DRV"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0xb1d1eae60eea9525032a6dcb4c1ce336a1de71be"
  fn: "totalSupply()(uint256)"
  is: 1189678576916442000000000000
  says: "the supply here is 1,189,678,577 DRV"
  for: [evidence-3, notes]
- id: peer
  call: "0xb1d1eae60eea9525032a6dcb4c1ce336a1de71be"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x0000000000000000000000009d0e8f5b25384c7310cb8c6ae32c8fbeb645d083"
  says: "a sender is set for Base, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xb1d1eae60eea9525032a6dcb4c1ce336a1de71be", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Base counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000b1d1eae60eea9525032a6dcb4c1ce336a1de71be00000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Base counts with three required verifiers, no optional one"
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
- id: quorum-a4fe5a5b
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xb1d1eae60eea9525032a6dcb4c1ce336a1de71be"]
  is: "0x62c004a89edbd7becbdf54e14779b7e7f5b390f7"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000b1d1eae60eea9525032a6dcb4c1ce336a1de71be000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x62c004a89edbd7becbdf54e14779b7e7f5b390f7"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000b1d1eae60eea9525032a6dcb4c1ce336a1de71be000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: safe
  call: "0x62c004a89edbd7becbdf54e14779b7e7f5b390f7"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "that account is a Safe that needs one of its owners"
  for: [notes]
- id: safe-owners
  call: "0x62c004a89edbd7becbdf54e14779b7e7f5b390f7"
  fn: "getOwners()(address[])"
  is: ["0x12d612647e8bcacec9148e477cade67bd07abc78", "0x5f8d40613d49179376a200cc808d322f4331453a"]
  says: "the Safe's 2 owners"
  for: [notes]
- id: safe-used
  call: "0x62c004a89edbd7becbdf54e14779b7e7f5b390f7"
  fn: "nonce()(uint256)"
  is: 69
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
  claims: "3fefd2549865805940b70c46b0e70f8aa5a74ddea7faa10f728b9b7be9167a5a"
related: [dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a4fe5a5b-dvn-ecdsa-signers, dvn-a4fe5a5b-rotate-signer-before-migrating]
---

## What happens

DRV is a LayerZero token: it mints DRV when a message from Base says so. The message counts once three verifiers have signed it with ECDSA keys. A quantum attacker who recovers five keys can double the supply with one message, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0x4909ad99441ea5311b90a94650c394cea4a881b8#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Base through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt), test keys in the verifiers' place mint 1,189,678,577 DRV. Before, the supply was 1,189,678,577.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 94. On the route run, Base, that takes three required verifiers, no optional one: 0x38027580, 0x589dedbd, 0xa4fe5a5b. Together they need five keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0x62c004a8, a Safe that needs one of two owners, sets the verifiers. The Safe has sent 69 transactions.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 1,167 bytes
- EIP-1967 implementation slot at block 26,738,500: 0x4909ad99441ea5311b90a94650c394cea4a881b8
- EIP-1967 admin slot at block 26,738,500: 0xaa7b17c2539437efa236fed262a5815358ae2cc3
- Sourcify for 0xb1d1eae60eea9525032a6dcb4c1ce336a1de71be: verified, name TransparentUpgradeableProxy
- Sourcify for 0x4909ad99441ea5311b90a94650c394cea4a881b8: verified, name Derive
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 1,189,678,577 DRV; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found by listing every contract that mints on a message from another chain (#209); judgment, checks and runs written.
- 2026-12-30: #6579: confirmed by a second reader (not the finder): every fact and check re-read at the block; MEDIUM stands. The sentence on the other routes was dropped: no check reads them.
