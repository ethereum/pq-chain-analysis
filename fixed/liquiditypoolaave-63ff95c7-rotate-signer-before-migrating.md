---
id: liquiditypoolaave-63ff95c7-rotate-signer-before-migrating
format: 2
title: 'Sprinter Aave pool: replace the MPC borrow key before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the MPC key's account takes real code; the admin Safe can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x63ff95c79bf61486c600eb8af4cce4c0a9a4068b'
  name: LiquidityPoolAave
  project: sprinter
  code: verified
  code_url: https://etherscan.io/address/0x741369a8fa0ffbebd057c72462f1a66172576a71#code
  proxy_of: '0x741369a8fa0ffbebd057c72462f1a66172576a71'
  copies: 4
  family: df3a25177675339c07dc08fe0c0d2571
  upgradeable: 'yes'
  admin: '0x45b5f91af4dbeb8187e7f401ef8650831ed796c7'
value:
  usd: 12
  whose: operator
  basis: held
activity:
  txs_90d: 1273
impact: liveness
action: Replace the MPC key with setMPCAddress from the admin Safe before that key's account moves to real code.
evidence_level: source
checks:
- id: ns
  source: '0x741369a8fa0ffbebd057c72462f1a66172576a71'
  file: contracts/LiquidityPool.sol
  line: 143
  has: '"sprinter.storage.LiquidityPoolBase"'
  says: the verified source names its storage after Sprinter
  for:
  - project
  - what
- id: borrow
  source: '0x741369a8fa0ffbebd057c72462f1a66172576a71'
  file: contracts/LiquidityPool.sol
  lines:
  - 231
  - 233
  has: _validateMPCSignatureWithCaller(borrowToken, packedAmount, target, targetCallData, nonce, deadline, signature);
  says: borrow checks the MPC signature before lending
  for:
  - what
- id: recover
  source: '0x741369a8fa0ffbebd057c72462f1a66172576a71'
  file: contracts/LiquidityPool.sol
  line: 563
  has: address signer = digest.recover(signature);
  says: _validateSig recovers the borrow signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x741369a8fa0ffbebd057c72462f1a66172576a71'
  file: contracts/LiquidityPool.sol
  line: 564
  has: require(signer == $.mpcAddress, InvalidSignature());
  says: the recovered address must equal the stored MPC address
  for:
  - evidence-1
  - justification
  - what
- id: role-borrow
  source: '0x741369a8fa0ffbebd057c72462f1a66172576a71'
  file: contracts/LiquidityPool.sol
  lines:
  - 660
  - 663
  has: onlyDirectBorrower()
  says: borrowWithRole and borrowDirect lend to DIRECT_BORROW_ROLE holders without a signature
  for:
  - what
- id: setter
  source: '0x741369a8fa0ffbebd057c72462f1a66172576a71'
  file: contracts/LiquidityPool.sol
  lines:
  - 419
  - 425
  has: function setMPCAddress(address mpcAddress_) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the admin role replaces the MPC address with setMPCAddress
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mpc
  call: '0x63ff95c79bf61486c600eb8af4cce4c0a9a4068b'
  fn: mpcAddress()(address)
  is: '0x3f68d470701522f1c9bb21cf44a33dbfa8e299c2'
  says: the stored MPC key is 0x3f68...99c2 at the block
  for:
  - action
  - evidence-1
  - what
- id: mpc-code
  code: '0x3f68d470701522f1c9bb21cf44a33dbfa8e299c2'
  is: empty
  says: 'the MPC key''s account has no code: an ECDSA key controls it'
  for:
  - evidence-1
- id: admin
  call: '0x63ff95c79bf61486c600eb8af4cce4c0a9a4068b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x4ea9e682ba79bc403523c9e8d98a05eaf3810636'
  is: 'true'
  says: Safe 0x4ea9...0636 holds the admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: thr
  call: '0x4ea9e682ba79bc403523c9e8d98a05eaf3810636'
  fn: getThreshold()(uint256)
  is: '3'
  says: the admin Safe needs 3 owner signatures
  for:
  - action
  - evidence-2
- id: safe-nonce
  call: '0x4ea9e682ba79bc403523c9e8d98a05eaf3810636'
  fn: nonce()(uint256)
  is: '33'
  says: 'the admin Safe has executed 33 transactions: it is live'
  for:
  - action
- id: paused
  call: '0x63ff95c79bf61486c600eb8af4cce4c0a9a4068b'
  fn: paused()(bool)
  is: 'true'
  says: the pool is paused at the block
  for:
  - evidence-3
  - what
- id: bpaused
  call: '0x63ff95c79bf61486c600eb8af4cce4c0a9a4068b'
  fn: borrowPaused()(bool)
  is: 'true'
  says: borrowing is paused at the block
  for:
  - evidence-3
  - what
- id: bp-log
  logs: '0x63ff95c79bf61486c600eb8af4cce4c0a9a4068b'
  topic: '0x12b0cb46009c1abb88941570c13a79b411a671896ef81e3466562ee994383101'
  from: 25953117
  to: 25953117
  count: 1
  says: BorrowPaused was emitted at block 25,953,117 (2026-09-11)
  for:
  - evidence-3
  - what
- id: p-log
  logs: '0x63ff95c79bf61486c600eb8af4cce4c0a9a4068b'
  topic: '0x62e78cea01bee320cd4e420270b5ea74000d11b0c9f74754ebdbfc544b05a258'
  from: 26048227
  to: 26048227
  count: 1
  says: Paused was emitted at block 26,048,227 (2026-09-24)
  for:
  - evidence-3
  - what
