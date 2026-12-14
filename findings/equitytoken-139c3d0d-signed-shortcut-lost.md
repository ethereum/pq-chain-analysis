---
id: equitytoken-139c3d0d-signed-shortcut-lost
format: 2
title: SBET holders whose accounts take real code lose the permit shortcut
status: confirmed
severity: INFORMATIONAL
justification: Permit accepts only ECDSA; a holder that moves to real code still approves directly, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x139c3d0d52c58fd1ea10b44981aaf21976f7ff51'
  name: EquityToken
  project: superstate
  code: verified
  code_url: https://etherscan.io/address/0x06e8b4c4a622a4d83013aa2b208fe36d3742ae18#code
  proxy_of: '0x06e8b4c4a622a4d83013aa2b208fe36d3742ae18'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd9f6455e46869853ae7c970467805f9de117c781'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve instead of permit before their accounts take real code, or add ERC-1271 to permit.
evidence_level: source
checks:
- id: name
  call: '0x139c3d0d52c58fd1ea10b44981aaf21976f7ff51'
  fn: name()(string)
  is: SharpLink Gaming, Inc.
  says: the token's name read through the proxy
  for:
  - what
- id: permit
  source: '0x06e8b4c4a622a4d83013aa2b208fe36d3742ae18'
  file: protocol/token/src/equity/v1.4.0/EquityTokenV1_4_0.sol
  lines:
  - 4509
  - 4523
  has: if (_isValidSignature(owner, digest, v, r, s)) {
  says: permit checks only the deadline and the signature, then approves
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x06e8b4c4a622a4d83013aa2b208fe36d3742ae18'
  file: protocol/token/src/equity/v1.4.0/EquityTokenV1_4_0.sol
  line: 4579
  has: ECDSA.tryRecover(digest, v, r, s);
  says: the signature is recovered with ECDSA only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x06e8b4c4a622a4d83013aa2b208fe36d3742ae18'
  file: protocol/token/src/equity/v1.4.0/EquityTokenV1_4_0.sol
  line: 4583
  has: if (recoveredSigner != signer) revert BadSignatory();
  says: the recovered address must be the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x06e8b4c4a622a4d83013aa2b208fe36d3742ae18'
  file: protocol/token/src/equity/v1.4.0/EquityTokenV1_4_0.sol
  lines:
  - 5859
  - 5862
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x06e8b4c4a622a4d83013aa2b208fe36d3742ae18'
  has: 1626ba7e
  absent: true
  says: the implementation never asks ERC-1271 isValidSignature
  for:
  - notes
- id: supply
  call: '0x139c3d0d52c58fd1ea10b44981aaf21976f7ff51'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - what
- id: mint
  source: '0x06e8b4c4a622a4d83013aa2b208fe36d3742ae18'
  file: protocol/token/src/equity/v1.4.0/EquityTokenV1_4_0.sol
  lines:
  - 7256
  - 7260
  has: _requireAuth();
  says: mint is gated by _requireAuth
  for:
  - what
- id: auth
  source: '0x06e8b4c4a622a4d83013aa2b208fe36d3742ae18'
  file: protocol/token/src/equity/v1.4.0/EquityTokenV1_4_0.sol
  line: 7470
  has: if (msg.sender != owner()) revert Unauthorized();
  says: _requireAuth lets only the owner through
  for:
  - what
- id: owner
  call: '0x139c3d0d52c58fd1ea10b44981aaf21976f7ff51'
  fn: owner()(address)
  is: '0x1dAfD7d93bA789aDd75faAbae88376C393450806'
  says: the token's owner at the block
  for:
  - what
- id: ownereoa
  code: '0x1dafd7d93ba789add75faabae88376c393450806'
  is: empty
  says: the owner is an account with no code
  for:
  - what
- id: adminowner
  call: '0xd9f6455e46869853ae7c970467805f9de117c781'
  fn: owner()(address)
  is: '0x1dAfD7d93bA789aDd75faAbae88376C393450806'
  says: the proxy admin is owned by the same account
  for:
  - notes
- id: team
  source: '0x06e8b4c4a622a4d83013aa2b208fe36d3742ae18'
  file: protocol/token/src/equity/v1.4.0/EquityTokenV1_4_0.sol
  line: 7323
  has: Superstate tokens
  says: the verified source names Superstate as the token's maker
  for:
  - project
- id: symbol
  call: '0x139c3d0d52c58fd1ea10b44981aaf21976f7ff51'
  fn: symbol()(string)
  is: SBET
  says: the token's symbol is SBET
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
- who: r-139c3d0d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SharpLink Gaming SBET proxy (Superstate EquityToken): permit accepts only ECDSA, no ERC-1271; a holder
    whose account takes real code loses permit and keeps approve. INFORMATIONAL PQ-19; live (supply 0 at the block;
    the live owner key can mint). Refuter agreed, including the project slug superstate; after verification a symbol
    check was added.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (EquityTokenV1_4_0.sol:4509-4523) recovers with ECDSA only (4579, 4583), no 1271 in bytecode; approve (5859) keeps the direct path; card says live, supply 0, owner can mint"
  claims: "e556c140ecc215734923ad86ea3647ca9b109117f2617e133ccc6fb3f5dc3c3b"
related: []
---

## What happens

SharpLink's share token lets a holder approve a spender by ECDSA permit or by calling approve. Permit has no pause or allowlist guard and is live; a holder whose account takes real code loses it (an EIP-7702 delegation keeps it). No shares exist at the block; the owner can mint them.

## Evidence

- [permit](https://etherscan.io/address/0x06e8b4c4a622a4d83013aa2b208fe36d3742ae18#code) recovers the owner's address with ECDSA only and reverts unless it matches.
- [approve](https://etherscan.io/address/0x06e8b4c4a622a4d83013aa2b208fe36d3742ae18#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (lines 4509-4523) checks the deadline, builds the EIP-712 digest with the owner's nonce and calls _isValidSignature, which runs ECDSA.tryRecover on (v, r, s) (line 4579) and reverts unless the recovered address equals owner (line 4583); then it increments the nonce and calls _approve. No pause, accounting pause or allowlist check is on this path. approve (lines 5859-5862) sets the caller's allowance directly. totalSupply is 0 at the block; mint (lines 7256-7260) is owner-only through _requireAuth (line 7470). The owner and the proxy admin's owner are the same account, which has no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation's runtime code has no 0x1626ba7e selector and _isValidSignature asks no contract.
- Ruled out: an unused implementation: this proxy is initialized (name, owner and version read through it), and the implementation behind it is not filed.
- Ruled out: a rated issue: no gas amount is fixed for the recovery (OpenZeppelin tryRecover calls ecrecover with all gas), and no signature is checked later than the call that uses it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
