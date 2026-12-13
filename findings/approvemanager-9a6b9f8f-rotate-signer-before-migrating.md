---
id: approvemanager-9a6b9f8f-rotate-signer-before-migrating
format: 2
title: Trade router stops if its authorizer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the authorizer's account takes real code, and the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a6b9f8fe863d7ca1977d934ad93f6c729868582'
  name: ApproveManager
  code: verified
  code_url: https://etherscan.io/address/0x9a6b9f8fe863d7ca1977d934ad93f6c729868582#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3b7753939f71c47097f14f4b22c898f5a1403fd8'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 77
impact: liveness
action: Call setAuthorizer with a new key before the authorizer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x9a6b9f8fe863d7ca1977d934ad93f6c729868582'
  file: src/ApproveManager.sol
  line: 277
  has: if (ECDSA.recover(digest, authorization) != authorizer) revert Unauthorized();
  says: each order's authorization is recovered with ECDSA and must equal the stored authorizer
  for:
  - evidence-1
  - justification
  - what
- id: exec
  source: '0x9a6b9f8fe863d7ca1977d934ad93f6c729868582'
  file: src/ApproveManager.sol
  line: 246
  has: return _execute(order, execution, authorization, false);
  says: execute runs every order through _execute, which checks the authorizer
  for:
  - evidence-1
  - what
- id: execasync
  source: '0x9a6b9f8fe863d7ca1977d934ad93f6c729868582'
  file: src/ApproveManager.sol
  line: 256
  has: return _execute(order, execution, authorization, true);
  says: executeAsync runs every order through the same _execute check
  for:
  - evidence-1
  - what
