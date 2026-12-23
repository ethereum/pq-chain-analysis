---
id: space-7b00ae36-rotate-signer-before-migrating
format: 2
title: Space NFT minting signers must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer account takes real code; the admin can replace signer keys with grantRole and
  revokeRole.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b00ae36c7485b678fe945c2dd9349eb5baf7b6b'
  name: Space
  code: verified
  code_url: https://etherscan.io/address/0xbccc209e8136cd3d3d72f11610373fb0042a5ed6#code
  proxy_of: '0xbccc209e8136cd3d3d72f11610373fb0042a5ed6'
  copies: 2
  family: e699486be5672cd01747277625bf7b84
  upgradeable: 'yes'
  admin: '0x5505ab49b83240a617fde18d4f1daab5ac691e58'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Grant SIGNER_ROLE to a new key and revoke the old one before a signer's account takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0x7b00ae36c7485b678fe945c2dd9349eb5baf7b6b'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x000000000000000000000000bccc209e8136cd3d3d72f11610373fb0042a5ed6'
  says: the proxy runs the implementation 0xbccc209e8136cd3d3d72f11610373fb0042a5ed6
  for:
  - proxy_of
  - what
- id: name
  call: '0x7b00ae36c7485b678fe945c2dd9349eb5baf7b6b'
  fn: name()(string)
  is: Spheroid SPACE
  says: the token's name is Spheroid SPACE
  for:
  - what
- id: recover
  source: '0xbccc209e8136cd3d3d72f11610373fb0042a5ed6'
  file: Space.sol
  line: 5512
  has: address signer = ecrecover(h, v, r, s);
  says: withdraw recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xbccc209e8136cd3d3d72f11610373fb0042a5ed6'
  file: Space.sol
  line: 5513
  has: _checkRole(SIGNER_ROLE, signer);
  says: the recovered address must hold SIGNER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xbccc209e8136cd3d3d72f11610373fb0042a5ed6'
  file: Space.sol
  line: 5514
  has: _mint(msg.sender, tokenId);
  says: a valid signature mints the token to the caller
  for:
  - evidence-1
  - what
- id: grant
  source: '0xbccc209e8136cd3d3d72f11610373fb0042a5ed6'
  file: Space.sol
  line: 578
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin can grant roles
  for:
  - action
  - justification
  - what
- id: roleadmin
  call: '0x7b00ae36c7485b678fe945c2dd9349eb5baf7b6b'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: SIGNER_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
  - what
- id: admin
  call: '0x7b00ae36c7485b678fe945c2dd9349eb5baf7b6b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x33BEd6737e4C97b0e40041248B51fAab137E4CA0'
  is: 'true'
  says: 0x33BE...4CA0 holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
  - what
- id: noadmincode
  code: '0x33bed6737e4c97b0e40041248b51faab137e4ca0'
  is: empty
  says: the admin is a plain account with no code
  for:
  - action
  - what
- id: paused
  call: '0x7b00ae36c7485b678fe945c2dd9349eb5baf7b6b'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - what
- id: adminslot
  storage: '0x7b00ae36c7485b678fe945c2dd9349eb5baf7b6b'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: '0x0000000000000000000000005505ab49b83240a617fde18d4f1daab5ac691e58'
  says: the proxy's upgrade admin is 0x5505ab49b83240a617fde18d4f1daab5ac691e58
  for:
  - admin
  - upgradeable
- id: upg
  source: '0x7b00ae36c7485b678fe945c2dd9349eb5baf7b6b'
  file: AdminUpgradeabilityProxy.sol
  line: 256
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy admin can upgrade the implementation
  for:
  - upgradeable
- id: implname
  source: '0xbccc209e8136cd3d3d72f11610373fb0042a5ed6'
  file: Space.sol
  line: 5455
  has: contract Space is Initializable
  says: the implementation behind this proxy is the contract Space
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-79, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Space NFT minting signers must be replaced before their accounts take real code. A stored signer
    or role holder checked with ECDSA only that the owner or role admin can replace: PQ-17 INFORMATIONAL (a migration
    notice), was LOW. Filed as confirmed. The refuter answered unsure (which accounts hold SIGNER_ROLE is not enumerable
    without logs; the card claims nothing about holders). Corrected after the gate-style name check: the card''s
    name is the implementation''s (Space), backed by a source check; a reviewer accepted both forms.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw (Space.sol:5509-5516) ecrecovers, requires SIGNER_ROLE, mints; grantRole by DEFAULT_ADMIN_ROLE rotates signers; not paused; name Space backed by implname."
  claims: "0151958b94caef7d9418702ddf7610c8136a40928bf3a6495f5aae948527d6ae"
related: []
---

## What happens

Space is an upgradeable NFT (Spheroid SPACE). Its withdraw mints a token when an ECDSA signature comes from an account holding SIGNER_ROLE. A signer whose account takes real code stops counting; an EIP-7702 delegation works. The admin can swap signers. Minting is not paused.

## Evidence

- [withdraw](https://etherscan.io/address/0xbccc209e8136cd3d3d72f11610373fb0042a5ed6#code) recovers the signer with ecrecover and requires SIGNER_ROLE before minting.

## Reviewer notes

### Mechanism

The proxy delegates to the implementation in the zos slot. withdraw (Space.sol 5509-5516) hashes chain id, token id, caller and expiry, recovers the signer with ecrecover, requires SIGNER_ROLE on it, then mints to the caller. Roles are changed by grantRole/revokeRole, callable by the role admin of SIGNER_ROLE, which is DEFAULT_ADMIN_ROLE, held by 0x33BE...4CA0 (no code). Which accounts hold SIGNER_ROLE is only in event logs and was not read.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: no ERC-1271 path: withdraw calls ecrecover directly and checks the role on the result.
- Ruled out: delegateBySig (line 3976) also recovers a token holder's signature with ECDSA, but delegate by direct call is available; it is a signed shortcut, not part of this card.
- Ruled out: holders of SIGNER_ROLE not read (event logs); value held not claimed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
