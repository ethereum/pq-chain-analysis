---
id: island-157a6df6-dvn-mint
format: 2
title: "Forged bridge messages mint ISLAND without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x157a6df6b74f4e5e45af4e4615fde7b49225a662"
  name: "ISLAND"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x157a6df6b74f4e5e45af4e4615fde7b49225a662#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x7449f44b04054c223a3d228b6d765a20b32f4214"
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
  source: "0x157a6df6b74f4e5e45af4e4615fde7b49225a662"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0x157a6df6b74f4e5e45af4e4615fde7b49225a662"
  fn: "token()(address)"
  is: "0x157a6df6b74f4e5e45af4e4615fde7b49225a662"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0x157a6df6b74f4e5e45af4e4615fde7b49225a662"
  fn: "symbol()(string)"
  is: "ISLAND"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x157a6df6b74f4e5e45af4e4615fde7b49225a662"
  fn: "totalSupply()(uint256)"
  is: 923070180987784000000000000
  says: "the supply here is 923,070,180 ISLAND"
  for: [evidence-3, notes]
- id: peer
  call: "0x157a6df6b74f4e5e45af4e4615fde7b49225a662"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x000000000000000000000000157a6df6b74f4e5e45af4e4615fde7b49225a662"
  says: "a sender is set for Base, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x157a6df6b74f4e5e45af4e4615fde7b49225a662", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Base counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000157a6df6b74f4e5e45af4e4615fde7b49225a66200000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000200000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Base counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: quorum-06559ee3
  call: "0x06559ee34d85a88317bf0bfe307444116c631b67"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x157a6df6b74f4e5e45af4e4615fde7b49225a662"]
  is: "0x7449f44b04054c223a3d228b6d765a20b32f4214"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000157a6df6b74f4e5e45af4e4615fde7b49225a662000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000200000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7449f44b04054c223a3d228b6d765a20b32f4214"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000157a6df6b74f4e5e45af4e4615fde7b49225a662000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000200000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: delegate-threshold
  call: "0x7449f44b04054c223a3d228b6d765a20b32f4214"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "that account is a Safe that needs this many signatures"
  for: [notes]
- id: delegate-owners
  call: "0x7449f44b04054c223a3d228b6d765a20b32f4214"
  fn: "getOwners()(address[])"
  is: ["0x56ee37183b9290e136a58cebc82ec15539eb8c86", "0x991095547a2b8a42f8bcc8d2d67925480d18e82a", "0xf1badb0cd56bfd73f4c2cf334ced9370f53a755e"]
  says: "the Safe's owners"
  for: [notes]
- id: run
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/9652ecba992326fdaebdd0057aba3b2fcfbfdb18/message-minters-below/run-3.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/9652ecba992326fdaebdd0057aba3b2fcfbfdb18/message-minters-below/MintersBelow3.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Peer, library and the two-verifier config (three keys by quorum) re-ran ok; the delegate Safe (2 of 3, owners listed) can switch verifiers, others refused. MEDIUM fits; no pause or limit in source."
  claims: "0c9ccf81bb331b3dc4d2c6193eb7da75c27d1c3654470f1a97e42ec04fced85b"
related: [dvn-06559ee3-dvn-ecdsa-signers, dvn-06559ee3-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating]
---

## What happens

ISLAND is a LayerZero token: it mints ISLAND when a message from Base says so. The message counts once two verifiers have signed it with ECDSA keys. A quantum attacker who recovers three keys can double the supply with one message, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0x157a6df6b74f4e5e45af4e4615fde7b49225a662#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Base through once two verifiers have signed it.
- In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/9652ecba992326fdaebdd0057aba3b2fcfbfdb18/message-minters-below/run-3.txt), test keys in the verifiers' place mint 923,070,180 ISLAND. Before, the supply was 923,070,180.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85. On the route run, Base, that takes two required verifiers, no optional one: 0x06559ee3, 0x589dedbd. Together they need three keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0x7449f44b, a Safe that needs 2 of its 3 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 16,418 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0x7449f44b04054c223a3d228b6d765a20b32f4214
- Sourcify for 0x157a6df6b74f4e5e45af4e4615fde7b49225a662: verified, name ISLAND
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 923,070,180 ISLAND; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