- id: setter
  source: '0x9a6b9f8fe863d7ca1977d934ad93f6c729868582'
  file: src/ApproveManager.sol
  lines:
  - 169
  - 172
  has: authorizer = newAuthorizer;
  says: setAuthorizer, owner only, replaces the authorizer at once
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setterowner
  source: '0x9a6b9f8fe863d7ca1977d934ad93f6c729868582'
  file: src/ApproveManager.sol
  line: 169
  has: function setAuthorizer(address newAuthorizer) external onlyOwner nonReentrant {
  says: only the owner can call setAuthorizer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x9a6b9f8fe863d7ca1977d934ad93f6c729868582'
  fn: owner()(address)
  is: '0x3b7753939f71c47097f14f4b22c898f5a1403fd8'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - what
- id: ownercode
  code: '0x3b7753939f71c47097f14f4b22c898f5a1403fd8'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x3b7753939f71c47097f14f4b22c898f5a1403fd8'
  is: 4
  says: the owner account has sent 4 transactions
  for:
  - notes
- id: authorizer
  call: '0x9a6b9f8fe863d7ca1977d934ad93f6c729868582'
  fn: authorizer()(address)
  is: '0x2b59da56d582ba4a4ce2c93e91e7874a69ee5e55'
  says: the authorizer key at the block
  for:
  - what
- id: authcode
  code: '0x2b59da56d582ba4a4ce2c93e91e7874a69ee5e55'
  is: empty
  says: the authorizer account has no code at the block
  for:
  - notes
- id: paused
  call: '0x9a6b9f8fe863d7ca1977d934ad93f6c729868582'
  fn: paused()(bool)
  is: false
  says: the router is not paused at the block
  for:
  - what
- id: pausable
  source: '0x9a6b9f8fe863d7ca1977d934ad93f6c729868582'
  file: src/ApproveManager.sol
  line: 128
  has: function setPaused(bool value) external onlyOwner nonReentrant {
  says: the owner can pause or unpause the router
  for:
  - what
- id: notpaused
  source: '0x9a6b9f8fe863d7ca1977d934ad93f6c729868582'
  file: src/ApproveManager.sol
  line: 243
  has: whenNotPaused
  says: execute only runs while the router is not paused
  for:
  - what
- id: payer
  source: '0x9a6b9f8fe863d7ca1977d934ad93f6c729868582'
  file: src/ApproveManager.sol
  line: 266
  has: order.payer != msg.sender
  says: the payer of an order must be its sender
  for:
  - whose
- id: pull
  source: '0x9a6b9f8fe863d7ca1977d934ad93f6c729868582'
  file: src/ApproveManager.sol
  line: 313
  has: token.safeTransferFrom(msg.sender, address(routerManager), net);
  says: the order's input tokens are taken from the sender's own balance
  for:
  - whose
- id: tx
  tx: '0x1cf70e3aff85d789bec27b3f009d2db45a53d9d74116d34598ef08a2dce072e3'
  to: '0x9a6b9f8fe863d7ca1977d934ad93f6c729868582'
  ok: true
  says: a call of execute to the router that succeeded in November 2026
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9a6b9f8fe863d7ca1977d934ad93f6c729868582'
  is: 0
  says: the router holds no ETH at the block
  for:
  - notes
- id: rescue
  source: '0x9a6b9f8fe863d7ca1977d934ad93f6c729868582'
  file: src/ApproveManager.sol
  line: 146
  has: function rescueFunds(address token, address recipient, uint256 amount) external onlyOwner nonReentrant {
  says: the owner can move out any ETH or token the router holds
  for:
  - notes
- id: bal-wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9a6b9f8fe863d7ca1977d934ad93f6c729868582'
  is: 0
  says: the router holds none of this token, which it received before
  for:
  - notes
- id: bal-nvdaon
  call: '0x2d1f7226bd1f780af6b9a49dcc0ae00e8df4bdee'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9a6b9f8fe863d7ca1977d934ad93f6c729868582'
  is: 0
  says: the router holds none of this token, which it received before
  for:
  - notes
- id: bal-paxg
  call: '0x45804880de22913dafe09f4980848ece6ecbaf78'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9a6b9f8fe863d7ca1977d934ad93f6c729868582'
  is: 0
  says: the router holds none of this token, which it received before
  for:
  - notes
- id: bal-mcdon
  call: '0x4c82c8cd9a218612dce60b156b73a36705645e3b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9a6b9f8fe863d7ca1977d934ad93f6c729868582'
  is: 0
  says: the router holds none of this token, which it received before
  for:
  - notes
- id: bal-xaut
  call: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9a6b9f8fe863d7ca1977d934ad93f6c729868582'
  is: 0
  says: the router holds none of this token, which it received before
  for:
  - notes
- id: bal-aave
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9a6b9f8fe863d7ca1977d934ad93f6c729868582'
  is: 0
  says: the router holds none of this token, which it received before
  for:
  - notes
- id: bal-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9a6b9f8fe863d7ca1977d934ad93f6c729868582'
  is: 0
  says: the router holds none of this token, which it received before
  for:
  - notes
- id: bal-googlon
  call: '0xba47214edd2bb43099611b208f75e4b42fdcfedc'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9a6b9f8fe863d7ca1977d934ad93f6c729868582'
  is: 0
  says: the router holds none of this token, which it received before
  for:
  - notes
- id: bal-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9a6b9f8fe863d7ca1977d934ad93f6c729868582'
  is: 0
  says: the router holds none of this token, which it received before
  for:
  - notes
- id: bal-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9a6b9f8fe863d7ca1977d934ad93f6c729868582'
  is: 0
  says: the router holds none of this token, which it received before
  for:
  - notes
- id: bal-ondo
  call: '0xfaba6f8e4a5e8ab82f62fe7c39859fa577269be3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9a6b9f8fe863d7ca1977d934ad93f6c729868582'
  is: 0
  says: the router holds none of this token, which it received before
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9a6b9f8f, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ApproveManager: every execute or executeAsync order needs an ECDSA signature matching the stored
    authorizer, with no ERC-1271 path; the owner, a live account, replaces it with setAuthorizer at once. Confirmed
    INFORMATIONAL PQ-17, live: not paused, an execute succeeded at block 26,340,964. whose users: the payer must
    be the sender and tokens come from the sender''s balance. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _execute requires ECDSA.recover == authorizer (ApproveManager.sol:277); owner-only setAuthorizer (169-178) replaces it; paused() false and a Nov 2026 execute tx show the path live"
  claims: "c8e40b0b4d3bf8cd86b2bb593f37b75640ea2b2bfa659154912f71c9eb5ba274"
related: []
---

## What happens

Each trade or bridge order here needs an ECDSA signature from one stored authorizer key. The path is live: not paused, though the owner can pause it. If that key's account takes real code, every order reverts until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [execute and executeAsync](https://etherscan.io/address/0x9a6b9f8fe863d7ca1977d934ad93f6c729868582#code) recover the order's authorization with ECDSA and revert unless it equals the stored authorizer.
- [setAuthorizer](https://etherscan.io/address/0x9a6b9f8fe863d7ca1977d934ad93f6c729868582#code) lets the [owner](https://etherscan.io/address/0x3b7753939f71c47097f14f4b22c898f5a1403fd8), an account without code, replace the authorizer at once.
- A [trade](https://etherscan.io/tx/0x1cf70e3aff85d789bec27b3f009d2db45a53d9d74116d34598ef08a2dce072e3) through execute succeeded in November 2026.

## Reviewer notes

### Mechanism

execute and executeAsync (both whenNotPaused) call _execute. It checks the order (payer is the sender, deadline, an allowed target and spender), builds an EIP-712 digest with configNonce, and requires ECDSA.recover(digest, authorization) == authorizer (line 277); otherwise Unauthorized. It then pulls the sender's input tokens into the RouterManager it deployed, runs the allowed call and pays out within the same transaction. setAuthorizer (onlyOwner, lines 169-178) replaces the authorizer at once and bumps configNonce; applyConfiguration can also replace it after a 2-day schedule. Under EIP-8151, once the authorizer's account has real code, ecrecover returns nothing, recover reverts, and every order fails until the owner sets a new key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an authorizer with code: _execute has none; it uses ECDSA.recover only (line 277).
- Ruled out: a direct path without a signature: execute and executeAsync are the only order entry points and both go through the authorizer check; no owner function runs orders.
- Ruled out: dormancy: not paused at the block, no pending configuration, and execute succeeded in transaction 0x1cf70e3a in November 2026.
- Ruled out: locked funds: the router holds no ETH and none of the 11 tokens it received (balanceOf at the block); funds move in and out within one transaction, and the owner's rescueFunds can move out anything left.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all remaining gas, so the change does not break it by itself.
- Ruled out: a proxy: the address runs its own code; no copies are listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
