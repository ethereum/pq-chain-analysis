---
id: candidecheckout-f1fa6c35-rotate-signer-before-migrating
format: 2
title: Checkout stops taking payments if its invoice signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the invoice signer moves to real code; its admin can grant the role to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf1fa6c355e52581974bf743a634b58c1da91a213'
  name: CandideCheckout
  code: verified
  code_url: https://etherscan.io/address/0xf1fa6c355e52581974bf743a634b58c1da91a213#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Grant the signature validator role to a new key and revoke the old one before moving the signing account
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf1fa6c355e52581974bf743a634b58c1da91a213'
  file: contracts/CandideCheckout.sol
  line: 48
  has: address signer = ECDSA.recover(messageHash, signature);
  says: the ETH payInvoice recovers the invoice signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xf1fa6c355e52581974bf743a634b58c1da91a213'
  file: contracts/CandideCheckout.sol
  lines:
  - 49
  - 50
  has: 'require(signer == signatureValidator, "UNAUTHORIZED: you don''t have permission to pay this invoice");'
  says: the recovered signer must equal the first member of the validator role, else the payment reverts
  for:
  - evidence-1
  - justification
  - what
- id: tokenpay
  source: '0xf1fa6c355e52581974bf743a634b58c1da91a213'
  file: contracts/CandideCheckout.sol
  lines:
  - 66
  - 68
  has: address signatureValidator = getRoleMember(SIGNATURE_VALIDATOR_ROLE, 0);
  says: the token payInvoice makes the same check
  for:
  - evidence-1
  - what
- id: withdraw
  source: '0xf1fa6c355e52581974bf743a634b58c1da91a213'
  file: contracts/CandideCheckout.sol
  lines:
  - 23
  - 24
  has: 'require(hasRole(DEFAULT_ADMIN_ROLE, _msgSender()), "UNAUTHORIZED: must have admin role to withdraw");'
  says: only the admin withdraws what the checkout holds, by direct call
  for:
  - what
  - whose
- id: rotate
  source: '0xf1fa6c355e52581974bf743a634b58c1da91a213'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 145
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the role's admin grants a role by direct call
  for:
  - action
  - justification
  - what
- id: revoke
  source: '0xf1fa6c355e52581974bf743a634b58c1da91a213'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 160
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the role's admin revokes a role by direct call
  for:
  - action
- id: validator
  call: '0xf1fa6c355e52581974bf743a634b58c1da91a213'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xa0676e3482f3a21166b479e00984122b48fe6479d7af6289193b79935a2ad4c4'
  - 0
  is: '0x0ebdfcb82941b2ed4e94e1d2c22688f4096388e3'
  says: the first validator role member is 0x0ebd...88e3
  for:
  - action
  - what
- id: count
  call: '0xf1fa6c355e52581974bf743a634b58c1da91a213'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xa0676e3482f3a21166b479e00984122b48fe6479d7af6289193b79935a2ad4c4'
  is: 1
  says: the validator role has one member
  for:
  - what
- id: admin
  call: '0xf1fa6c355e52581974bf743a634b58c1da91a213'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x0ebdfcb82941b2ed4e94e1d2c22688f4096388e3'
  says: the same account holds the default admin role
  for:
  - action
  - justification
  - what
  - whose
- id: roleadmin
  call: '0xf1fa6c355e52581974bf743a634b58c1da91a213'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xa0676e3482f3a21166b479e00984122b48fe6479d7af6289193b79935a2ad4c4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the validator role
  for:
  - action
  - justification
  - what
- id: signercode
  code: '0x0ebdfcb82941b2ed4e94e1d2c22688f4096388e3'
  is: empty
  says: the validator key's account has no code at the block
  for:
  - what
- id: paytx
  tx: '0x1b7a73591e1ca36a50e23dd0bf3f499a43583eebecf479aea2e6951e6080e51b'
  to: '0xf1fa6c355e52581974bf743a634b58c1da91a213'
  ok: true
  says: a payInvoice call to this checkout succeeded
  for:
  - evidence-2
- id: validatorthen
  call: '0xf1fa6c355e52581974bf743a634b58c1da91a213'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xa0676e3482f3a21166b479e00984122b48fe6479d7af6289193b79935a2ad4c4'
  - 0
  is: '0x0ebdfcb82941b2ed4e94e1d2c22688f4096388e3'
  at: 26326212
  says: the validator was the same key just before that payment
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f1fa6c35, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CandideCheckout: both payInvoice functions require an OpenZeppelin ECDSA signature from the validator
    role''s single member (no ERC-1271 path); that key is also the only admin, a live account, which can move the
    role and withdraw by direct calls, so a migration ends payments but locks nothing. PQ-17 migration notice, INFORMATIONAL
    (was LOW). Refuter agreed; no corrections. Not filed: a payment transaction used 57,143 of a 57,953 gas limit,
    a possible sender-gas-limits lead with no replay on record.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; ECDSA-only check of a key the holder or a live admin controls, an INFORMATIONAL notice"
  claims: "3e9f144f5b343e0bd7a2a047e05804f1620bbad6bcb50cfcfc86d8295687eb04"
related: []
---

## What happens

This checkout takes an invoice payment only with an ECDSA signature from the one key in its validator role. If that key's account moves to real code, every payment reverts; an EIP-7702 delegation keeps working. The same key is the admin, which can replace it and withdraw funds by direct call.

## Evidence

- The [verified source](https://etherscan.io/address/0xf1fa6c355e52581974bf743a634b58c1da91a213#code) recovers each invoice signature with ECDSA and requires it to match the first validator role member.
- A [real payment](https://etherscan.io/tx/0x1b7a73591e1ca36a50e23dd0bf3f499a43583eebecf479aea2e6951e6080e51b) passed this check with the validator key's signature.

## Reviewer notes

### Mechanism

Both payInvoice functions (CandideCheckout.sol lines 39-74) hash the invoice, recover the signer with OpenZeppelin ECDSA.recover (which calls ecrecover forwarding all gas) and require it to equal getRoleMember(SIGNATURE_VALIDATOR_ROLE, 0). At the block the role has one member, 0x0ebd...88e3, an account without code (nonce 14), which also holds DEFAULT_ADMIN_ROLE, the admin role of the validator role. Under EIP-8151 a validator account with real code recovers nothing, so every payInvoice reverts. The admin rotates by grantRole then revokeRole (AccessControl lines 145, 160); EnumerableSet's swap-and-pop puts the new key at index 0. These are direct calls checked on msg.sender, so they keep working even after the admin account has real code, as does withdraw (lines 23-37).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a validator with code: payInvoice has none (lines 48-50, 66-68).
- Ruled out: funds locked: withdraw of ETH and tokens is admin-only by direct call, with no signature (lines 23-37).
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin, which forwards all gas (ECDSA.sol line 139).
- Ruled out: beside this notice, a possible sender-gas-limits issue: payment tx 0x1b7a7359... used 57,143 of its 57,953 gas limit, 810 gas of headroom against about 3,100 more per recovery under EIP-8151; the dossier lists no replay, so it is not filed here and needs its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
