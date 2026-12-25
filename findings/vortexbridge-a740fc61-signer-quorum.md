---
id: vortexbridge-a740fc61-signer-quorum
format: 2
title: "Vortex bridge releases deposits on three forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Three forged keys release every deposit; the admin can replace the signers by a direct call."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17"
  name: "VortexBridge"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xce93d4321b8badd61908f8b884f72d612608b662"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a bridge that checks post-quantum signatures instead of reopening this one."
evidence_level: bytecode
checks:
- id: "deposit"
  tx: "0x9fec281ab5109bdee9da683ed11e7f3d32cd90fea2fdea01bc96fa825e312c18"
  to: "0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17"
  ok: true
  says: "a user's deposit call to the bridge succeeded"
  for: [what]
- id: "withdrawtx"
  tx: "0xb71a29691e1ce31f4fd6cca6fdca579dd7e63f9c2a8840407746b049a56d3b3c"
  to: "0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17"
  ok: true
  says: "the signed release call succeeded and paid the depositor"
  for: [evidence-1]
- id: "threshold3"
  call: "0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17"
  fn: "threshold()(uint8)"
  is: 3
  says: "the release's threshold query answers 3"
  for: [evidence-2, what, notes]
- id: "setsize"
  storage: "0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17"
  slot: "3"
  is: 3
  says: "the storage slot that holds the stored signer set's length reads 3"
  for: [evidence-2, what, notes]
- id: "pausednow"
  call: "0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17"
  fn: "paused()(bool)"
  is: true
  says: "the bridge reports itself paused at the review block"
  for: [evidence-2, what, notes]
- id: "pauserevert"
  call: "0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17"
  data: "0x709e4de8000000000000000000000000000000000000000000000000000000000000000100f7a53e64752c2082eeb69487f902e2e34fdc615d5e8813b6000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cdb232d7fc5d300dc7fad4eb6da77920c64de229000000000000000000000000dbfbe4c7a8425858d2642f98aa619ed4ce6faddd0000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000000000000000000000000000000000006ad640ba00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000414c6e5de7cf85a6e05203218c12d9c7e058075f59c23e7ac8c5d19e4a04effda8117a4425c5f00b8c5997f042037e59b082f50fe07af27d8b4499bb7066df7d171c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041984dbf0c1545cf4ec6c7ffe101e4d821e474b68dc127512434cab7780c44fd2a774a3c287c0a406affe8847e186acdbac24cbfde52d5420b4024e88fae29e29c1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ede623a5bdf14818b7c184254c97f0b7f72d38bf336a5ebd3b624da31831caa9173fd32ac63ef1b066b396a03c5e0c54d3ee8292e6d7e4eab36f08b5dc326ce81b00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x1309a563"
  says: "re-running the same signed release at the review block reverts with the contract's paused error"
  for: [what, notes]
- id: "eth0"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17"]
  is: 0
  says: "the bridge holds no ether at the review block"
  for: [what, notes]
- id: "tok0"
  call: "0xcdb232d7fc5d300dc7fad4eb6da77920c64de229"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17"]
  is: 0
  says: "the bridge holds none of the token its deposit and release flows used"
  for: [what, notes]
- id: "val1"
  call: "0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17"
  fn: "isValidator(address)(bool)"
  args: ["0x293d37442a6cbf8e318ff1b5878bc1348ea36cc0"]
  is: true
  says: "the first address recovered in the real release is flagged in the stored signer set"
  for: [evidence-1, what, justification, action]
- id: "val2"
  call: "0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17"
  fn: "isValidator(address)(bool)"
  args: ["0x5536192bb043867a0c1ab2f45a574e4547ecdb62"]
  is: true
  says: "the second address recovered in the real release is flagged in the stored signer set"
  for: [evidence-1, what, justification, action]
- id: "val3"
  call: "0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17"
  fn: "isValidator(address)(bool)"
  args: ["0xbe96941c4ea14758e124473fed0fe1ace1c3d808"]
  is: true
  says: "the third address recovered in the real release is flagged in the stored signer set"
  for: [evidence-1]
- id: "adminaddr"
  call: "0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17"
  fn: "admin()(address)"
  is: "0xce93d4321b8badd61908f8b884f72d612608b662"
  says: "the stored admin address that can change the signer set reads this contract"
  for: [justification, notes]
- id: "loopcheck"
  bytecode: "0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17"
  has: "0x6001600160a01b03811660009081526004602052604090205460ff16155b15613bd0576040516361330e9360e01b81"
  says: "the release loop reads the stored-set flag for each recovered address and reverts with 0x61330e93 when it is not set"
  for: [what, notes]
- id: "setadd"
  bytecode: "0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17"
  has: "0x81166000818152600460209081526040808320805460ff19166001908117909155"
  says: "one function marks an address in the stored signer set (and appends it to the array at slot 3)"
  for: [justification, notes]
