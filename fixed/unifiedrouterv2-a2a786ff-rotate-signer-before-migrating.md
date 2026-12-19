---
id: unifiedrouterv2-a2a786ff-rotate-signer-before-migrating
format: 2
title: EYWA router stops new swaps if its accountant keys move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an accountant key moves to real code; the admin can grant the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa2a786ff9148f7c88ee93372db8cbe9e94585c74'
  name: UnifiedRouterV2
  project: eywa
  code: verified
  code_url: https://etherscan.io/address/0xa2a786ff9148f7c88ee93372db8cbe9e94585c74#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the accountant role to a new key and revoke the old one before moving an accountant's account to real
  code.
evidence_level: source
checks:
- id: start
  source: '0xa2a786ff9148f7c88ee93372db8cbe9e94585c74'
  file: contracts/BaseRouter.sol
  line: 140
  has: address accountant = _checkSignature(msg.sender, hash, data, receipt);
  says: starting an operation checks the accountant's signature
  for:
  - what
- id: ecdsa
  source: '0xa2a786ff9148f7c88ee93372db8cbe9e94585c74'
  file: contracts/BaseRouter.sol
  line: 259
  has: accountant = ECDSA.recover(hash, receipt.v, receipt.r, receipt.s);
  says: the accountant is recovered with ECDSA from v, r, s
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xa2a786ff9148f7c88ee93372db8cbe9e94585c74'
  file: contracts/BaseRouter.sol
  line: 262
  has: 'require(hasRole(ACCOUNTANT_ROLE, accountant), "BaseRouter: invalid signature from worker");'
  says: the recovered address must hold the accountant role
  for:
  - evidence-1
  - justification
  - what
- id: guard
  source: '0xa2a786ff9148f7c88ee93372db8cbe9e94585c74'
  file: contracts/BaseRouter.sol
  line: 181
  has: whenNotPaused
  says: execution runs only while not paused
  for:
  - what
- id: unpause
  source: '0xa2a786ff9148f7c88ee93372db8cbe9e94585c74'
  file: contracts/BaseRouter.sol
  lines:
  - 104
  - 115
  has: function unpause() external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the default admin role pauses and unpauses
  for:
  - what
- id: paused
  call: '0xa2a786ff9148f7c88ee93372db8cbe9e94585c74'
  fn: paused()(bool)
  is: true
  says: the router is paused at the block
  for:
  - evidence-2
  - what
- id: admin
  call: '0xa2a786ff9148f7c88ee93372db8cbe9e94585c74'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x624e0bd3114e333375f10883b0d7621547939cd5'
  says: the holder of the default admin role
  for:
  - action
  - justification
  - what
- id: admincount
  call: '0xa2a786ff9148f7c88ee93372db8cbe9e94585c74'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: one account holds the default admin role
  for:
  - what
- id: admincode
  code: '0x624e0bd3114e333375f10883b0d7621547939cd5'
  is: empty
  says: the admin is a key, an account with no code
  for:
  - what
- id: roleadmin
  call: '0xa2a786ff9148f7c88ee93372db8cbe9e94585c74'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x369da55721ba2b3acddd63aac7d6512c3e5762a78fa01c44f423f97868330c34'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role manages the accountant role
  for:
  - action
  - justification
  - what
- id: grant
  source: '0xa2a786ff9148f7c88ee93372db8cbe9e94585c74'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 145
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the role's admin grants it
  for:
  - action
  - justification
  - what
- id: revoke
  source: '0xa2a786ff9148f7c88ee93372db8cbe9e94585c74'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 160
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the role's admin revokes it
  for:
  - action
  - what
- id: acctcount
  call: '0xa2a786ff9148f7c88ee93372db8cbe9e94585c74'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x369da55721ba2b3acddd63aac7d6512c3e5762a78fa01c44f423f97868330c34'
  is: 2
  says: two accounts hold the accountant role
  for:
  - evidence-3
- id: acct0
  call: '0xa2a786ff9148f7c88ee93372db8cbe9e94585c74'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x369da55721ba2b3acddd63aac7d6512c3e5762a78fa01c44f423f97868330c34'
  - 0
  is: '0x94a365ca808029af8db18257ecd296c16c61ac05'
  says: the first accountant
  for:
  - evidence-3
- id: acct1
  call: '0xa2a786ff9148f7c88ee93372db8cbe9e94585c74'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x369da55721ba2b3acddd63aac7d6512c3e5762a78fa01c44f423f97868330c34'
  - 1
  is: '0xf8e3961792c0a9d8bff4aac772ef35edde700416'
  says: the second accountant
  for:
  - notes
- id: acct0code
  code: '0x94a365ca808029af8db18257ecd296c16c61ac05'
  is: empty
  says: the first accountant has no code
  for:
  - notes
- id: acct1code
  code: '0xf8e3961792c0a9d8bff4aac772ef35edde700416'
  is: empty
  says: the second accountant has no code
  for:
  - notes
- id: pausetx
  tx: '0xe9f95e3e406e87ec8062ad1a0c85565ba16c268d990fce7672e0aeaf8ae78004'
  to: '0xa2a786ff9148f7c88ee93372db8cbe9e94585c74'
  ok: true
  says: the pause transaction to the router succeeded
  for:
  - evidence-2
