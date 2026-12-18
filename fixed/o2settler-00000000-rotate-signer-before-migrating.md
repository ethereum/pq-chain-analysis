---
id: o2settler-00000000-rotate-signer-before-migrating
format: 2
title: O2Settler quote fills stop if its solver key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a solver moves its account to real code; the admin can add a new solver first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00000000046534fc66d46673efd54583bf8f38cd'
  name: O2Settler
  code: verified
  code_url: https://etherscan.io/address/0x000000005b9e4116edc618fea7235160fec4d2ad#code
  proxy_of: '0x000000005b9e4116edc618fea7235160fec4d2ad'
  copies: 2
  family: 4f56d5f1a61d1d50a2f964a3d07e3756
  upgradeable: 'yes'
value:
  usd: 7238
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new solver key with addSolver before moving the current solver's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x000000005b9e4116edc618fea7235160fec4d2ad'
  file: contracts/O2Settler.sol
  lines:
  - 218
  - 228
  has: SOLVER_ROLE,
  says: fillQuote recovers the quote signer with ECDSA and reverts with BadSignature unless it holds the solver
    role
  for:
  - evidence-1
  - justification
  - what
- id: caller
  source: '0x000000005b9e4116edc618fea7235160fec4d2ad'
  file: contracts/O2Settler.sol
  lines:
  - 206
  - 208
  has: if (msg.sender != caller) {
  says: only the caller named in the quote can fill it
  for:
  - what
- id: add
  source: '0x000000005b9e4116edc618fea7235160fec4d2ad'
  file: contracts/O2Settler.sol
  lines:
  - 97
  - 100
  has: function addSolver(address solver) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the admin grants the solver role to a new key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x000000005b9e4116edc618fea7235160fec4d2ad'
  file: contracts/O2Settler.sol
  lines:
  - 102
  - 106
  has: _revokeRole(SOLVER_ROLE, solver);
  says: the admin revokes the solver role from a key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pull-pay
  source: '0x000000005b9e4116edc618fea7235160fec4d2ad'
  file: contracts/O2Settler.sol
  lines:
  - 247
  - 257
  has: SafeTransferLib.safeTransfer(
  says: a fill pulls tokenIn from the caller and pays tokenOut from the contract's own balance in the same call
  for:
  - whose
- id: withdraw
  source: '0x000000005b9e4116edc618fea7235160fec4d2ad'
  file: contracts/O2Settler.sol
  lines:
  - 171
  - 181
  has: function withdrawErc20(
  says: the admin can withdraw any token the contract holds
  for:
  - whose
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x00000000046534fc66d46673efd54583bf8f38cd'
  is: '2657418790000000000'
  says: the settler holds about 2.66 WETH of inventory
  for:
  - whose
- id: impl
  storage: '0x00000000046534fc66d46673efd54583bf8f38cd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000000000005b9e4116edc618fea7235160fec4d2ad'
  says: the proxy runs the O2Settler implementation
  for:
  - notes
- id: init
  storage: '0x00000000046534fc66d46673efd54583bf8f38cd'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy has been initialized, so roles were granted
  for:
  - notes
- id: solver-role
  call: '0x00000000046534fc66d46673efd54583bf8f38cd'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0ca87275d169c8ebebebf4aab9c6c710c7681b39422556e90b16a44c68ee4e46'
  - '0x705b622f58d542c0a67c89559a318eb54debe342'
  is: 'true'
  says: the initial solver still holds the solver role
  for:
  - notes
- id: solver-eoa
  code: '0x705b622f58d542c0a67c89559a318eb54debe342'
  is: empty
  says: the solver has no code
  for:
  - notes
- id: admin-safe
  call: '0x00000000046534fc66d46673efd54583bf8f38cd'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x8306c4fdf54e2e0099316f9d93469a1a5f8ca2b0'
  is: 'true'
  says: the Safe holds DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: admin-safe-code
  code: '0x8306c4fdf54e2e0099316f9d93469a1a5f8ca2b0'
  is: contract
  says: the admin is a contract (a Safe proxy)
  for:
  - notes
- id: admin-safe-tx
  tx: '0x5d0aaed859519f18600a3c5a30f5142896a897afb3ae892e1288536d62724e68'
  to: '0x8306c4fdf54e2e0099316f9d93469a1a5f8ca2b0'
  ok: true
  says: the admin Safe executed a transaction (the revocation of the earlier admins)
  for:
  - notes
- id: old-admin-revoked
  call: '0x00000000046534fc66d46673efd54583bf8f38cd'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x45aa9ff818ffaca57ca31b1c624b2a8cbf5b417e'
  is: 'false'
  says: the initial admin no longer holds the admin role
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00000000, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-28, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17), candidate. The O2Settler proxy (implementation
    0x5b9e4116) fills a quote only when its ECDSA signer holds the solver role, with all gas forwarded and the fill
    settled in the same call (not PQ-15); the admin can add a solver with addSolver. The reader answered the author''s
    first question with the refuter''s checks: the solver 0x705b622f has no code, and the admin role belongs to
    the Safe 0x8306c4fd, which has acted on chain (it revoked the deployer''s admin). Open: which team runs it,
    so project stays empty. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fillQuote (O2Settler.sol:218-228) requires an ECDSA signer holding SOLVER_ROLE; the admin Safe can grant it with addSolver (lines 97-100), and both roles were read on the node"
  claims: "ce8d62708811b828169a04347f5d41c56182423f40688a7930763a8294d33a39"
related: []
---

## What happens

This settler fills a trade only when its quote carries an ECDSA signature from an address holding the solver role. If every solver moves its account to real code, fills stop until the admin adds a new solver; an EIP-7702 delegation keeps working.

## Evidence

- [fillQuote](https://etherscan.io/address/0x000000005b9e4116edc618fea7235160fec4d2ad#code) recovers the quote's signer with ECDSA and reverts unless it holds the solver role.
- The [admin](https://etherscan.io/address/0x000000005b9e4116edc618fea7235160fec4d2ad#code) can grant and revoke the solver role with addSolver and removeSolver.

## Reviewer notes

### Mechanism

The proxy delegates to O2Settler (EIP-1967 slot, initialized). fillQuote (lines 190-260) checks the caller, chain id, verifying contract, expiry and replay, then recovers the signer of the 236-byte quote header with Solady ECDSA.recoverCalldata and reverts with BadSignature unless hasRole(SOLVER_ROLE, signer) (lines 218-228). It then pulls tokenIn from the caller and pays tokenOut from the contract's own balance to the recipient (lines 247-257). isValidSignature (lines 131-144) answers ERC-1271 for this contract by the same test, so any off-chain order signed on its behalf also stops counting for a solver with real code. addSolver and removeSolver (lines 97-106) are DEFAULT_ADMIN_ROLE only; grantRole and revokeRole do the same. The admin acts by direct calls, so the admin moving to real code breaks nothing here. At the block the solver role is held by 0x705b622f (no code), and the admin role by the Safe 0x8306c4fd, which has executed transactions (it revoked the deployer's admin role), so the admin can add a solver.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a solver with code: fillQuote only recovers with ECDSA (lines 218-228).
- Ruled out: a fixed gas amount: Solady's recovery forwards all gas to the precompile (ECDSA.sol staticcall(gas(), 1, ...)).
- Ruled out: a direct path: no function fills a quote without the solver's signature; rebalance by a solver or admin only moves funds to the messenger.
- Ruled out: an unused implementation: the address is a proxy whose initializer has run (slot value 1); the implementation itself is locked (initializers disabled).

### Questions

- Which team runs this settler? The verified source does not name it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
