---
id: tiereddrop-7b0ce4d8-rotate-signer-before-migrating
format: 2
title: Signed claims rely on a minter-role key that must not move to real code
status: candidate
severity: INFORMATIONAL
justification: A signed claim must recover to a minter-role holder; the role admin can replace that holder.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b0ce4d8c389e5e4e394df3266fd5bf25c8aa7e0'
  name: TieredDrop
  code: verified
  code_url: https://etherscan.io/address/0x7b0ce4d8c389e5e4e394df3266fd5bf25c8aa7e0#code
  copies: 2
  family: dca22a9e50f3a9b7079178229fe93304
  admin: '0xda4966870a9b4ce849c2011a007a896b7f212b70'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the minter role to a new key and revoke it from the current one before that account takes real code.
evidence_level: source
checks:
- id: claim-fn
  source: '0x7b0ce4d8c389e5e4e394df3266fd5bf25c8aa7e0'
  file: contracts/tiered-drop/TieredDrop.sol
  has: function claimWithSignature(
  says: the claim function takes a request and a signature
  line: 238
  for:
  - evidence-1
- id: claim-proc
  source: '0x7b0ce4d8c389e5e4e394df3266fd5bf25c8aa7e0'
  file: contracts/tiered-drop/TieredDrop.sol
  has: signer = _processRequest(_req, _signature);
  says: the claim function processes the request and signature
  line: 264
  for:
  - evidence-1
  - what
- id: recover
  source: '0x7b0ce4d8c389e5e4e394df3266fd5bf25c8aa7e0'
  file: contracts/extension/SignatureActionUpgradeable.sol
  has: signer = _recoverAddress(_req, _signature);
  says: verify recovers the signer from the signature
  line: 29
  for:
  - what
- id: recover-impl
  source: '0x7b0ce4d8c389e5e4e394df3266fd5bf25c8aa7e0'
  file: contracts/extension/SignatureActionUpgradeable.sol
  has: .recover(_signature);
  says: the recovery is an ECDSA recover of the typed-data hash
  line: 57
  for:
  - what
- id: auth
  source: '0x7b0ce4d8c389e5e4e394df3266fd5bf25c8aa7e0'
  file: contracts/extension/SignatureActionUpgradeable.sol
  has: _isAuthorizedSigner(signer);
  says: verify asks whether the recovered address is authorized
  line: 30
  for:
  - what
- id: auth-role
  source: '0x7b0ce4d8c389e5e4e394df3266fd5bf25c8aa7e0'
  file: contracts/tiered-drop/TieredDrop.sol
  has: return hasRole(minterRole, _signer);
  says: an address is authorized when it holds the minter role
  line: 519
  for:
  - evidence-1
  - justification
  - what
- id: role-id
  source: '0x7b0ce4d8c389e5e4e394df3266fd5bf25c8aa7e0'
  file: contracts/tiered-drop/TieredDrop.sol
  has: keccak256("MINTER_ROLE")
  says: the minter role id is the hash of MINTER_ROLE
  line: 131
  for:
  - what
- id: role-set
  source: '0x7b0ce4d8c389e5e4e394df3266fd5bf25c8aa7e0'
  file: contracts/tiered-drop/TieredDrop.sol
  has: minterRole = _minterRole;
  says: the stored minter role id is set from it
  line: 150
  for:
  - what
- id: grant-fn
  source: '0x7b0ce4d8c389e5e4e394df3266fd5bf25c8aa7e0'
  file: contracts/extension/Permissions.sol
  has: function grantRole(bytes32 role, address account)
  says: grantRole header
  line: 79
  for:
  - notes
- id: grant-guard
  source: '0x7b0ce4d8c389e5e4e394df3266fd5bf25c8aa7e0'
  file: contracts/extension/Permissions.sol
  has: _checkRole(_getRoleAdmin[role], msg.sender);
  says: grantRole requires the caller to hold the role's admin role
  line: 80
  for:
  - action
  - justification
- id: revoke-fn
  source: '0x7b0ce4d8c389e5e4e394df3266fd5bf25c8aa7e0'
  file: contracts/extension/Permissions.sol
  has: function revokeRole(bytes32 role, address account)
  says: revokeRole header
  line: 95
  for:
  - notes
- id: revoke-guard
  source: '0x7b0ce4d8c389e5e4e394df3266fd5bf25c8aa7e0'
  file: contracts/extension/Permissions.sol
  has: _checkRole(_getRoleAdmin[role], msg.sender);
  says: revokeRole requires the caller to hold the role's admin role
  line: 96
  for:
  - action
  - justification
- id: count
  call: '0x7b0ce4d8c389e5e4e394df3266fd5bf25c8aa7e0'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: 1
  says: the minter role has 1 member at the block
  for:
  - action
  - what
- id: member
  call: '0x7b0ce4d8c389e5e4e394df3266fd5bf25c8aa7e0'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - 0
  is: '0xda4966870a9b4ce849c2011a007a896b7f212b70'
  says: the first minter role member is this account
  for:
  - what
- id: has
  call: '0x7b0ce4d8c389e5e4e394df3266fd5bf25c8aa7e0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xda4966870a9b4ce849c2011a007a896b7f212b70'
  is: true
  says: this account holds the minter role at the block
  for:
  - action
  - what
- id: admin-role
  call: '0x7b0ce4d8c389e5e4e394df3266fd5bf25c8aa7e0'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the minter role's admin role is the default admin role
  for:
  - action
  - justification
- id: admin-has
  call: '0x7b0ce4d8c389e5e4e394df3266fd5bf25c8aa7e0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xda4966870a9b4ce849c2011a007a896b7f212b70'
  is: true
  says: the same account holds the default admin role
  for:
  - action
  - justification
- id: signer-code
  code: '0xda4966870a9b4ce849c2011a007a896b7f212b70'
  is: empty
  says: that account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0xda4966870a9b4ce849c2011a007a896b7f212b70'
  min: 1
  says: that account has sent transactions
  for:
  - what
- id: probe
  call: '0x7b0ce4d8c389e5e4e394df3266fd5bf25c8aa7e0'
  data: '0x7a70a89500000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '!Tokens'
  says: a probe claim for 1 token reverts with !Tokens
  for:
  - what
- id: next-mint
  call: '0x7b0ce4d8c389e5e4e394df3266fd5bf25c8aa7e0'
  fn: nextTokenIdToMint()(uint256)
  is: 0
  says: nextTokenIdToMint reads 0
  for:
  - what
- id: probe-line
  source: '0x7b0ce4d8c389e5e4e394df3266fd5bf25c8aa7e0'
  file: contracts/tiered-drop/TieredDrop.sol
  has: revert("!Tokens");
  says: the claim reverts with !Tokens when the tokens run out
  line: 260
  for:
  - what
- id: next-fn
  source: '0x7b0ce4d8c389e5e4e394df3266fd5bf25c8aa7e0'
  file: contracts/tiered-drop/TieredDrop.sol
  has: function nextTokenIdToMint()
  says: nextTokenIdToMint header
  line: 566
  for:
  - what
- id: supply
  call: '0x7b0ce4d8c389e5e4e394df3266fd5bf25c8aa7e0'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x7b0ce4d8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A signed claim must recover to a minter-role holder; the role admin can
    replace that holder. (candidate); the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: claimWithSignature (TieredDrop.sol:264) runs verify, which needs hasRole(minterRole) (519); 1 member, no code, nonce 49; probe !Tokens and next 0 are stated."
  claims: "41d642175ff0c37a000e83183ec989a1bdcdd7c462aac2c8e0142e5596052a58"
related: []
---

## What happens

A claim must recover to an account holding the minter role. The minter role has 1 member, an account with no code that has sent transactions. A probe claim reverts with "!Tokens"; nextTokenIdToMint reads 0. If that account takes real code, its signatures stop recovering to it.

## Evidence

- [claimWithSignature](https://etherscan.io/address/0x7b0ce4d8c389e5e4e394df3266fd5bf25c8aa7e0#code) processes the request and signature; the recovered address must hold the minter role.

## Reviewer notes

### Mechanism

claim-proc runs verify (recover, auth), which asks auth-role; grant-guard and revoke-guard show who can change role holders.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: member and admin-has read the same account at the block.

### Questions

- Whether a claim can pass its other guards (an unused uid, a valid time window, tokens left once a minter lazy mints) was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
