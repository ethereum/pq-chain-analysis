---
id: moroft-cbb8f1bd-dvn-mint
format: 2
title: "Forged bridge messages mint MOR without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xcbb8f1bda10b9696c57e13bc128fe674769dcec0"
  name: "MOROFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcbb8f1bda10b9696c57e13bc128fe674769dcec0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x1fe04bc15cf2c5a2d41a0b3a96725596676eba1e"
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
- id: "mint"
  source: "0xcbb8f1bda10b9696c57e13bc128fe674769dcec0"
  file: "contracts/@layerzerolabs/lz-evm-oapp-v2/contracts/oft/OFT.sol"
  line: 96
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xcbb8f1bda10b9696c57e13bc128fe674769dcec0"
  fn: "symbol()(string)"
  is: "MOR"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xcbb8f1bda10b9696c57e13bc128fe674769dcec0"
  fn: "totalSupply()(uint256)"
  is: 79000041679000000000000
  says: "the supply here is 79,000 MOR"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xcbb8f1bda10b9696c57e13bc128fe674769dcec0"
  fn: "peers(uint32)(bytes32)"
  args: [30110]
  is: "0x000000000000000000000000092baadb7def4c3981454dd9c0a0d7ff07bcfc86"
  says: "a sender is set for Arbitrum, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xcbb8f1bda10b9696c57e13bc128fe674769dcec0", 30110]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Arbitrum counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000cbb8f1bda10b9696c57e13bc128fe674769dcec0000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Arbitrum counts with four required verifiers, no optional one"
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
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xcbb8f1bda10b9696c57e13bc128fe674769dcec0"]
  is: "0x1fe04bc15cf2c5a2d41a0b3a96725596676eba1e"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000cbb8f1bda10b9696c57e13bc128fe674769dcec0000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1fe04bc15cf2c5a2d41a0b3a96725596676eba1e"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000cbb8f1bda10b9696c57e13bc128fe674769dcec0000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0x1fe04bc15cf2c5a2d41a0b3a96725596676eba1e"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0x1fe04bc15cf2c5a2d41a0b3a96725596676eba1e"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "it is a Safe that needs 5 of its 9 owners"
  for: [notes]
- id: "owner"
  call: "0xcbb8f1bda10b9696c57e13bc128fe674769dcec0"
  fn: "owner()(address)"
  is: "0x1fe04bc15cf2c5a2d41a0b3a96725596676eba1e"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/352375a88505867ab8b52dfebfbc219c88d8a07a/message-minters-below-6/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/352375a88505867ab8b52dfebfbc219c88d8a07a/message-minters-below-6/MintersBelow2.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "delegate-owners"
  call: "0x1fe04bc15cf2c5a2d41a0b3a96725596676eba1e"
  fn: "getOwners()(address[])"
  is: ["0x998aa62bd3f18e695dafa1bd24ce96adc32e699d", "0x0714ad321d2c98ff6c6e1cbfb9fbfb482e6462ce", "0x9d3a31a13ae4b5e7d3aa3f9bfc336f65008f448d", "0x1a25b3a8d028f135d9caba67421f25851321df77", "0xd6c8c7ebc21ec6cde34e845c9186d4e14597d847", "0xde3d94de99d9a44bca131797ff9cabed3a743da0", "0xf676a9be8733fe3c092913bf1f5b67456c2103f7", "0x932fae6f03bd33ce7ba0e459a838a37f365d0b03", "0x18f61d9c2b3303d2c6ceafbef81302c1016c6b9c"]
  says: "the owners of that Safe"
  for: [notes]
- id: "delegate-owner-1"
  code: "0x998aa62bd3f18e695dafa1bd24ce96adc32e699d"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-2"
  code: "0x0714ad321d2c98ff6c6e1cbfb9fbfb482e6462ce"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-3"
  code: "0x9d3a31a13ae4b5e7d3aa3f9bfc336f65008f448d"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-4"
  code: "0x1a25b3a8d028f135d9caba67421f25851321df77"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-5"
  code: "0xd6c8c7ebc21ec6cde34e845c9186d4e14597d847"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-6"
  code: "0xde3d94de99d9a44bca131797ff9cabed3a743da0"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-7"
  code: "0xf676a9be8733fe3c092913bf1f5b67456c2103f7"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-8"
  code: "0x932fae6f03bd33ce7ba0e459a838a37f365d0b03"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-9"
  code: "0x18f61d9c2b3303d2c6ceafbef81302c1016c6b9c"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d130515743b22f79ae1f9d187b0d36dbf94774ed/minter-homes/README.md"
  says: "no contract on the other chains that were read locks MOR: each burns and mints"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MOR: four verifiers, six keys; a 5-of-9 Safe of keys can switch them; the run mints the supply again; Arbitrum and Base burn and mint, nothing locked"
  claims: "63e147d170490e97ed8764b97ef0f7f6ce45f02133e32ea1722c3f614c058479"
related: []
---

## What happens

This contract is the LayerZero bridge of MOR: it mints MOR when a message from Arbitrum says so. The message counts once four verifiers have signed it with ECDSA keys. A quantum attacker who recovers six keys mints MOR at will.

## Evidence

- [Its code](https://etherscan.io/address/0xcbb8f1bda10b9696c57e13bc128fe674769dcec0#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Arbitrum through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/352375a88505867ab8b52dfebfbc219c88d8a07a/message-minters-below-6/run-1.txt), test keys in the verifiers' place mint 79,000 MOR, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 96.

Peers are set for 2 chains; the run uses Arbitrum. Who can change it: 0x1fe04bc1, a Safe that needs 5 of 9 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 13,909 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x1fe04bc15cf2c5a2d41a0b3a96725596676eba1e
- Sourcify for 0xcbb8f1bda10b9696c57e13bc128fe674769dcec0: verified, name MOROFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- A shorter way in: five keys of that Safe can name other verifiers at once (switch), and are ECDSA too. That is fewer than the six keys the verifiers need.
- Where forged MOR can go: nowhere that pays out something else. On Arbitrum and Base the other ends burn and mint too, and hold none locked (home).

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-01: confirmed by a second reader, who added where the forged tokens can go and the shorter way in (#7379).
