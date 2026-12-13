---
id: wbantokenwithpermit-e20b9e24-rotate-signer-before-migrating
format: 2
title: Minter role holders must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: A minter signature stops counting if its signer takes real code; the default admin can grant the
  role to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe20b9e246db5a0d21bf9209e4858bc9a3ff7a034'
  name: WBANTokenWithPermit
  code: verified
  code_url: https://etherscan.io/address/0x7a654d7baa1445b55f626d07e5816ce5bd2d853c#code
  proxy_of: '0x7a654d7baa1445b55f626d07e5816ce5bd2d853c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5b558024dfa4a79db4ade9784d194ed9c63bec31'
value:
  usd: 45
  basis: held
activity: {}
impact: liveness
action: Grant the minter role to a new key before a minter's account moves to real code, then revoke the old key.
evidence_level: source
checks:
- id: rec
  source: '0x7a654d7baa1445b55f626d07e5816ce5bd2d853c'
  file: contracts/WBANToken.sol
  lines:
  - 109
  - 110
  has: ecrecover(hash, v, r, s)
  says: the signer is recovered with ecrecover and must hold the minter role
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x7a654d7baa1445b55f626d07e5816ce5bd2d853c'
  file: contracts/WBANToken.sol
  line: 51
  has: _checkSignature(hash, v, r, s);
  says: minting calls the signature check before _mint
  for:
  - what
- id: grant
  source: '0x7a654d7baa1445b55f626d07e5816ce5bd2d853c'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 148
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin can grant a role
  for:
  - action
  - justification
  - what
- id: adminrole
  call: '0xe20b9e246db5a0d21bf9209e4858bc9a3ff7a034'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the minter role's admin is the default admin role
  for:
  - action
  - justification
  - what
- id: owneradmin
  call: '0xe20b9e246db5a0d21bf9209e4858bc9a3ff7a034'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xFD1Dc8Bf39Bc0e373068746787c1296a5aEF31Ee'
  is: true
  says: owner() holds the default admin role
  for:
  - action
  - justification
  - what
- id: ownereoa
  code: '0xfd1dc8bf39bc0e373068746787c1296a5aef31ee'
  is: empty
  says: the default admin account has no code
  for:
  - what
- id: implslot
  storage: '0xe20b9e246db5a0d21bf9209e4858bc9a3ff7a034'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000007a654d7baa1445b55f626d07e5816ce5bd2d853c'
  says: the EIP-1967 implementation slot names 0x7a654d7b
  for:
  - proxy_of
- id: adminslot
  storage: '0xe20b9e246db5a0d21bf9209e4858bc9a3ff7a034'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000005b558024dfa4a79db4ade9784d194ed9c63bec31'
  says: the EIP-1967 admin slot names 0x5b558024
  for:
  - admin
- id: paused
  call: '0xe20b9e246db5a0d21bf9209e4858bc9a3ff7a034'
  fn: paused()(bool)
  args: []
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: guard
  source: '0x7a654d7baa1445b55f626d07e5816ce5bd2d853c'
  file: contracts/WBANToken.sol
  line: 44
  has: require(!paused()
  says: mintWithReceipt reverts when paused
  for:
  - what
- id: ownerminter
  call: '0xe20b9e246db5a0d21bf9209e4858bc9a3ff7a034'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xFD1Dc8Bf39Bc0e373068746787c1296a5aEF31Ee'
  is: false
  says: owner() does not hold the minter role
  for:
  - notes
- id: revoke
  source: '0x7a654d7baa1445b55f626d07e5816ce5bd2d853c'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin can revoke a role
  line: 161
  for:
  - action
  - what
- id: owner
  call: '0xe20b9e246db5a0d21bf9209e4858bc9a3ff7a034'
  fn: owner()(address)
  args: []
  is: '0xFD1Dc8Bf39Bc0e373068746787c1296a5aEF31Ee'
  says: owner() is 0xFD1D…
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
- who: r-e20b9e24, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-43, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL: the mint-with-receipt entry checks an ECDSA signer for a
    role the owner can manage; paused() is false; who holds the minter role is not read (candidate).'
- who: "reader-43"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithReceipt (WBANToken.sol:44-51) is gated only by !paused (false at block) and receipt reuse; _checkSignature (109-110) uses ecrecover plus MINTER_ROLE, no ERC-1271 or other mint path."
  claims: "03af36c894a41db478f23c720849a7eab2b613b1c383a1e5ea76dbcf23e25434"
related: []
---

## What happens

Minting needs an ECDSA signature whose recovered address holds the minter role. The token is not paused. A minter whose account takes real code stops counting, since the check only uses ecrecover. The default admin role administers the minter role; owner() holds it, and that account has no code.

## Evidence

- [_checkSignature](https://etherscan.io/address/0x7a654d7baa1445b55f626d07e5816ce5bd2d853c#code) recovers the signer with ecrecover and requires the minter role.

## Reviewer notes

### Mechanism

mint, guard, rec: mintWithReceipt requires not paused, then recovers with ecrecover and requires the minter role. adminrole, owneradmin, owner, ownereoa, grant, revoke: the default admin role administers the minter role and owner() holds it. implslot, adminslot: EIP-1967 proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ownerminter: owner() does not hold the minter role at the block.
- Ruled out: rec: no ERC-1271 call in the signature check.

### Questions

- Which account holds the minter role? Nothing read shows one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