- id: unpause
  source: '0x741369a8fa0ffbebd057c72462f1a66172576a71'
  file: contracts/LiquidityPool.sol
  lines:
  - 449
  - 452
  has: function unpause() external override onlyRole(PAUSER_ROLE) whenPaused() {
  says: a PAUSER_ROLE holder unpauses the pool
  for:
  - evidence-3
- id: unpause-borrow
  source: '0x741369a8fa0ffbebd057c72462f1a66172576a71'
  file: contracts/LiquidityPool.sol
  lines:
  - 439
  - 442
  has: function unpauseBorrow() external override onlyRole(WITHDRAW_PROFIT_ROLE) {
  says: a WITHDRAW_PROFIT_ROLE holder unpauses borrowing
  for:
  - evidence-3
- id: grant
  source: '0x741369a8fa0ffbebd057c72462f1a66172576a71'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 143
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: a role's admin grants that role
  for:
  - evidence-3
- id: role-admin
  call: '0x63ff95c79bf61486c600eb8af4cce4c0a9a4068b'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x5041555345525f524f4c45000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin role administers PAUSER_ROLE
  for:
  - evidence-3
- id: withdraw
  source: '0x741369a8fa0ffbebd057c72462f1a66172576a71'
  file: contracts/LiquidityPool.sol
  lines:
  - 384
  - 389
  has: onlyRole(LIQUIDITY_ADMIN_ROLE)
  says: 'only the liquidity admin withdraws deposits: the pool''s money is the operator''s'
  for:
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-63ff95c7, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Sprinter LiquidityPoolAave proxy: signed borrows (caller-bound, with a target call) need ECDSA
    from the stored MPC key 0x3f68 (no code, nonce 0); role borrows are a different act and need a role grant, so
    not the automation ruling; admin Safe can setMPCAddress; paused since 2026-09 but restartable. LOW -> INFORMATIONAL
    PQ-17, liveness, whose operator. Refuter agreed.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team sprinter rests on `ns`: contracts/LiquidityPool.sol lines 143-143: ERC7201Helper.validateStorageLocation(STORAGE_LOCATION, \"sprinter.storage.LiquidityPoolBa..."
  claims: "4b1f7bf08cb3cf51ede76519773ee960ddcaaac1c64d48ac38e0b569e13ffbb7"
related: []
---

## What happens

Sprinter's Aave pool runs a signed borrow only if ECDSA recovers its stored MPC key; role holders borrow without one. If that key's account takes real code, signed borrows stop until the admin Safe sets a new key; an EIP-7702 delegation keeps working. Borrowing has been paused since September 2026.

## Evidence

- [_validateSig](https://etherscan.io/address/0x741369a8fa0ffbebd057c72462f1a66172576a71#code) recovers each borrow signature with ECDSA and requires the stored MPC key 0x3f68…99c2, which has no code.
- [setMPCAddress](https://etherscan.io/address/0x741369a8fa0ffbebd057c72462f1a66172576a71#code) replaces that key; the admin role is held by a Safe needing 3 signatures.
- Borrows were paused on 2026-09-11 and the pool on [2026-09-24](https://etherscan.io/tx/0x03a21ff5513c89f323cfab58a6543aad6e900ba6037a2108244027ab3b0d91bd); the admin can grant the unpause roles.

## Reviewer notes

### Mechanism

borrow, borrowMany, borrowAndSwap and borrowAndSwapMany (LiquidityPool.sol, e.g. line 233) build an EIP-712 digest over the caller, tokens, amounts, target, calldata, nonce and deadline and call _validateSig (lines 561-568), which recovers it with OpenZeppelin ECDSA and requires the result to equal the stored mpcAddress (0x3f68d470701522f1c9bb21cf44a33dbfa8e299c2, no code, nonce 0). There is no ERC-1271 branch on this path. setMPCAddress (lines 419-425, DEFAULT_ADMIN_ROLE) replaces the key; that role is held by Safe 0x4ea9e682ba79bc403523c9e8d98a05eaf3810636 (threshold 3, nonce 33), which also owns the ProxyAdmin. Under EIP-8151 a recovery of an account with real code returns nothing, so signed borrows revert until a new key is set. At the block the pool is paused (Paused at block 26,048,227, 2026-09-24) and borrows are paused (BorrowPaused at block 25,953,117, 2026-09-11). To restart it, grantRole lets the admin give itself PAUSER_ROLE and WITHDRAW_PROFIT_ROLE (role admin 0x00), whose holders call unpause and unpauseBorrow. Deposits are withdrawn only by LIQUIDITY_ADMIN_ROLE and profit by WITHDRAW_PROFIT_ROLE: the pool's money is the operator's.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for the MPC key: _validateSig (lines 561-568) only recovers with ECDSA and compares.
- Ruled out: the pool's own isValidSignature (lines 732-741): it asks a signer with code through ERC-1271 first; its signerAddress 0x83b8d2ea...c1d6 is a Safe with real code, so EIP-8151 changes nothing there.
- Ruled out: a direct path for the same act: borrowWithRole and borrowDirect need DIRECT_BORROW_ROLE and make no target call (lines 247-267, 660-663); they are not the MPC key's act.
- Ruled out: a path closed for good: paused and borrowPaused are true at the block, but the live admin Safe can grant the pauser and profit roles and unpause.
- Ruled out: a break with nobody migrating: OpenZeppelin ECDSA calls the precompile with no fixed gas amount; no replays are listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
