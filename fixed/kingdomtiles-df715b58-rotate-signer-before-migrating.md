---
id: kingdomtiles-df715b58-rotate-signer-before-migrating
format: 2
title: KingdomTiles mint signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Mints stop only if the signer moves to real code; the admin can grant the role to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf715b5815a735dcff31166d642a367f5405e6ef'
  name: KingdomTiles
  code: verified
  code_url: https://etherscan.io/address/0xdf715b5815a735dcff31166d642a367f5405e6ef#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfb76f41bc20292e0bba9fb5c1b0abd8174ad433e'
value:
  usd: 46
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the mint role to a new key with setRole before the current signer's account takes real code.
evidence_level: source
checks:
- id: mint
  source: '0xdf715b5815a735dcff31166d642a367f5405e6ef'
  file: contracts/KingdomTile.sol
  lines:
  - 74
  - 77
  has: _verifySignature(tokenId, to, msg.value, signature);
  says: mint checks a signature before minting
  for:
  - what
- id: recover
  source: '0xdf715b5815a735dcff31166d642a367f5405e6ef'
  file: contracts/KingdomTile.sol
  lines:
  - 168
  - 171
  has: if (!_hasRole(signer, 1)) {
  says: the recovered signer must hold role 1, else the mint reverts
  for:
  - evidence-1
  - justification
  - what
- id: setrole
  source: '0xdf715b5815a735dcff31166d642a367f5405e6ef'
  file: contracts/Roles.sol
  lines:
  - 39
  - 41
  has: function setRole(address user, uint8 role, bool status) external virtual onlyRole(0) {
  says: a role-0 holder can grant or remove any role
  for:
  - action
  - justification
- id: admin-role
  call: '0xdf715b5815a735dcff31166d642a367f5405e6ef'
  fn: getRoles(address)(bytes32)
  args:
  - '0xfb76f41bc20292e0bba9fb5c1b0abd8174ad433e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the deployer holds role 0, the admin role
  for:
  - action
  - justification
- id: signer-role
  call: '0xdf715b5815a735dcff31166d642a367f5405e6ef'
  fn: getRoles(address)(bytes32)
  args:
  - '0xcb347e359e5ef3af4d3b45f954f2a8f33ed72c55'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: this address holds role 1, the mint signer role
  for:
  - notes
- id: signer-eoa
  code: '0xcb347e359e5ef3af4d3b45f954f2a8f33ed72c55'
  is: empty
  says: the mint signer has no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0xcb347e359e5ef3af4d3b45f954f2a8f33ed72c55'
  is: 0
  says: the mint signer has sent no transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-df715b58-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: mint (KingdomTile.sol 74-77) calls _verifySignature (157-172), which recovers the signer of tokenId,
    minter, chain id and value with ECDSA (line 168) and reverts unless that address holds role 1 (line 169). setRole
    (Roles.sol 39-41) lets a role-0 holder grant or remove any role. At the block 0xcb347e35... holds role 1 (it
    has sent no transaction) and the deployer 0xfb76f41b... holds role 0. INFORMATIONAL PQ-17 (was LOW), as the
    author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass; signer recovered by plain ecrecover must hold role 1, a live EOA admin can setRole, so PQ-17 INFORMATIONAL liveness is right and the 7702 wording matches the rules."
  claims: "9799f878ae3141a7d2c324d5107070f719bffacb095c161deaafc4a53c098124"
related: []
---

## What happens

KingdomTiles mints a tile only with a signature from an address that holds the mint role. If that signer's account takes real code, its signatures stop counting and mints fail; an EIP-7702 delegation keeps working.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xdf715b5815a735dcff31166d642a367f5405e6ef#code) recovers the signer with ECDSA and requires it to hold role 1.

## Reviewer notes

### Mechanism

mint (KingdomTile.sol 74-77) calls _verifySignature (157-172), which recovers the signer of tokenId, minter, chain id and value with ECDSA (line 168) and reverts unless that address holds role 1 (line 169). setRole (Roles.sol 39-41) lets a role-0 holder grant or remove any role. At the block 0xcb347e35... holds role 1 (it has sent no transaction) and the deployer 0xfb76f41b... holds role 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: _verifySignature compares the recovered address directly (lines 168-169).
- Ruled out: a direct mint without a signature: mint always calls _verifySignature (lines 74-77).
- Ruled out: a fixed gas amount: the recovery uses Solidity's ecrecover with all gas (ECDSA.sol line 68).
- Ruled out: a voucher rechecked later: the buyer pays and mints in the same call, so no party has acted on a signature before the check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
