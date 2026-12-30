---
id: irysoft-50f41f58-dvn-mint
format: 2
title: "Forged bridge messages mint IRYS without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x50f41f589afaca2ef41fdf590fe7b90cd26dee64"
  name: "IrysOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x50f41f589afaca2ef41fdf590fe7b90cd26dee64#code
  proxy_of: "0x7f3c64fdfe7da6f34bc6d384bfdd900ef1d54048"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xd39a6a5c23df7433252f877ef6d2d61c3de6518e"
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
  source: "0x7f3c64fdfe7da6f34bc6d384bfdd900ef1d54048"
  file: "node_modules/@layerzerolabs/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol"
  line: 94
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0x50f41f589afaca2ef41fdf590fe7b90cd26dee64"
  fn: "token()(address)"
  is: "0x50f41f589afaca2ef41fdf590fe7b90cd26dee64"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0x50f41f589afaca2ef41fdf590fe7b90cd26dee64"
  fn: "symbol()(string)"
  is: "IRYS"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x50f41f589afaca2ef41fdf590fe7b90cd26dee64"
  fn: "totalSupply()(uint256)"
  is: 2100457421729476000000000000
  says: "the supply here is 2,100,457,422 IRYS"
  for: [evidence-3, notes]
- id: peer
  call: "0x50f41f589afaca2ef41fdf590fe7b90cd26dee64"
  fn: "peers(uint32)(bytes32)"
  args: [30408]
  is: "0x000000000000000000000000de97f89463a44bcc843522b1b51cd431c55b96c5"
  says: "a sender is set for chain id 30408, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x50f41f589afaca2ef41fdf590fe7b90cd26dee64", 30408]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from chain id 30408 counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000050f41f589afaca2ef41fdf590fe7b90cd26dee6400000000000000000000000000000000000000000000000000000000000076c8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from chain id 30408 counts with three required verifiers, no optional one"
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
- id: quorum-a59ba433
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x50f41f589afaca2ef41fdf590fe7b90cd26dee64"]
  is: "0xd39a6a5c23df7433252f877ef6d2d61c3de6518e"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000050f41f589afaca2ef41fdf590fe7b90cd26dee64000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076c80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xd39a6a5c23df7433252f877ef6d2d61c3de6518e"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000050f41f589afaca2ef41fdf590fe7b90cd26dee64000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076c80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: safe
  call: "0xd39a6a5c23df7433252f877ef6d2d61c3de6518e"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "that account is a Safe that needs three of its owners"
  for: [notes]
- id: safe-owners
  call: "0xd39a6a5c23df7433252f877ef6d2d61c3de6518e"
  fn: "getOwners()(address[])"
  is: ["0x8d29790d7f962c3fe73fdf1155d2e1f2f67c8efb", "0x82140452760ded51c7fd1e7f55210e0e83e09f09", "0x0f129afb3f51f0d549f4c98721e11fe9d9c46ce1", "0x86af664b9e423469e4eb87f0f0d841481a1025ce"]
  says: "the Safe's 4 owners"
  for: [notes]
- id: safe-used
  call: "0xd39a6a5c23df7433252f877ef6d2d61c3de6518e"
  fn: "nonce()(uint256)"
  is: 72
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
  claims: "e863286e94ac4ae3ea6f4d840018ad249931043156a2ce85100ca309e230d6c9"
related: [dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a4fe5a5b-dvn-ecdsa-signers, dvn-a4fe5a5b-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

IRYS is a LayerZero token: it mints IRYS when a message from chain id 30408 says so. The message counts once three verifiers have signed it with ECDSA keys. A quantum attacker who recovers four keys can double the supply with one message, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0x7f3c64fdfe7da6f34bc6d384bfdd900ef1d54048#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from chain id 30408 through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt), test keys in the verifiers' place mint 2,100,457,422 IRYS. Before, the supply was 2,100,457,422.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 94. On the route run, chain id 30408, that takes three required verifiers, no optional one: 0x589dedbd, 0xa4fe5a5b, 0xa59ba433. Together they need four keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0xd39a6a5c, a Safe that needs three of four owners, sets the verifiers. The Safe has sent 72 transactions.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 176 bytes
- EIP-1967 implementation slot at block 26,738,500: 0x7f3c64fdfe7da6f34bc6d384bfdd900ef1d54048
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,738,500: 0xd39a6a5c23df7433252f877ef6d2d61c3de6518e
- the verified source of 0x7f3c64fdfe7da6f34bc6d384bfdd900ef1d54048 can upgrade: _authorizeUpgrade in IrysOFT does not always revert
- Sourcify for 0x50f41f589afaca2ef41fdf590fe7b90cd26dee64: verified, name ERC1967Proxy
- Sourcify for 0x7f3c64fdfe7da6f34bc6d384bfdd900ef1d54048: verified, name IrysOFT
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 2,100,457,422 IRYS; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found by listing every contract that mints on a message from another chain (#209); judgment, checks and runs written.
- 2026-12-30: #6579: confirmed by a second reader (not the finder): every fact and check re-read at the block; MEDIUM stands. The sentence on the other routes was dropped: no check reads them.