- id: "setclear"
  bytecode: "0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17"
  has: "0x6001600160a01b0381166000908152600460205260408120805460ff19169055"
  says: "the other function clears an address from the stored signer set"
  for: [justification, notes]
- id: "admgate1"
  bytecode: "0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17"
  has: "0x600d54600160501b90046001600160a01b0316331461204d"
  says: "the add function requires the caller to equal the admin address packed at bits 80+ of slot 13"
  for: [justification, notes]
- id: "admgate2"
  bytecode: "0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17"
  has: "0x600d54600160501b90046001600160a01b03163314611cfa"
  says: "the remove function requires the caller to equal the admin address packed at bits 80+ of slot 13"
  for: [justification, notes]
- id: "fullgas"
  bytecode: "0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17"
  has: "0x6080810185905260019060a0016020604051602081039080840390855afa"
  says: "the signature recovery is a static call carrying all remaining gas, not a fixed 3,000"
  for: [what, notes]
- id: "depositlog"
  logs: "0xcdb232d7fc5d300dc7fad4eb6da77920c64de229"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 26226945
  to: 26226945
  has: "0x000000000000000000000000a740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17"
  says: "the token's transfer event in the deposit's block names the bridge as recipient"
  for: [whose]
- id: "withdrawlog"
  logs: "0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17"
  topic: "0x8b1927e0809f1e7682bb8c52fafe4c0445fea47afef60dd27e037e91fd104d2e"
  from: 26227475
  to: 26227475
  has: "0x000000000000000000000000dbfbe4c7a8425858d2642f98aa619ed4ce6faddd"
  says: "the bridge's own release event for that depositor is in the release transaction's block"
  for: [whose]
- id: "codename"
  bytecode: "0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17"
  has: "0x566f72746578427269646765"
  says: "the deployed code contains the string VortexBridge"
  for: [name]
- id: "unpause-admin"
  call: "0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17"
  data: "0x3f4ba83a"
  from: "0xce93d4321b8badd61908f8b884f72d612608b662"
  is: "0x"
  says: "unpause() passes when the admin sends it"
  for: [what, notes]
- id: "unpause-other"
  call: "0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17"
  data: "0x3f4ba83a"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x7bfa4b9f"
  says: "the same call from another account reverts"
  for: [notes]
- id: "tl-proposer"
  call: "0xce93d4321b8badd61908f8b884f72d612608b662"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0xed694252d5b9cd6314d1df92ad03f76703352ba7"]
  is: true
  says: "the admin is a timelock whose proposer role is held by 0xed694252"
  for: [notes, justification]
- id: "tl-delay"
  call: "0xce93d4321b8badd61908f8b884f72d612608b662"
  fn: "getMinDelay()(uint256)"
  is: 172800
  says: "the timelock's delay is two days"
  for: [notes]
- id: "proposer-safe"
  call: "0xed694252d5b9cd6314d1df92ad03f76703352ba7"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the proposer is a Safe needing two signatures"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: a real release recovered the three stored signers (val1-3); threshold 3 of 3; paused and empty; the admin timelock unpauses (unpause-admin) and its proposer is a 2-of-n Safe"
  claims: "c8a7d8337b79bf8b4873077f28f657ac2a5e4ff70c0c6dea588202ecfa58017e"
related:
- vortexbridge-a740fc61-rotate-signer-before-migrating
---

## What happens

This bridge releases a depositor's tokens when its three stored signers sign with ECDSA. It is paused, and its admin can reopen it. A quantum attacker who derives the three keys can then sign releases of every deposit to any address.

## Evidence

- A [signed release](https://etherscan.io/tx/0xb71a29691e1ce31f4fd6cca6fdca579dd7e63f9c2a8840407746b049a56d3b3c) succeeded; with one signature byte flipped, the same call reverts at the set check.
- The same [code](https://etherscan.io/address/0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17#code) needs a threshold of 3 signatures over a set of 3 addresses; the bridge is paused at the review block.

## Reviewer notes

### Mechanism

Unverified code. The release (0x709e4de8) needs the pause flag clear, checks the deadline, chain and token, hashes its fields with EIP-712, marks the digest, recovers each 65-byte signature with ecrecover and requires a stored signer, three of three. The admin, a timelock with a two-day delay whose proposer is a Safe needing two signatures, replaces the set and lifts the pause. No proxy. Rated MEDIUM (exposure rubric, step 3): a new contract; the admin controls the signers.

### Checks

- eth_getCode at block 26,700,000: 21,333 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,700,000: 0xce93d4321b8badd61908f8b884f72d612608b662
- Sourcify and Etherscan for 0xa740fc6150a1288a5ef23d2f1e1ca6fa4e3ebe17: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: one signature being enough: the threshold is 3 of 3.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: read again for #5237 (skylenet): the bridge is paused and empty; three signers sign a release of any deposit; the admin is a timelock run by a Safe, so MEDIUM stands.
