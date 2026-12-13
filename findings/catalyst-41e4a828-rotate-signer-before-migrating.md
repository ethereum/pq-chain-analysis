---
id: catalyst-41e4a828-rotate-signer-before-migrating
format: 2
title: Catalyst claims stop if the claim signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer key's account takes real code; the admin Safe can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x41e4a828630dd4729fc010e9483cd900bb37fc79'
  name: Catalyst
  project: yuga-labs
  code: verified
  code_url: https://etherscan.io/address/0xc98211c38cc355b3ada0f34fde8553ede9442a77#code
  proxy_of: '0xc98211c38cc355b3ada0f34fde8553ede9442a77'
  copies: 2
  family: dfab9ed8e9067fa2a8535a3034aa7d13
  upgradeable: 'yes'
  admin: '0xac40822f757a8c85e72cb82d0eae0cb7bdd6ca40'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 418
impact: liveness
action: Have the admin Safe call setSigner with a new key before the current signer's account moves to real code.
evidence_level: source
checks:
- id: verify
  source: '0xc98211c38cc355b3ada0f34fde8553ede9442a77'
  file: contracts/contracts-upgradeable/Catalyst.sol
  lines:
  - 104
  - 106
  has: if (!_verify(msg.sender, nonce, amount, signature)) {
  says: claimCatalysts reverts unless the signature verifies for the caller, nonce and amount
  for:
  - evidence-1
  - what
  - whose
- id: cmp
  source: '0xc98211c38cc355b3ada0f34fde8553ede9442a77'
  file: contracts/contracts-upgradeable/Catalyst.sol
  line: 134
  has: signer ==
  says: the recovered address is compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xc98211c38cc355b3ada0f34fde8553ede9442a77'
  file: contracts/contracts-upgradeable/Catalyst.sol
  line: 137
  has: .recover(signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xc98211c38cc355b3ada0f34fde8553ede9442a77'
  file: contracts/contracts-upgradeable/Catalyst.sol
  line: 117
  has: _mint(msg.sender, currentIndex + i);
  says: a valid claim mints tokens to the caller
  for:
  - evidence-1
  - what
  - whose
- id: setsigner
  source: '0xc98211c38cc355b3ada0f34fde8553ede9442a77'
  file: contracts/contracts-upgradeable/Catalyst.sol
  lines:
  - 183
  - 189
  has: function setSigner(address signer_) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the admin role can replace the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: upgrade
  source: '0xc98211c38cc355b3ada0f34fde8553ede9442a77'
  file: contracts/contracts-upgradeable/Catalyst.sol
  lines:
  - 289
  - 291
  has: internal virtual override onlyRole(DEFAULT_ADMIN_ROLE) {}
  says: upgrades are authorised by the admin role
  for:
  - admin
- id: team
  source: '0xc98211c38cc355b3ada0f34fde8553ede9442a77'
  file: contracts/contracts-upgradeable/Catalyst.sol
  lines:
  - 19
  - 21
  has: Y u g a
  says: the verified source's banner names Yuga Labs
  for:
  - project
  - what
- id: signer
  call: '0x41e4a828630dd4729fc010e9483cd900bb37fc79'
  fn: signer()(address)
  is: '0x155e46665a89f8282dbbea3daf5b4236250bdcdf'
  says: the stored claim signer at the block
  for:
  - action
  - what
- id: signercode
  code: '0x155e46665a89f8282dbbea3daf5b4236250bdcdf'
  is: empty
  says: the signer has no code at the block, so it signs today
  for:
  - evidence-2
- id: admin
  call: '0x41e4a828630dd4729fc010e9483cd900bb37fc79'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xac40822f757a8c85e72cb82d0eae0cb7bdd6ca40'
  says: the admin role's member
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
- id: admincount
  call: '0x41e4a828630dd4729fc010e9483cd900bb37fc79'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: the admin role has one member
  for:
  - admin
  - evidence-2
- id: safe
  call: '0xac40822f757a8c85e72cb82d0eae0cb7bdd6ca40'
  fn: VERSION()(string)
  is: 1.4.1
  says: the admin is a Safe 1.4.1
  for:
  - evidence-2
  - what
- id: threshold
  call: '0xac40822f757a8c85e72cb82d0eae0cb7bdd6ca40'
  fn: getThreshold()(uint256)
  is: 3
  says: the Safe needs 3 owner signatures
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-41e4a828, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Yuga Labs Catalyst: both claim functions mint only when ECDSA recovers the one stored signer (codeless,
    presumed live), with no ERC-1271 path; the sole admin-role member, a 3-of-4 Safe, can replace it with setSigner.
    INFORMATIONAL PQ-17. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimCatalysts/claimKingCatalyst compare ECDSA recover with stored signer (Catalyst.sol:127-150); setSigner admin-only (183-189); node: signer no code, admin Safe 1.4.1, threshold 3"
  claims: "24d3b559d714f85b160b06dff96a984b07d5dd366f3f59046abde5f594600fca"
related: []
---

## What happens

Yuga Labs' Catalyst NFT mints tokens to a caller only with a claim signed by one stored signer key, checked with ECDSA. If that signer's account moves to real code, claims fail until the admin Safe sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [claimCatalysts](https://etherscan.io/address/0x41e4a828630dd4729fc010e9483cd900bb37fc79#code) mints only when ECDSA recovers the stored signer; setSigner, open to the admin role, replaces it.
- The admin role's one member is a [Safe](https://etherscan.io/address/0xac40822f757a8c85e72cb82d0eae0cb7bdd6ca40) with threshold 3; the signer has no code at the block.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy for Catalyst 1.2.0 (UUPS). claimCatalysts and claimKingCatalyst call _verify / _verifyKingCatalyst, which hash the caller with the nonce and amount (or the token id), apply the eth-signed prefix and compare ECDSA recover with the stored signer (lines 127-150); a mismatch reverts with MismatchedSignature. On success the token(s) are minted to the caller. setSigner (lines 183-189, DEFAULT_ADMIN_ROLE, refuses zero) replaces the signer; _authorizeUpgrade (lines 289-291) is gated by the same role. At block 26,438,999 the signer is 0x155e...bdcdf, with no code and nonce 0; the role's only member is a Safe 1.4.1 with threshold 3. Nothing pauses the claim functions, so the signed path is open.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _verify and _verifyKingCatalyst only compare an ECDSA recovery with the stored signer (lines 134-137, 146-149).
- Ruled out: a direct path without a signature: no other function mints Catalysts to a caller; the admin can only replace the signer or upgrade.
- Ruled out: a rated rechecked signature: a claim signature is checked in the same call that mints, and the admin can void every outstanding one at any time by setSigner, so the signer migrating adds nothing that cannot already be taken back.
- Ruled out: breaking by itself: the recovery goes through the ecrecover builtin with all gas forwarded, no fixed gas amount; the dossier lists no replays.
- Ruled out: an unused address: the proxy is initialized (signer and admin set) and had 418 transactions in the 90 days to the block per the study's data.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
