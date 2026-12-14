---
id: winegrower-19391ca4-rotate-signer-before-migrating
format: 2
title: WineGrower voucher signers must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: A role admin can grant or revoke the signer role; a signer that takes real code first cannot sign
  a voucher.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x19391ca492fc5994f13e0031ed5b5d9134a35d14'
  name: WineGrower
  code: verified
  code_url: https://etherscan.io/address/0x19391ca492fc5994f13e0031ed5b5d9134a35d14#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Grant SIGNER_ROLE to a new key and revoke the old one before moving that key's account to real code.
evidence_level: source
checks:
- id: code-here
  code: '0x19391ca492fc5994f13e0031ed5b5d9134a35d14'
  is: contract
  bytes: 17450
  says: 'the address runs its own 17,450 bytes of code: not a proxy and not a delegation'
  for:
  - notes
- id: recover
  source: '0x19391ca492fc5994f13e0031ed5b5d9134a35d14'
  file: WineGrower.sol
  line: 1785
  has: return ecrecover(ethSignedMessageHash, v, r, s);
  says: the voucher signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: compare
  source: '0x19391ca492fc5994f13e0031ed5b5d9134a35d14'
  file: WineGrower.sol
  line: 1768
  has: require(recoveredSigner!=address(0) && hasRole(SIGNER_ROLE, recoveredSigner),"invalid signature");
  says: the recovered account must hold SIGNER_ROLE
  for:
  - evidence-1
  - what
- id: role
  source: '0x19391ca492fc5994f13e0031ed5b5d9134a35d14'
  file: WineGrower.sol
  line: 1735
  has: bytes32 public constant SIGNER_ROLE = keccak256("SIGNER_ROLE");
  says: the signer set is the SIGNER_ROLE role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grant
  source: '0x19391ca492fc5994f13e0031ed5b5d9134a35d14'
  file: WineGrower.sol
  line: 1615
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the role admin grants or revokes the role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  call: '0x19391ca492fc5994f13e0031ed5b5d9134a35d14'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the role admin is the default admin role
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-19391ca4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''or updates its metadata, only on a voucher'' is false; updateMetadata (WineGrower.sol
    line 1757) sets any token''s URI with onlyRole(URLCHANGER_ROLE) and no signature, so the card should say that
    minting and the signed update need a SIGNER_ROLE voucher while a URLCHANGER_ROLE holder can also set metadata
    directly.; Everything else holds: the admin 0x1d293f... is a live EOA holding DEFAULT_ADMIN_ROLE, the signer
    0x0dc6... is live, and PQ-17 at INFORMATIONAL is right. (the card was edited after this answer)'
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WineGrower mints on a voucher signed by a SIGNER_ROLE holder: _recoverSigner (WineGrower.sol
    lines 1772-1786) recovers with ecrecover (line 1785) and the mint and updateMetadata_signature paths require
    hasRole(SIGNER_ROLE, recoveredSigner) (lines 1768 and 1804); grantRole (line 1615) changes the role holders.
    PQ-17, INFORMATIONAL (the row was LOW): a signer whose account takes real code cannot sign a voucher until the
    role moves to another key. The refuter objected that updateMetadata sets any token''s URI for a URLCHANGER_ROLE
    holder with no signature, so ''only on a voucher'' was false; I reworded what-1 to say minting needs the voucher
    and metadata can also be set directly, and kept the rest. Its checks (admin 0x1d293f…, signer 0x0dc6… still
    in role, no ERC-1271) stand in refute-before-edit.json.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the voucher signer is recovered with ecrecover and must hold SIGNER_ROLE (WineGrower.sol:1768,1785), and grantRole changes the role holders, so the key can be rotated."
  claims: "213d29cbdebec0fa55c3e94f4a1028b94321d8681408cd869521b43b5e12f4f3"
related: []
---

## What happens

WineGrower mints on a SIGNER_ROLE voucher, and updates metadata by voucher or directly. The voucher signer is recovered with ecrecover and the recovered account must hold the role. A role admin can grant the role to another key; a signer that takes real code cannot sign until replaced.

## Evidence

- [updateMetadata_signature](https://etherscan.io/address/0x19391ca492fc5994f13e0031ed5b5d9134a35d14#code) recovers the voucher signer and requires SIGNER_ROLE on it.
- [grantRole](https://etherscan.io/address/0x19391ca492fc5994f13e0031ed5b5d9134a35d14#code) lets the role admin grant or revoke the role.

## Reviewer notes

### Mechanism

SIGNER_ROLE is declared at WineGrower.sol line 1735. _recoverSigner (lines 1772-1786) recovers the voucher signature with ecrecover (line 1785); updateMetadata_signature (line 1764) and the mint path require hasRole(SIGNER_ROLE, recoveredSigner) (line 1768 and line 1804). grantRole (line 1615, onlyRole(getRoleAdmin(role))) writes the role, and getRoleAdmin(SIGNER_ROLE) is the default admin role.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: ecrecover is called from Solidity, which forwards all gas.
- Ruled out: An ERC-1271 path: the recovered address is checked against the role and the signer account is never asked.
- Ruled out: A signer no function replaces: grantRole and revokeRole change the role holders.
- Ruled out: A path closed for good: the mint and metadata functions have no pause or end flag in the source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
