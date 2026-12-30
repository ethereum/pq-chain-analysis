---
id: opiniontoken-7977bf3e-dvn-mint
format: 2
title: "Forged bridge messages mint OPN without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x7977bf3e7e0c954d12cdca3e013adaf57e0b06e0"
  name: "OpinionToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7977bf3e7e0c954d12cdca3e013adaf57e0b06e0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xed2c45ebdf2a48bd676406145f98a7b4032481f4"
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
  source: "0x7977bf3e7e0c954d12cdca3e013adaf57e0b06e0"
  file: "OpinionToken.sol"
  line: 3334
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0x7977bf3e7e0c954d12cdca3e013adaf57e0b06e0"
  fn: "token()(address)"
  is: "0x7977bf3e7e0c954d12cdca3e013adaf57e0b06e0"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0x7977bf3e7e0c954d12cdca3e013adaf57e0b06e0"
  fn: "symbol()(string)"
  is: "OPN"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x7977bf3e7e0c954d12cdca3e013adaf57e0b06e0"
  fn: "totalSupply()(uint256)"
  is: 804451036470241000000000000
  says: "the supply here is 804,451,036 OPN"
  for: [evidence-3, notes]
- id: peer
  call: "0x7977bf3e7e0c954d12cdca3e013adaf57e0b06e0"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x0000000000000000000000007977bf3e7e0c954d12cdca3e013adaf57e0b06e0"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x7977bf3e7e0c954d12cdca3e013adaf57e0b06e0", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000007977bf3e7e0c954d12cdca3e013adaf57e0b06e00000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc00000000000000000000000000000000000000000000000000000000000000020000000000000000000000007e65bdd15c8db8995f80abf0d6593b57dc8be437000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from BNB Chain counts with two required verifiers and one of two optional ones"
  for: [what, evidence-2, justification]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-d56e4eab
  call: "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-7e65bdd1
  call: "0x7e65bdd15c8db8995f80abf0d6593b57dc8be437"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x7977bf3e7e0c954d12cdca3e013adaf57e0b06e0"]
  is: "0xed2c45ebdf2a48bd676406145f98a7b4032481f4"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000007977bf3e7e0c954d12cdca3e013adaf57e0b06e0000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc00000000000000000000000000000000000000000000000000000000000000020000000000000000000000007e65bdd15c8db8995f80abf0d6593b57dc8be437000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0xed2c45ebdf2a48bd676406145f98a7b4032481f4"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000007977bf3e7e0c954d12cdca3e013adaf57e0b06e0000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc00000000000000000000000000000000000000000000000000000000000000020000000000000000000000007e65bdd15c8db8995f80abf0d6593b57dc8be437000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: safe
  call: "0xed2c45ebdf2a48bd676406145f98a7b4032481f4"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "that account is a Safe that needs three of its owners"
  for: [notes]
- id: safe-owners
  call: "0xed2c45ebdf2a48bd676406145f98a7b4032481f4"
  fn: "getOwners()(address[])"
  is: ["0x5a3523bf2a9e208e24208ba4ef63fb3e931f0554", "0x9bd268d05ba441934b562473c0d857ba2b9e000c", "0x98a2de74e656c53a00340d8493026e3a79c4f82d", "0xd537423857fe2bcff7c4b38e5de03dc497d81a5c", "0x679abc109788a01172f54c366ab55f0783c0e5bc"]
  says: "the Safe's 5 owners"
  for: [notes]
- id: safe-used
  call: "0xed2c45ebdf2a48bd676406145f98a7b4032481f4"
  fn: "nonce()(uint256)"
  is: 0
  says: "transactions the Safe has sent"
  for: [notes]
- id: owner-5a3523bf
  nonce: "0x5a3523bf2a9e208e24208ba4ef63fb3e931f0554"
  min: 12
  says: "this owner is live: transactions it has sent"
  for: [notes]
- id: owner-9bd268d0
  nonce: "0x9bd268d05ba441934b562473c0d857ba2b9e000c"
  min: 1
  says: "this owner is live: transactions it has sent"
  for: [notes]
- id: owner-679abc10
  nonce: "0x679abc109788a01172f54c366ab55f0783c0e5bc"
  min: 25
  says: "this owner is live: transactions it has sent"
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
  claims: "e8cbf414cda12935a0a7605f973a68aa03c89a6c8256d8f3d7000995dae334fb"
related: [dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-7e65bdd1-dvn-ecdsa-signers, dvn-7e65bdd1-rotate-signer-before-migrating]
---

## What happens

OPN is a LayerZero token: it mints OPN when a message from BNB Chain says so. The message counts once three verifiers have signed it with ECDSA keys. A quantum attacker who recovers five keys can double the supply with one message, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0x7977bf3e7e0c954d12cdca3e013adaf57e0b06e0#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt), test keys in the verifiers' place mint 804,451,036 OPN. Before, the supply was 804,451,036.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OpinionToken.sol line 3334. On the route run, BNB Chain, that takes two required verifiers and one of two optional ones: 0x589dedbd, 0xd56e4eab, 0x7e65bdd1. Together they need five keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0xed2c45eb, a Safe that needs three of five owners, sets the verifiers. The Safe has sent none yet; three of its owners have sent transactions themselves.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 12,539 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0xed2c45ebdf2a48bd676406145f98a7b4032481f4
- Sourcify for 0x7977bf3e7e0c954d12cdca3e013adaf57e0b06e0: verified, name OpinionToken
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 804,451,036 OPN; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found by listing every contract that mints on a message from another chain (#209); judgment, checks and runs written.
- 2026-12-30: #6579: confirmed by a second reader (not the finder): every fact and check re-read at the block; MEDIUM stands. The sentence on the other routes was dropped: no check reads them.
