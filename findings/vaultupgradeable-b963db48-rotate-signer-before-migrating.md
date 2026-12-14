---
id: vaultupgradeable-b963db48-rotate-signer-before-migrating
format: 2
title: Vault claim signers must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop once a signer's account takes real code; the admin can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb963db481a48eddad032e4fc59ea8d528cabd337'
  name: VaultUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0x66a97f5c50528d6ce8d93879f64e2ac8ed631886#code
  proxy_of: '0x66a97f5c50528d6ce8d93879f64e2ac8ed631886'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 12
  basis: held
activity: {}
impact: liveness
action: Replace a signer with grantRoles and revokeRoles before that signer's account moves to real code.
evidence_level: source
checks:
- id: claim
  source: '0x66a97f5c50528d6ce8d93879f64e2ac8ed631886'
  file: src/VaultUpgradeable.sol
  lines:
  - 69
  - 71
  has: _verifySignatures(claimHash, signatures_);
  says: claim checks the signatures before it transfers the tokens
  for:
  - what
- id: recover
  source: '0x66a97f5c50528d6ce8d93879f64e2ac8ed631886'
  file: src/internal/SignatureVerifierUpgradeable.sol
  line: 102
  has: ECDSA.tryRecover(digest, signs_[i].v, signs_[i].r, signs_[i].s);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x66a97f5c50528d6ce8d93879f64e2ac8ed631886'
  file: src/internal/SignatureVerifierUpgradeable.sol
  line: 106
  has: if (!hasRole(Roles.SIGNER_ROLE, recoveredAddress)) revert NotAuthorized();
  says: a recovered address without the signer role makes the claim revert
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0x66a97f5c50528d6ce8d93879f64e2ac8ed631886'
  file: src/internal/SignatureVerifierUpgradeable.sol
  line: 95
  has: if (length < _threshold) revert NotEnoughSignatures();
  says: at least threshold signatures are needed
  for:
  - justification
  - what
- id: threshold
  call: '0xb963db481a48eddad032e4fc59ea8d528cabd337'
  fn: threshold()(uint256)
  args: []
  is: 3
  says: three signatures are needed at the block
  for:
  - justification
  - what
- id: signer-count
  call: '0xb963db481a48eddad032e4fc59ea8d528cabd337'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: 3
  says: three addresses hold the signer role
  for:
  - what
- id: s1
  call: '0xb963db481a48eddad032e4fc59ea8d528cabd337'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - 0
  is: '0x4686566a4dd1f909e4cBDA278dB39895A48C7D34'
  says: first signer
  for:
  - notes
- id: s2
  call: '0xb963db481a48eddad032e4fc59ea8d528cabd337'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - 1
  is: '0xc57615c69BB40C2336e8F7F239069da066c5C96C'
  says: second signer
  for:
  - notes
- id: s3
  call: '0xb963db481a48eddad032e4fc59ea8d528cabd337'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - 2
  is: '0xe6A2a67D5e514540e42c14B7d8d99434aD6E96F9'
  says: third signer
  for:
  - notes
- id: s1-code
  code: '0x4686566a4dd1f909e4cbda278db39895a48c7d34'
  is: empty
  says: the first signer has no code
  for:
  - notes
- id: s2-code
  code: '0xc57615c69bb40c2336e8f7f239069da066c5c96c'
  is: empty
  says: the second signer has no code
  for:
  - notes
- id: s3-code
  code: '0xe6a2a67d5e514540e42c14b7d8d99434ad6e96f9'
  is: empty
  says: the third signer has no code
  for:
  - notes
- id: zero-not-signer
  call: '0xb963db481a48eddad032e4fc59ea8d528cabd337'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: address zero, what a failed recovery returns, is not a signer
  for:
  - what
- id: grant
  source: '0x66a97f5c50528d6ce8d93879f64e2ac8ed631886'
  file: src/internal/BaseUpgradeable.sol
  line: 50
  has: function grantRoles(bytes32 role, address[] calldata accounts) external onlyRole(DEFAULT_ADMIN_ROLE)
  says: the admin role holder can grant any role, the signer role included
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0x66a97f5c50528d6ce8d93879f64e2ac8ed631886'
  file: src/internal/BaseUpgradeable.sol
  line: 58
  has: function revokeRoles(bytes32 role, address[] calldata accounts) external onlyRole(DEFAULT_ADMIN_ROLE)
  says: the admin role holder can revoke any role
  for:
  - evidence-2
- id: admin-count
  call: '0xb963db481a48eddad032e4fc59ea8d528cabd337'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: one account holds the admin role
  for:
  - notes
- id: admin
  call: '0xb963db481a48eddad032e4fc59ea8d528cabd337'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x479356Eb688Da8008431ceD223C1D1AC09071c1C'
  says: the admin role holder at the block
  for:
  - action
  - evidence-2
  - justification