- id: pauselog
  logs: '0xa2a786ff9148f7c88ee93372db8cbe9e94585c74'
  topic: '0x62e78cea01bee320cd4e420270b5ea74000d11b0c9f74754ebdbfc544b05a258'
  from: 24104385
  to: 24104385
  count: 1
  has: 624e0bd3114e333375f10883b0d7621547939cd5
  says: the admin's Paused event in that block
  for:
  - evidence-2
- id: starttx
  tx: '0x5b6433e95e476da8e4b791927de20b3372fe6ee2557dba319bc0d2419755718b'
  to: '0xa2a786ff9148f7c88ee93372db8cbe9e94585c74'
  ok: true
  says: a start call that succeeded
  for:
  - evidence-3
- id: feelog
  logs: '0xa2a786ff9148f7c88ee93372db8cbe9e94585c74'
  topic: '0xbf6afbaffb3b955bebbf43430bbf8eecb8d34ff86f293f592203ab5ed79c5268'
  from: 24095327
  to: 24095327
  count: 1
  has: 94a365ca808029af8db18257ecd296c16c61ac05
  says: FeePaid names accountant 0x94a3…ac05 in that start
  for:
  - evidence-3
- id: resume
  source: '0xa2a786ff9148f7c88ee93372db8cbe9e94585c74'
  file: contracts/RouterV2.sol
  lines:
  - 83
  - 90
  has: external nonReentrant onlyBridge crosschainHandling(requestId)
  says: resume is for the bridge only
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa2a786ff9148f7c88ee93372db8cbe9e94585c74'
  is: 0
  says: the router holds no ETH
  for:
  - notes
- id: book
  call: '0x78c9730279b3256655fec668644ba9e97e461005'
  fn: router(uint64)(address)
  args:
  - 1
  is: '0xa2a786ff9148f7c88ee93372db8cbe9e94585c74'
  says: the address book still names this router for chain 1
  for:
  - notes
- id: team
  source: '0xa2a786ff9148f7c88ee93372db8cbe9e94585c74'
  file: contracts/BaseRouter.sol
  line: 2
  has: Copyright (c) Eywa.Fi
  says: the verified source names Eywa.Fi
  for:
  - project
- id: team-code
  source: '0xa2a786ff9148f7c88ee93372db8cbe9e94585c74'
  file: contracts/BaseRouter.sol
  line: 80
  has: EIP712("EYWA", "1")
  says: the router's EIP-712 domain name is EYWA, a line of code, not only a comment
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a2a786ff, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-113, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17 notice; router paused (dormant), admin can unpause and grant accountant to a new key; refuter
    agreed; reviewer-note line numbers fixed after verifier'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: start->_checkSignature uses ECDSA.recover and ACCOUNTANT_ROLE (BaseRouter 140,259,262); paused()=true, sole admin EOA can unpause and grant/revoke via getRoleAdmin=0"
  claims: "53f1fcdc0be67f23fcb5e12ef6911213275378656eb7bc88944162c17bf44d99"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: start->_checkSignature uses ECDSA.recover and ACCOUNTANT_ROLE only (BaseRouter.sol:140,259,262); paused()=true, sole EOA admin can unpause and grant/revoke (getRoleAdmin=0)"
  claims: "76d7b1e6926dcee973b7f67f7f9e5514ee583e51aa107ffbc0deabfb6fd30649"
related: []
---

## What happens

Each swap started here needs an ECDSA signature from a key with the accountant role. The router is paused; its one admin key can unpause it and grant or revoke that role. An accountant whose account takes real code stops counting; an EIP-7702 delegation still works.

## Evidence

- [_checkSignature](https://etherscan.io/address/0xa2a786ff9148f7c88ee93372db8cbe9e94585c74#code) recovers v, r, s with ECDSA and requires the recovered key to hold the accountant role.
- The admin [paused](https://etherscan.io/tx/0xe9f95e3e406e87ec8062ad1a0c85565ba16c268d990fce7672e0aeaf8ae78004) the router, and it is still paused at this block.
- A [start](https://etherscan.io/tx/0x5b6433e95e476da8e4b791927de20b3372fe6ee2557dba319bc0d2419755718b) names accountant 0x94a3…ac05, one of two accountant keys, in its fee event.

## Reviewer notes

### Mechanism

start (RouterV2 lines 75-81) calls _start, which checks the op hash with the ops registrar and calls _checkSignature (BaseRouter line 140). _checkSignature builds an AccountantPermit hash over the caller, its nonce, the ops, the price and the deadline, recovers it with ECDSA from v, r, s (line 259) and requires ACCOUNTANT_ROLE (line 262). _execute carries whenNotPaused (line 181); pause and unpause are DEFAULT_ADMIN_ROLE only (lines 104-115). ACCOUNTANT_ROLE's admin role is DEFAULT_ADMIN_ROLE, held by one account with no code; it can grantRole and revokeRole. Two accounts hold ACCOUNTANT_ROLE, both with no code. The address book still returns this router for chain 1.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an accountant with code: _checkSignature (BaseRouter lines 237-263) calls only ECDSA.recover with v, r, s.
- Ruled out: a second way to start an operation: resume (RouterV2 lines 83-90) is onlyBridge and only continues operations begun on another chain.
- Ruled out: a path closed for good: the admin that paused it holds DEFAULT_ADMIN_ROLE, has no code, and unpause is its function.
- The router holds 0 ETH at the block; its token balances were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-17: #3323: the team name is backed by a line of code (the EIP-712 domain) as well as the copyright line (team-code).
- 2026-12-17: #3323 card check: the notes no longer rule out funds held, since only the ETH balance was read.
