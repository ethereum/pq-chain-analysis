---
id: preregdelnortetoken-6b70245f-signed-shortcut-lost
format: 2
title: Registrar and holders whose accounts take real code lose signed shortcuts
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a registrar or holder moves to real code, and direct calls still do the same
  acts.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b70245f8c57d0157bfe63f8eafb585ce8b8a1a2'
  name: PreRegDelNorteToken
  code: verified
  code_url: https://etherscan.io/address/0x6b70245f8c57d0157bfe63f8eafb585ce8b8a1a2#code
  copies: 2
  family: d4179b1b195f6c758c9aac9ac847dfb8
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Whitelist users with addWhitelistedUser instead of signed registration keys before the registrar's account
  moves to real code.
evidence_level: source
checks:
- id: regsig
  source: '0x6b70245f8c57d0157bfe63f8eafb585ce8b8a1a2'
  file: contracts/PreRegDelNorteToken.sol
  lines:
  - 290
  - 293
  has: recoveredSigner == registrarAddress
  says: the recovered address must equal the registrar named in the call
  for:
  - evidence-1
  - justification
  - what
- id: regok
  source: '0x6b70245f8c57d0157bfe63f8eafb585ce8b8a1a2'
  file: contracts/PreRegDelNorteToken.sol
  lines:
  - 294
  - 300
  has: '"Registrar not approved"'
  says: the named registrar must be an approved Registrar in the controller
  for:
  - evidence-1
- id: ecrec
  source: '0x6b70245f8c57d0157bfe63f8eafb585ce8b8a1a2'
  file: contracts/PreRegDelNorteToken.sol
  line: 334
  has: return ecrecover(hash, v, r, s);
  says: the registrar's signature is recovered with the ecrecover precompile only
  for:
  - evidence-1
  - what
- id: direct
  source: '0x6b70245f8c57d0157bfe63f8eafb585ce8b8a1a2'
  file: contracts/PreRegDelNorteToken.sol
  lines:
  - 140
  - 148
  has: whitelistedUsers[user] = registrationNote;
  says: an approved registrar whitelists any user by a direct call to addWhitelistedUser
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit
  source: '0x6b70245f8c57d0157bfe63f8eafb585ce8b8a1a2'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 64
  - 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit sets an allowance only when ECDSA recovers the owner
  for:
  - evidence-3
  - what
- id: approve
  source: '0x6b70245f8c57d0157bfe63f8eafb585ce8b8a1a2'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 136
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: a holder sets the same allowance by calling approve directly
  for:
  - evidence-3
  - justification
  - what
- id: ctrl
  call: '0x6b70245f8c57d0157bfe63f8eafb585ce8b8a1a2'
  fn: controller()(address)
  is: '0x710dd8346b6551f2c0afbc3c4024f6e52f26afa3'
  says: the controller that lists registrars
  for:
  - notes
- id: registrar
  call: '0x710dd8346b6551f2c0afbc3c4024f6e52f26afa3'
  fn: isOfficialEntity(string,address)(bool)
  args:
  - Registrar
  - '0xd47e4431443b9fc2a2f4c77f315547a5a605bcca'
  is: true
  says: 0xd47e... is an approved Registrar at the block
  for:
  - action
- id: regeoa
  code: '0xd47e4431443b9fc2a2f4c77f315547a5a605bcca'
  is: empty
  says: the registrar's account has no code at the block, so its signatures count today
  for:
  - notes
- id: held
  call: '0x6b70245f8c57d0157bfe63f8eafb585ce8b8a1a2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b70245f8c57d0157bfe63f8eafb585ce8b8a1a2'
  is: '199999999000000000000000000'
  says: the contract holds 199,999,999 of its own tokens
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
- who: r-6b70245f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Study LOW to INFORMATIONAL, moved to signed-shortcut-lost (PQ-19): PreReg Del Norte token''s registrar-signed
    registration and holder permit use plain ecrecover, and each act stays open by a direct call (addWhitelistedUser
    by the registrar, approve by the holder). The recovered registrar is the one named in the call and approved
    in the controller, not a stored signer. Holds /bin/bash priced. The refuter agrees; no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated key, role or owner, no ERC-1271 path exists, and the stated party can replace the key, act directly or reopen the path as the calls show; no other card covers this address."
  claims: "dfd4b3ff5968728e14afdad04caf5233b4e438fd6b1ee6449f83131107652556"
related: []
---

## What happens

Users whitelist themselves with a registrar's ECDSA signature, and holders approve spenders by ECDSA permit. A registrar or holder whose account takes real code loses that signed path; an EIP-7702 delegation keeps it. The registrar can still add users directly, and holders can still call approve.

## Evidence

- [whitelistUserWithRegKey](https://etherscan.io/address/0x6b70245f8c57d0157bfe63f8eafb585ce8b8a1a2#code) requires the ecrecover result to be a registrar the controller approves.
- [addWhitelistedUser](https://etherscan.io/address/0x6b70245f8c57d0157bfe63f8eafb585ce8b8a1a2#code) lets an approved registrar whitelist a user by a direct call.
- [permit](https://etherscan.io/address/0x6b70245f8c57d0157bfe63f8eafb585ce8b8a1a2#code) recovers the holder with ECDSA; the token's approve does the same by a direct call.

## Reviewer notes

### Mechanism

whitelistUserWithRegKey (PreRegDelNorteToken.sol 265-310) hashes the caller and this contract, recovers the signer with the ecrecover precompile (recoverSigner, line 334), requires it to equal the registrarAddress argument (291) and that the controller lists it as a Registrar (294-300), then whitelists the caller. addWhitelistedUser (140-150) does the same for any user when an approved registrar calls it directly. The inherited OpenZeppelin permit (ERC20Permit.sol 64-65) recovers the owner with ECDSA; approve (ERC20.sol 136) sets the same allowance directly. The controller at the block is 0x710dd8346b6551f2c0afbc3c4024f6e52f26afa3; it lists 0xd47e4431443b9fc2a2f4c77f315547a5a605bcca as Registrar, an account without code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a registrar or holder with code: recoverSigner and permit call only ecrecover (lines 334 and 64).
- Ruled out: a voucher checked after the user relied on it: the registration key is checked in the same call that whitelists, and the registrar can undo a whitelisting with deleteWhitelistedUser (lines 152-158).
- Ruled out: a stored signer that must be rotated: the recovered address is compared with the registrar named in the call, and an approved registrar can whitelist directly instead.
- Ruled out: breakage with nobody migrating: recoverSigner uses Solidity's ecrecover with all gas forwarded, no fixed gas amount.
- Ruled out: funds: the address holds no ETH or priced tokens; it holds 199,999,999 of its own PDTV supply, which TreasuryAdmin entities can move with executiveWithdrawTokens, not through a signed path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
