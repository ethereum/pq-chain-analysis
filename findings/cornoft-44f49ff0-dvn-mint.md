---
id: cornoft-44f49ff0-dvn-mint
format: 2
title: "Forged bridge messages mint CORN without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x44f49ff0da2498bcb1d3dc7c0f999578f67fd8c6"
  name: "CornOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x44f49ff0da2498bcb1d3dc7c0f999578f67fd8c6#code
  proxy_of: "0x40429a82d62497fe7ed61cd5ac68894328b3be30"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xb0f456b22cebc397e4369a71168edd42a9b219b6"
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
  source: "0x40429a82d62497fe7ed61cd5ac68894328b3be30"
  file: "node_modules/@layerzerolabs/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol"
  line: 94
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0x44f49ff0da2498bcb1d3dc7c0f999578f67fd8c6"
  fn: "token()(address)"
  is: "0x44f49ff0da2498bcb1d3dc7c0f999578f67fd8c6"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0x44f49ff0da2498bcb1d3dc7c0f999578f67fd8c6"
  fn: "symbol()(string)"
  is: "CORN"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x44f49ff0da2498bcb1d3dc7c0f999578f67fd8c6"
  fn: "totalSupply()(uint256)"
  is: 1994176059712445000000000000
  says: "the supply here is 1,994,176,060 CORN"
  for: [evidence-3, notes]
- id: peer
  call: "0x44f49ff0da2498bcb1d3dc7c0f999578f67fd8c6"
  fn: "peers(uint32)(bytes32)"
  args: [30331]
  is: "0x00000000000000000000000044f49ff0da2498bcb1d3dc7c0f999578f67fd8c6"
  says: "a sender is set for chain id 30331, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x44f49ff0da2498bcb1d3dc7c0f999578f67fd8c6", 30331]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from chain id 30331 counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000044f49ff0da2498bcb1d3dc7c0f999578f67fd8c6000000000000000000000000000000000000000000000000000000000000767b"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from chain id 30331 counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification]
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
- id: quorum-a59ba433
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x44f49ff0da2498bcb1d3dc7c0f999578f67fd8c6"]
  is: "0xb0f456b22cebc397e4369a71168edd42a9b219b6"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000044f49ff0da2498bcb1d3dc7c0f999578f67fd8c6000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000767b00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xb0f456b22cebc397e4369a71168edd42a9b219b6"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000044f49ff0da2498bcb1d3dc7c0f999578f67fd8c6000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000767b00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: safe
  call: "0xb0f456b22cebc397e4369a71168edd42a9b219b6"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "that account is a Safe that needs two of its owners"
  for: [notes]
- id: safe-owners
  call: "0xb0f456b22cebc397e4369a71168edd42a9b219b6"
  fn: "getOwners()(address[])"
  is: ["0x84d986de22e12e6d959152117537b4feef3734dd", "0xc42879b3bbea96f32ce3cd67cd71f1c5335916a9", "0x5dff7a397264fe934feb3588836c250128c5e6c8", "0x523197640b88198ac15dec97a47ab5e4ae2cbbae"]
  says: "the Safe's 4 owners"
  for: [notes]
- id: safe-used
  call: "0xb0f456b22cebc397e4369a71168edd42a9b219b6"
  fn: "nonce()(uint256)"
  is: 107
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
  claims: "358d8ebd202ac5105faada092e58f3d5f61f06de8606493ce633252e359b5127"
related: [dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-a4fe5a5b-dvn-ecdsa-signers, dvn-a4fe5a5b-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

CORN is a LayerZero token: it mints CORN when a message from chain id 30331 says so. The message counts once three verifiers have signed it with ECDSA keys. A quantum attacker who recovers four keys can double the supply with one message, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0x40429a82d62497fe7ed61cd5ac68894328b3be30#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from chain id 30331 through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt), test keys in the verifiers' place mint 1,994,176,060 CORN. Before, the supply was 1,994,176,060.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 94. On the route run, chain id 30331, that takes three required verifiers, no optional one: 0x38027580, 0xa4fe5a5b, 0xa59ba433. Together they need four keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0xb0f456b2, a Safe that needs two of four owners, sets the verifiers. The Safe has sent 107 transactions.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 163 bytes
- EIP-1967 implementation slot at block 26,738,500: 0x40429a82d62497fe7ed61cd5ac68894328b3be30
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,738,500: 0xb0f456b22cebc397e4369a71168edd42a9b219b6
- the verified source of 0x40429a82d62497fe7ed61cd5ac68894328b3be30 can upgrade: _authorizeUpgrade in CornOFT does not always revert
- Sourcify for 0x44f49ff0da2498bcb1d3dc7c0f999578f67fd8c6: verified, name ERC1967Proxy
- Sourcify for 0x40429a82d62497fe7ed61cd5ac68894328b3be30: verified, name CornOFT
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 1,994,176,060 CORN; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found by listing every contract that mints on a message from another chain (#209); judgment, checks and runs written.
- 2026-12-30: #6579: confirmed by a second reader (not the finder): every fact and check re-read at the block; MEDIUM stands. The sentence on the other routes was dropped: no check reads them.
