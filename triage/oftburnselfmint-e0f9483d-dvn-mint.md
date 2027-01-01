---
id: oftburnselfmint-e0f9483d-dvn-mint
format: 2
title: "Forged bridge messages mint CADC without backing"
status: candidate
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xe0f9483de044b8e0c069a8561bdb580778854143"
  name: "OFTBurnSelfMint"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe0f9483de044b8e0c069a8561bdb580778854143#code
  proxy_of: "0x37cd012e768049da4426e5b401daca4461b4c107"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa959aed1c969895b1ac5233c6209e7c1d6c406e2"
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
  source: "0x37cd012e768049da4426e5b401daca4461b4c107"
  file: "node_modules/@layerzerolabs/oft-upgradeable-evm-contracts/contracts/extended/OFTBurnMintExtendedRBACUpgradeable.sol"
  line: 127
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "inflow"
  call: "0xe0f9483de044b8e0c069a8561bdb580778854143"
  fn: "getRateLimitUsages(uint256)(uint256,uint256,uint256,uint256)"
  args: [30109]
  is: [0, 1000000000000, 0, 115792089237316195423570985008687907853269984665640564039457584007913129639935]
  says: "from Polygon, no inbound limit applies: what may arrive is unbounded"
  for: [what, notes]
- id: "token"
  call: "0xe0f9483de044b8e0c069a8561bdb580778854143"
  fn: "token()(address)"
  is: "0x49a6f6aeab68ea001beaa4815186eb22fbdccf2a"
  says: "the token this adapter mints"
  for: [what]
- id: "symbol"
  call: "0x49a6f6aeab68ea001beaa4815186eb22fbdccf2a"
  fn: "symbol()(string)"
  is: "CADC"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x49a6f6aeab68ea001beaa4815186eb22fbdccf2a"
  fn: "totalSupply()(uint256)"
  is: 63926489753
  says: "the supply here is 63,926 CADC"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xe0f9483de044b8e0c069a8561bdb580778854143"
  fn: "peers(uint32)(bytes32)"
  args: [30109]
  is: "0x000000000000000000000000f004f8c27851f4f7123b974bf4d106a1aa5c0ef5"
  says: "a sender is set for Polygon, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xe0f9483de044b8e0c069a8561bdb580778854143", 30109]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Polygon counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000e0f9483de044b8e0c069a8561bdb580778854143000000000000000000000000000000000000000000000000000000000000759d"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000007800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000c61af5706b80ca941a0aab1c7b3d7a953e4dd8c4000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  says: "a message from Polygon counts with two required verifiers, and one of 3 optional"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-c61af570"
  call: "0xc61af5706b80ca941a0aab1c7b3d7a953e4dd8c4"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-06559ee3"
  call: "0x06559ee34d85a88317bf0bfe307444116c631b67"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-373a6e5c"
  call: "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-d56e4eab"
  call: "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xe0f9483de044b8e0c069a8561bdb580778854143"]
  is: "0x3f09aa24004082a1fa799517a6cb32233cb387fe"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000e0f9483de044b8e0c069a8561bdb580778854143000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759d0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000007800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000c61af5706b80ca941a0aab1c7b3d7a953e4dd8c4000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  from: "0x3f09aa24004082a1fa799517a6cb32233cb387fe"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000e0f9483de044b8e0c069a8561bdb580778854143000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759d0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000007800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000c61af5706b80ca941a0aab1c7b3d7a953e4dd8c4000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0x3f09aa24004082a1fa799517a6cb32233cb387fe"
  is: "empty"
  says: "that account is a plain key"
  for: [notes]
- id: "delegate-sent"
  nonce: "0x3f09aa24004082a1fa799517a6cb32233cb387fe"
  min: 14
  says: "transactions it has sent"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e4881eb8e35f4e3c0739cc15daee63f46e6275ef/message-minters-below-9/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e4881eb8e35f4e3c0739cc15daee63f46e6275ef/message-minters-below-9/MintersBelow6.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract is the LayerZero bridge of CADC: it mints CADC when a message from Polygon says so. The message counts once three verifiers have signed it with ECDSA keys. A quantum attacker who recovers four keys mints CADC at will.

## Evidence

- [Its code](https://etherscan.io/address/0x37cd012e768049da4426e5b401daca4461b4c107#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Polygon through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/e4881eb8e35f4e3c0739cc15daee63f46e6275ef/message-minters-below-9/run-1.txt), test keys in the verifiers' place mint 63,926 CADC, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The adapter then checks the sender it has on file for that chain and, in its own `_credit`, applies the route's inbound limit (line 124) before it mints at OFTBurnMintExtendedRBACUpgradeable.sol line 127. From Polygon no inbound limit is switched on, so nothing bounds the amount.

Peers are set for 4 chains; the run uses Polygon. Who can change it: 0x3f09aa24, a plain account that has sent 14 transactions, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 858 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x37cd012e768049da4426e5b401daca4461b4c107
- EIP-1967 admin slot at block 26,740,000: 0xa959aed1c969895b1ac5233c6209e7c1d6c406e2
- Sourcify for 0xe0f9483de044b8e0c069a8561bdb580778854143: verified, name TransparentUpgradeableProxy
- Sourcify for 0x37cd012e768049da4426e5b401daca4461b4c107: verified, name OFTBurnSelfMint
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
