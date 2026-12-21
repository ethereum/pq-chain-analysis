---
id: tokenerc721-osroyaltyfilter-0ac06037-rotate-signer-before-migrating
format: 2
title: Mint signatures need the minter key rotated before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the minter's account takes real code; the role admin can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ac06037fc88eff4fa79378b7a5ee74b48f8b60c'
  name: TokenERC721_OSRoyaltyFilter
  code: verified
  code_url: https://etherscan.io/address/0x8a4cd3549e548bbeeb38c16e041fff040a5acabd#code
  proxy_of: '0x8a4cd3549e548bbeeb38c16e041fff040a5acabd'
  copies: 12
  family: 75bd9b71bc5723365d3df3a4f78959f3
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the minter role to a new key and revoke the old one before the minter's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x8a4cd3549e548bbeeb38c16e041fff040a5acabd'
  file: contracts/token/TokenERC721_OSRoyaltyFilter.sol
  line: 37
  has: contract TokenERC721_OSRoyaltyFilter is
  says: the contract's name
  for:
  - name
- id: verify
  source: '0x8a4cd3549e548bbeeb38c16e041fff040a5acabd'
  file: contracts/token/TokenERC721_OSRoyaltyFilter.sol
  lines:
  - 153
  - 156
  has: hasRole(MINTER_ROLE, signer)
  says: verify recovers the signer and requires the minter role
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x8a4cd3549e548bbeeb38c16e041fff040a5acabd'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: grant
  source: '0x8a4cd3549e548bbeeb38c16e041fff040a5acabd'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 150
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: grantRole is limited to the role's admin
  for:
  - action
  - justification
  - what
- id: revoke
  source: '0x8a4cd3549e548bbeeb38c16e041fff040a5acabd'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 165
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: revokeRole is limited to the role's admin
  for:
  - action
- id: count
  call: '0x0ac06037fc88eff4fa79378b7a5ee74b48f8b60c'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '1'
  says: the minter role has one member at the block
  for:
  - what
- id: member
  call: '0x0ac06037fc88eff4fa79378b7a5ee74b48f8b60c'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - 0
  is: '0x91fd9DE8Fdb1bF24241e5dC3d523aee9C6b2fa5E'
  says: the minter role's member
  for:
  - what
- id: nocode
  code: '0x91fd9de8fdb1bf24241e5dc3d523aee9c6b2fa5e'
  is: empty
  says: that member's account has no code
  for:
  - what
- id: nonce
  nonce: '0x91fd9de8fdb1bf24241e5dc3d523aee9c6b2fa5e'
  is: 87
  says: that member's account has sent 87 transactions
  for:
  - notes
- id: admin
  call: '0x0ac06037fc88eff4fa79378b7a5ee74b48f8b60c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x91fd9DE8Fdb1bF24241e5dC3d523aee9C6b2fa5E'
  is: 'true'
  says: that member holds the default admin role
  for:
  - action
  - justification
  - what
- id: roleadmin
  call: '0x0ac06037fc88eff4fa79378b7a5ee74b48f8b60c'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the minter role's admin is the default admin role
  for:
  - what
- id: mintto
  source: '0x8a4cd3549e548bbeeb38c16e041fff040a5acabd'
  file: contracts/token/TokenERC721_OSRoyaltyFilter.sol
  line: 164
  has: function mintTo(address _to, string calldata _uri) external onlyRole(MINTER_ROLE)
  says: mintTo is limited to holders of the minter role and takes no signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0ac06037, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Works until the minter''s account takes real code; the role admin can replace
    the key first.; the refuter was agree, with no objections.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (TokenERC721_OSRoyaltyFilter.sol:153-156) recovers via ecrecover and requires MINTER_ROLE; count/member/nocode/admin/roleadmin read the single minter, and mintTo (line 164) is checked."
  claims: "6e6f91a39e7731f9c3f312608ce4b2e31dd226ae45a35019cd2557f4b009a0a9"
related: []
---

## What happens

Mint requests are accepted when the recovered signer holds the minter role. The role has one member, an address with no code. The same address holds the role admin, so it can grant the role to a new key. A minter can also call mintTo, which needs the role but no signature.

## Evidence

- [verify](https://etherscan.io/address/0x8a4cd3549e548bbeeb38c16e041fff040a5acabd#code) recovers the signer and requires the minter role.

## Reviewer notes

### Mechanism

verify (check verify) recovers the signer of a mint request with ECDSA (ecrecover) and requires the minter role. count and member read the role's members; nocode and nonce read that member's account; admin and roleadmin show who can grant the role (grant, revoke).

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: verify's body (lines 153-156) calls the recovery and then the role check; no other branch is in it.
- Ruled out: mintTo (check mintto) needs the minter role and no signature, so only the signed route depends on the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
