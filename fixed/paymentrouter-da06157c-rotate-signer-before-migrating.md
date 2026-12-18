---
id: paymentrouter-da06157c-rotate-signer-before-migrating
format: 2
title: Crypa payment router stops taking invoices if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the admin can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda06157c68c6dd6cbd2a744f5ad3dc1ac4d594a1'
  name: PaymentRouter
  project: crypa
  code: verified
  code_url: https://etherscan.io/address/0xda06157c68c6dd6cbd2a744f5ad3dc1ac4d594a1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the backend signer role to a new key and revoke the old one before moving the signer's account to
  real code.
evidence_level: source
checks:
- id: recover
  source: '0xda06157c68c6dd6cbd2a744f5ad3dc1ac4d594a1'
  file: src/PaymentRouter.sol
  line: 532
  has: address signer = ECDSA.recover(digest, signature);
  says: the invoice signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: rolecheck
  source: '0xda06157c68c6dd6cbd2a744f5ad3dc1ac4d594a1'
  file: src/PaymentRouter.sol
  line: 533
  has: if (!hasRole(BACKEND_SIGNER_ROLE, signer)) revert InvalidInvoiceSigner();
  says: the payment reverts unless the recovered address holds the backend signer role
  for:
  - evidence-1
  - justification
  - what
- id: swaprecover
  source: '0xda06157c68c6dd6cbd2a744f5ad3dc1ac4d594a1'
  file: src/PaymentRouter.sol
  line: 505
  has: address signer = ECDSA.recover(digest, signature);
  says: the swap invoice signer is recovered with ECDSA too
  for:
  - what
- id: swaprolecheck
  source: '0xda06157c68c6dd6cbd2a744f5ad3dc1ac4d594a1'
  file: src/PaymentRouter.sol
  line: 506
  has: if (!hasRole(BACKEND_SIGNER_ROLE, signer)) revert InvalidInvoiceSigner();
  says: the swap payment needs the same role
  for:
  - what
- id: grant
  source: '0xda06157c68c6dd6cbd2a744f5ad3dc1ac4d594a1'
  file: node_modules/@openzeppelin/contracts/access/AccessControl.sol
  line: 122
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: the role's admin can grant it to a new key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0xda06157c68c6dd6cbd2a744f5ad3dc1ac4d594a1'
  file: node_modules/@openzeppelin/contracts/access/AccessControl.sol
  line: 137
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: the role's admin can revoke the old key
  for:
  - action
  - evidence-2
- id: roleadmin
  call: '0xda06157c68c6dd6cbd2a744f5ad3dc1ac4d594a1'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x5c67b8c913d0f255c2d6d14806b4047779a458f6238dd55f161b8fd6c49ced1d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the backend signer role is managed by DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminhas
  call: '0xda06157c68c6dd6cbd2a744f5ad3dc1ac4d594a1'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x12298511168711f4b74c89cf4908f3a487267ad7'
  is: true
  says: 0x1229…7ad7 holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincode
  code: '0x12298511168711f4b74c89cf4908f3a487267ad7'
  is: empty
  says: the admin is an account without code
  for:
  - notes
- id: signerhas
  call: '0xda06157c68c6dd6cbd2a744f5ad3dc1ac4d594a1'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x5c67b8c913d0f255c2d6d14806b4047779a458f6238dd55f161b8fd6c49ced1d'
  - '0x58806ddc5fef431aafeb523204e929edda47d00d'
  is: true
  says: the constructor's backend signer still holds the role
  for:
  - notes
- id: signercode
  code: '0x58806ddc5fef431aafeb523204e929edda47d00d'
  is: empty
  says: the backend signer has no code at the block
  for:
  - notes
- id: deployer
  call: '0xda06157c68c6dd6cbd2a744f5ad3dc1ac4d594a1'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xd2da697b93b29adbe864ce3c10d03c45375e3c46'
  is: false
  says: the deployer no longer holds the admin role
  for:
  - notes
- id: paused
  call: '0xda06157c68c6dd6cbd2a744f5ad3dc1ac4d594a1'
  fn: paused()(bool)
  is: false
  says: the router is not paused at the block
  for:
  - evidence-2
- id: hotkey
  source: '0xda06157c68c6dd6cbd2a744f5ad3dc1ac4d594a1'
  file: src/PaymentRouter.sol
  lines:
  - 55
  - 56
  has: Held by the backend service hot key
  says: the source says the signer role is the team's backend key, rotated by revoking and granting
  for:
  - action
- id: author
  source: '0xda06157c68c6dd6cbd2a744f5ad3dc1ac4d594a1'
  file: src/PaymentRouter.sol
  line: 18
  has: /// @author Crypa
  says: the verified source names Crypa as its author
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
- who: r-da06157c, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: Crypa PaymentRouter settles invoices signed by a BACKEND_SIGNER_ROLE key; the admin
    can grant and revoke the role. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "c1bffde693dd6fa50b84d0cb7679b47e61dca51b0df1b2662ade7940fc6c7d3e"
related: []
---

## What happens

This router settles a payment only with an invoice signed by an account that holds its backend signer role. If that account moves to real code, its invoices stop counting until the admin grants the role to another key; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xda06157c68c6dd6cbd2a744f5ad3dc1ac4d594a1#code) recovers the invoice signer with ECDSA and reverts unless it holds the backend signer role.
- The role is granted and revoked by the [admin](https://etherscan.io/address/0x12298511168711f4b74c89cf4908f3a487267ad7), which holds the admin role at the block; the router is not paused.

## Reviewer notes

### Mechanism

payNative, payERC20 and payERC20WithPermit call _verifyAndConsume (lines 519-536); payERC20Swap and payERC20SwapWithPermit call _verifyAndConsumeSwap (lines 492-509). Both hash the invoice with EIP-712, recover the signer with OpenZeppelin ECDSA.recover and revert with InvalidInvoiceSigner unless hasRole(BACKEND_SIGNER_ROLE, signer). The role's admin role is DEFAULT_ADMIN_ROLE (getRoleAdmin returns 0), so a DEFAULT_ADMIN_ROLE holder rotates the signer with grantRole and revokeRole (AccessControl lines 122 and 137). Guards on the path at block 26,438,999: whenNotPaused holds (paused() is false); nonReentrant is a lock; deadline, payer, invoiceId and payoutWallet blocklist depend on the invoice; the swap path needs swapRouter non-zero (it is set) and an allowed settlement token. The constructor's backend signer 0x58806ddc5fef431aafeb523204e929edda47d00d still holds the role and has no code. The deployer 0xd2da697b93b29adbe864ce3c10d03c45375e3c46 no longer holds the admin role; 0x12298511168711f4b74c89cf4908f3a487267ad7 holds DEFAULT_ADMIN_ROLE, PAUSER_ROLE and BLOCKLIST_MANAGER_ROLE, has no code and nonce 0, so it is presumed live. The router forwards every payment in the same transaction and keeps nothing by design.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifyAndConsume and _verifyAndConsumeSwap call only ECDSA.recover and hasRole (lines 505-506, 532-533).
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover (ECDSA.sol line 148), which forwards all gas.
- Ruled out: a stored key nobody can replace: the role admin is DEFAULT_ADMIN_ROLE and an account without code holds it at the block.
- Ruled out: the token permits in payERC20WithPermit and payERC20SwapWithPermit: they are the token's own checks, wrapped in try/catch, and the payment still needs an allowance.
- Ruled out: the deployer as admin: hasRole(DEFAULT_ADMIN_ROLE, 0xd2da697b93b29adbe864ce3c10d03c45375e3c46) is false at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
