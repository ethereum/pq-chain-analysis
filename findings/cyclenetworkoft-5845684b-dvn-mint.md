---
id: cyclenetworkoft-5845684b-dvn-mint
format: 2
title: "Forged bridge messages mint CYC without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x5845684b49aef79a5c0f887f50401c247dca7ac6"
  name: "CycleNetworkOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5845684b49aef79a5c0f887f50401c247dca7ac6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x40b1f8a33831678092444093eaa2a2d48ecd56a1"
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
  source: "0x5845684b49aef79a5c0f887f50401c247dca7ac6"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0x5845684b49aef79a5c0f887f50401c247dca7ac6"
  fn: "token()(address)"
  is: "0x5845684b49aef79a5c0f887f50401c247dca7ac6"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0x5845684b49aef79a5c0f887f50401c247dca7ac6"
  fn: "symbol()(string)"
  is: "CYC"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x5845684b49aef79a5c0f887f50401c247dca7ac6"
  fn: "totalSupply()(uint256)"
  is: 500104101331101000000000000
  says: "the supply here is 500,104,101 CYC"
  for: [evidence-3, notes]
- id: peer
  call: "0x5845684b49aef79a5c0f887f50401c247dca7ac6"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x0000000000000000000000005845684b49aef79a5c0f887f50401c247dca7ac6"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x5845684b49aef79a5c0f887f50401c247dca7ac6", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000005845684b49aef79a5c0f887f50401c247dca7ac60000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with one required verifier, no optional one"
  for: [what, evidence-2, justification]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x5845684b49aef79a5c0f887f50401c247dca7ac6"]
  is: "0x40b1f8a33831678092444093eaa2a2d48ecd56a1"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000005845684b49aef79a5c0f887f50401c247dca7ac6000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x40b1f8a33831678092444093eaa2a2d48ecd56a1"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000005845684b49aef79a5c0f887f50401c247dca7ac6000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: safe
  call: "0x40b1f8a33831678092444093eaa2a2d48ecd56a1"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "that account is a Safe that needs two of its owners"
  for: [notes]
- id: safe-owners
  call: "0x40b1f8a33831678092444093eaa2a2d48ecd56a1"
  fn: "getOwners()(address[])"
  is: ["0x11648a62f6213dfd4f03dec7b23c3a241709cfd1", "0x92f85f9a8f7b5537ffdde24953f6d2e066512564", "0xe3bfde4a2d60c145e2a3dac59942aaae4a8d0d1a"]
  says: "the Safe's 3 owners"
  for: [notes]
- id: safe-used
  call: "0x40b1f8a33831678092444093eaa2a2d48ecd56a1"
  fn: "nonce()(uint256)"
  is: 4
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
  claims: "ab052e97bbd7330f6c4adc0cba16143f4a611a6860523108c06327887008f7d7"
related: [dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating]
---

## What happens

CYC is a LayerZero token: it mints CYC when a message from BNB Chain says so. The message counts once one verifier has signed it with ECDSA keys. A quantum attacker who recovers two keys can double the supply with one message, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0x5845684b49aef79a5c0f887f50401c247dca7ac6#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once one verifier has signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt), test keys in the verifier's place mint 500,104,101 CYC. Before, the supply was 500,104,101.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85. On the route run, BNB Chain, that takes one required verifier, no optional one: 0x589dedbd. Together they need two keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0x40b1f8a3, a Safe that needs two of three owners, sets the verifiers. The Safe has sent 4 transactions.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 14,543 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0x40b1f8a33831678092444093eaa2a2d48ecd56a1
- Sourcify for 0x5845684b49aef79a5c0f887f50401c247dca7ac6: verified, name CycleNetworkOFT
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 500,104,101 CYC; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found by listing every contract that mints on a message from another chain (#209); judgment, checks and runs written.
- 2026-12-30: #6579: confirmed by a second reader (not the finder): every fact and check re-read at the block; MEDIUM stands. The sentence on the other routes was dropped: no check reads them.