- id: admin-code
  code: '0x479356eb688da8008431ced223c1d1ac09071c1c'
  is: empty
  says: the admin is an account without code
  for:
  - action
- id: admin-nonce
  nonce: '0x479356eb688da8008431ced223c1d1ac09071c1c'
  min: 9
  says: the admin account has sent transactions
  for:
  - notes
- id: limit
  call: '0xb963db481a48eddad032e4fc59ea8d528cabd337'
  fn: getWithdrawableAmount()(uint256)
  args: []
  is: 1000000000000
  says: the daily claim limit is not used up at the block
  for:
  - notes
- id: price
  call: '0xb963db481a48eddad032e4fc59ea8d528cabd337'
  fn: getTokenAmount(address,uint256)(uint256)
  args:
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  - 1000000000000000000
  is: 1000000000000000000
  says: the price read on the claim path answers for USDT
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb963db481a48eddad032e4fc59ea8d528cabd337'
  is: 11522879
  says: the vault holds 11.522879 USDT
  for:
  - notes
- id: usdt-dec
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: decimals()(uint8)
  args: []
  is: 6
  says: USDT has 6 decimals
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
- who: r-b963db48, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Vault-JPY (VaultUpgradeable): a claim pays only with ECDSA signatures from all 3 of its 3 signers,
    no ERC-1271 path, so claims stop if any signer''s account takes real code; the admin, a live account without
    code (nonce 9), can swap a signer with grantRoles and revokeRoles first. Claim path open (no pause, epoch limit
    unused); holds 11.522879 USDT. INFORMATIONAL migration notice (PQ-17), re-rated from LOW. whose stays an open
    question, so the card stays a candidate. Reader correction after the pre-filing check: dropped an unchecked
    user-limit figure from the notes. Author and refuter agree.'
- who: "reader-47"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover/role (lines 102-106) with threshold 3 and signer-count 3 of code-less signers settle it; grant/revoke by a live admin (nonce 9); limit, price and no pause in source state it live."
  claims: "4b13ce67bcaeb44b5bca70538b53df3109d75d816032c5ce048ce367450dc4b3"
related: []
---

## What happens

This vault pays a claim in tokens only when enough of its signers sign it with ECDSA, and at the block it needs all three of its three signers. A signer whose account takes real code stops counting, so claims stop until the admin replaces it; an EIP-7702 delegation keeps working.

## Evidence

- [_verifySignatures](https://etherscan.io/address/0x66a97f5c50528d6ce8d93879f64e2ac8ed631886#code) recovers each signature with ECDSA and reverts unless the recovered address holds the signer role.
- [grantRoles and revokeRoles](https://etherscan.io/address/0x66a97f5c50528d6ce8d93879f64e2ac8ed631886#code) let the admin role holder add and remove signers.

## Reviewer notes

### Mechanism

claim (VaultUpgradeable.sol lines 56-77) marks the claim id used, checks the user's nonce, prices the fiat value through the fiat oracle, checks the deadline, then calls _verifySignatures (SignatureVerifierUpgradeable.sol lines 90-114). That requires at least threshold() signatures (3 at the block), recovers each with OpenZeppelin ECDSA.tryRecover over the EIP-712 digest, requires ascending addresses, and reverts NotAuthorized unless the recovered address holds SIGNER_ROLE. Three addresses hold SIGNER_ROLE, each without code. Under EIP-8151 a signer with real code recovers to zero, which holds no role, so every claim reverts while the threshold equals the number of signers. The DEFAULT_ADMIN_ROLE holder (one account without code, which has sent transactions) can grant SIGNER_ROLE to a new key and revoke the old one with grantRoles and revokeRoles (BaseUpgradeable.sol lines 50-64). Guards read at the block: threshold 3, epoch withdrawable amount 1e12 (fiat units), getTokenAmount for USDT answers, the vault holds 11.522879 USDT (6 decimals), and the claim path has no pause.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for signers with code: _verifySignatures has none, it compares only the ECDSA-recovered address with the signer role (lines 102-106).
- Ruled out: Address zero counting as a signer: hasRole(SIGNER_ROLE, 0) is false at the block.
- Ruled out: A fixed gas amount: the recovery is Solidity's ecrecover through OpenZeppelin ECDSA, which forwards all gas; nothing breaks with nobody migrating.
- Ruled out: Implementation not in use: this address is the initialized proxy with its own signers, admin and USDT; the implementation 0x66a97f5c50528d6ce8d93879f64e2ac8ed631886 is only its code.

### Questions

- Whose money is the USDT the vault pays out: the operator's treasury, or funds held for the users who claim? Nothing on chain read here shows it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
