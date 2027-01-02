---
id: goft-840b20fa-dvn-mint
format: 2
title: "Forged bridge messages mint GLUE without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x840b20fa3d48ac709fd841fcd878c3e8aabd7087"
  name: "gOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x840b20fa3d48ac709fd841fcd878c3e8aabd7087#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x72f9a355e48f228b72c4e8fa90bd91c3ec0bc868"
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
  source: "0x840b20fa3d48ac709fd841fcd878c3e8aabd7087"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x840b20fa3d48ac709fd841fcd878c3e8aabd7087"
  fn: "symbol()(string)"
  is: "GLUE"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x840b20fa3d48ac709fd841fcd878c3e8aabd7087"
  fn: "totalSupply()(uint256)"
  is: 408065694776000000000000
  says: "the supply here is 408,065 GLUE"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x840b20fa3d48ac709fd841fcd878c3e8aabd7087"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000840b20fa3d48ac709fd841fcd878c3e8aabd7087"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x840b20fa3d48ac709fd841fcd878c3e8aabd7087", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000840b20fa3d48ac709fd841fcd878c3e8aabd70870000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-38027580"
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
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
  args: ["0x840b20fa3d48ac709fd841fcd878c3e8aabd7087"]
  is: "0x72f9a355e48f228b72c4e8fa90bd91c3ec0bc868"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000840b20fa3d48ac709fd841fcd878c3e8aabd7087000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x72f9a355e48f228b72c4e8fa90bd91c3ec0bc868"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000840b20fa3d48ac709fd841fcd878c3e8aabd7087000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0x72f9a355e48f228b72c4e8fa90bd91c3ec0bc868"
  is: "empty"
  says: "that account is a plain key"
  for: [what, notes]
- id: "delegate-sent"
  nonce: "0x72f9a355e48f228b72c4e8fa90bd91c3ec0bc868"
  min: 114
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0x840b20fa3d48ac709fd841fcd878c3e8aabd7087"
  fn: "owner()(address)"
  is: "0x72f9a355e48f228b72c4e8fa90bd91c3ec0bc868"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8e809afa1e9fe08fabf05bcc14b68134f6ae5072/message-minters-below-24/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8e809afa1e9fe08fabf05bcc14b68134f6ae5072/message-minters-below-24/MintersBelow24.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: peer-cheap
  call: "0x840b20fa3d48ac709fd841fcd878c3e8aabd7087"
  fn: "peers(uint32)(bytes32)"
  args: [30109]
  is: "0x000000000000000000000000840b20fa3d48ac709fd841fcd878c3e8aabd7087"
  says: "a sender is set for Polygon, so its messages are accepted"
  for: [what, notes]
- id: library-cheap
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x840b20fa3d48ac709fd841fcd878c3e8aabd7087", 30109]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Polygon counts"
  for: [evidence-2, notes]
- id: verifiers-cheap
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000840b20fa3d48ac709fd841fcd878c3e8aabd7087000000000000000000000000000000000000000000000000000000000000759d"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000007800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Polygon counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: run-cheap
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b8b12176d532662c8950763748dd767f9fe10742/minter-homes-7507/run.txt"
  says: "the run on a fork for Polygon: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: run-switch
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b8b12176d532662c8950763748dd767f9fe10742/minter-homes-7507/run.txt"
  says: "the run on a fork: that account names itself the only verifier, and a message it invented mints"
  for: [what, justification, notes]
- id: run-switch-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b8b12176d532662c8950763748dd767f9fe10742/minter-homes-7507/M7507.t.sol"
  says: "the test that made it"
  for: [notes]
- id: home
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b8b12176d532662c8950763748dd767f9fe10742/minter-homes-7507/README.md"
  says: "every route's verifiers, and what the other chains' ends mint or lock"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: GLUE: seven routes read, Polygon's asks for three keys and a second run mints on it; the owner's plain key may switch them; Glue's own end was not readable"
  claims: "cf8014f86122e4dacaf0633b243e5f3b82088347797a7fd6657493fe73729cc7"
related: []
---

## What happens

This contract is the LayerZero bridge of GLUE: it mints GLUE when a message says so. One from Polygon counts once two verifiers have signed it with ECDSA keys. With three keys, or just its owner's plain key, which can first switch the verifiers, a quantum attacker mints GLUE at will.

## Evidence

- [Its code](https://etherscan.io/address/0x840b20fa3d48ac709fd841fcd878c3e8aabd7087#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Polygon through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/b8b12176d532662c8950763748dd767f9fe10742/minter-homes-7507/run.txt), test keys in the verifiers' place mint 408,065 GLUE, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 7 chains; Polygon asks for the fewest keys, three (verifiers-cheap, run-cheap). A second run uses BNB Chain, which needs four. Who can change it: 0x72f9a355, a plain account that has sent 114 transactions, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 21,287 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x72f9a355e48f228b72c4e8fa90bd91c3ec0bc868
- Sourcify for 0x840b20fa3d48ac709fd841fcd878c3e8aabd7087: verified, name gOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Every route was read: none asks for fewer than three keys (home). Not run: the other routes.
- Where forged GLUE can go: On the six EVM chains beside Glue the other ends mint too and lock none (home). Glue's own chain did not answer, so its end isn't read.
- Another way in: 0x72f9a355 alone can name other verifiers and have any message mint (switch, run-switch), and is ECDSA too. That is fewer than the three keys the verifiers need.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the other way in, every route and where the forged tokens can go (#7507).
