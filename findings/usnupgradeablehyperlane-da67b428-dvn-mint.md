---
id: usnupgradeablehyperlane-da67b428-dvn-mint
format: 2
title: "Forged bridge messages mint USN without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xda67b4284609d2d48e5d10cfac411572727dc1ed"
  name: "USNUpgradeableHyperlane"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xda67b4284609d2d48e5d10cfac411572727dc1ed#code
  proxy_of: "0x79fd7fe2a8ebcae47798321b2ac97107df3de229"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x55f39512cb43111a13e8440ee3e3602e72628239"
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
  source: "0x79fd7fe2a8ebcae47798321b2ac97107df3de229"
  file: "contracts/lzv2-upgradeable/oft-upgradeable/OFTUpgradeable.sol"
  line: 105
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0xda67b4284609d2d48e5d10cfac411572727dc1ed"
  fn: "token()(address)"
  is: "0xda67b4284609d2d48e5d10cfac411572727dc1ed"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0xda67b4284609d2d48e5d10cfac411572727dc1ed"
  fn: "symbol()(string)"
  is: "USN"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0xda67b4284609d2d48e5d10cfac411572727dc1ed"
  fn: "totalSupply()(uint256)"
  is: 38374907821810736842252927
  says: "the supply here is 38,374,908 USN"
  for: [evidence-3, notes]
- id: peer
  call: "0xda67b4284609d2d48e5d10cfac411572727dc1ed"
  fn: "peers(uint32)(bytes32)"
  args: [30165]
  is: "0x0000000000000000000000000469d9d1de0ee58fa1153ef00836b9bbcb84c0b6"
  says: "a sender is set for chain id 30165, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xda67b4284609d2d48e5d10cfac411572727dc1ed", 30165]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from chain id 30165 counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000da67b4284609d2d48e5d10cfac411572727dc1ed00000000000000000000000000000000000000000000000000000000000075d5"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000038654142f5e672ae86a1b21523aafc765e6a1e08000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from chain id 30165 counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: quorum-38027580
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-38654142
  call: "0x38654142f5e672ae86a1b21523aafc765e6a1e08"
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
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xda67b4284609d2d48e5d10cfac411572727dc1ed"]
  is: "0x398dcddae394198e6f81d6d8f827cf93b60fb5ae"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000da67b4284609d2d48e5d10cfac411572727dc1ed000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d50000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000038654142f5e672ae86a1b21523aafc765e6a1e08000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x398dcddae394198e6f81d6d8f827cf93b60fb5ae"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000da67b4284609d2d48e5d10cfac411572727dc1ed000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d50000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000038654142f5e672ae86a1b21523aafc765e6a1e08000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: delegate-owner
  call: "0x398dcddae394198e6f81d6d8f827cf93b60fb5ae"
  fn: "owner()(address)"
  is: "0x1ea169ecccf7714e7ba04900e1a3357cca77327f"
  says: "that account is a contract with this owner"
  for: [notes]
- id: safe
  call: "0x1ea169ecccf7714e7ba04900e1a3357cca77327f"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "that owner is a Safe that needs three of its owners"
  for: [justification, notes]
- id: safe-owners
  call: "0x1ea169ecccf7714e7ba04900e1a3357cca77327f"
  fn: "getOwners()(address[])"
  is: ["0x5ef8aa9cb6b2dedcd02509058cf99d3d44d023c3", "0xe45bb0d3cc77702e1310bb621c59c778304a42d0", "0x09ce2d1c37772f7ff666b6447a66a5ebd2833799", "0x0057f25088b450170229d78b5700ed735c7cc722", "0x8b3641db7737ffab752718fcc772161ec09fad01"]
  says: "the Safe's 5 owners"
  for: [notes]
- id: safe-used
  call: "0x1ea169ecccf7714e7ba04900e1a3357cca77327f"
  fn: "nonce()(uint256)"
  is: 374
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
  claims: "384a03d381e8f786ed47c8853345a0523b93734836ee1373ac40d94abc60a5df"
related: [dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-38654142-dvn-ecdsa-signers, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating]
---

## What happens

USN is a LayerZero token: it mints USN when a message from chain id 30165 says so. The message counts once three verifiers have signed it with ECDSA keys. A quantum attacker who recovers six keys mints 3,996,000 USN with one message, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0x79fd7fe2a8ebcae47798321b2ac97107df3de229#code) mints whatever amount a delivered message states, up to a limit.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from chain id 30165 through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt), test keys in the verifiers' place mint 3,996,000 USN. Before, the supply was 38,374,908.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 105. On the route run, chain id 30165, that takes three required verifiers, no optional one: 0x38027580, 0x38654142, 0x589dedbd. Together they need six keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: the timelock 0x398dcdda sets the verifiers. Its owner is the Safe 0x1ea169ec, which needs three of five owners and has sent 374 transactions.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 1,159 bytes
- EIP-1967 implementation slot at block 26,738,500: 0x79fd7fe2a8ebcae47798321b2ac97107df3de229
- EIP-1967 admin slot at block 26,738,500: 0x55f39512cb43111a13e8440ee3e3602e72628239
- Sourcify for 0xda67b4284609d2d48e5d10cfac411572727dc1ed: verified, name TransparentUpgradeableProxy
- Sourcify for 0x79fd7fe2a8ebcae47798321b2ac97107df3de229: verified, name USNUpgradeableHyperlane
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 3,996,000 USN; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing, and one above the limit.
- Not run: the other routes, and a pause by the team.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found by listing every contract that mints on a message from another chain (#209); judgment, checks and runs written.
- 2026-12-30: #6579: confirmed by a second reader (not the finder): every fact and check re-read at the block; MEDIUM stands. The sentence on the other routes was dropped: no check reads them.
