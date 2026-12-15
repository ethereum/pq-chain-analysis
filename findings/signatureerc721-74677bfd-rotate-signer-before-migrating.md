---
id: signatureerc721-74677bfd-rotate-signer-before-migrating
format: 2
title: NFT voucher mints stop if the voucher signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code; the owner can grant the signer role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x74677bfdd1d1f8a8719832dae448b0d51cfba24a'
  name: SignatureERC721
  code: verified
  code_url: https://etherscan.io/address/0x07d2bf02c760b7606edd5df3d71c7ab1fd6972f6#code
  proxy_of: '0x07d2bf02c760b7606edd5df3d71c7ab1fd6972f6'
  copies: 1
  upgradeable: 'no'
  admin: '0x28a07e90f8fa8a8cf33cc46a32396f32e6bd798f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the signer role to a new key and revoke the old one before the signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x74677bfdd1d1f8a8719832dae448b0d51cfba24a'
  file: contracts/mint-voucher/MintVoucherVerification.sol
  line: 94
  has: address recoveredSigner = ECDSA.recover(digest, signature);
  says: the voucher's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x74677bfdd1d1f8a8719832dae448b0d51cfba24a'
  file: contracts/mint-voucher/MintVoucherVerification.sol
  line: 96
  has: if (!hasRole(SIGNER_ROLE, recoveredSigner)) {
  says: the recovered address must hold SIGNER_ROLE or the mint reverts
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x74677bfdd1d1f8a8719832dae448b0d51cfba24a'
  file: contracts/platform/nft/SignatureERC721.sol
  line: 43
  has: _mintWithVoucher(voucher, signature);
  says: mintWithVoucher mints through the voucher check
  for:
  - what
- id: grant
  source: '0x74677bfdd1d1f8a8719832dae448b0d51cfba24a'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 144
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the role's admin can grant the signer role to a new key
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  source: '0x74677bfdd1d1f8a8719832dae448b0d51cfba24a'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 159
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the role's admin can revoke the old signer
  for:
  - action
  - evidence-2
- id: adminrole
  source: '0x74677bfdd1d1f8a8719832dae448b0d51cfba24a'
  file: contracts/platform/nft/common/Helper.sol
  line: 60
  has: function grantAdminRole(address account) external onlyOwner {
  says: the owner can grant DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: roleadmin
  call: '0x74677bfdd1d1f8a8719832dae448b0d51cfba24a'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: SIGNER_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
- id: owner
  call: '0x74677bfdd1d1f8a8719832dae448b0d51cfba24a'
  fn: owner()(address)
  is: '0x28a07e90f8fa8a8cf33cc46a32396f32e6bd798f'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0x28a07e90f8fa8a8cf33cc46a32396f32e6bd798f'
  is: empty
  says: the owner is an account without code
  for:
  - justification
- id: owner-nonce
  nonce: '0x28a07e90f8fa8a8cf33cc46a32396f32e6bd798f'
  min: 110
  says: the owner has sent transactions, so its key is live
  for:
  - justification
- id: signer
  call: '0x74677bfdd1d1f8a8719832dae448b0d51cfba24a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x04145f87661c39f5cec77681a8379b3c4cb4f0b5'
  is: true
  says: 0x04145f87 holds SIGNER_ROLE at the block
  for:
  - what
- id: signer-code
  code: '0x04145f87661c39f5cec77681a8379b3c4cb4f0b5'
  is: empty
  says: the signer account has no code today
  for:
  - notes
- id: admin
  call: '0x74677bfdd1d1f8a8719832dae448b0d51cfba24a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x4b227e2eb3f39d4ee23938c430821d80dc15a2d5'
  is: true
  says: 0x4b227e2e holds DEFAULT_ADMIN_ROLE at the block
  for:
  - notes
- id: name
  call: '0x74677bfdd1d1f8a8719832dae448b0d51cfba24a'
  fn: name()(string)
  is: Wabi Sabi Pass
  says: the collection's name
  for:
  - what
- id: supply
  call: '0x74677bfdd1d1f8a8719832dae448b0d51cfba24a'
  fn: currentSupply()(uint128)
  is: 17
  says: 17 tokens minted at the block
  for:
  - notes
- id: nofixedgas
  source: '0x74677bfdd1d1f8a8719832dae448b0d51cfba24a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover with no ERC-1271 branch and no fixed gas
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
- who: r-74677bfd, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SignatureERC721 (Wabi Sabi Pass) mints through mintWithVoucher, which recovers the voucher''s
    signer with plain ecrecover (no ERC-1271 path) and requires SIGNER_ROLE; the signer holding it has no code and
    has never sent a transaction (presumed live). Vouchers, new or unredeemed, stop working only if that account
    moves to real code: a migration notice, INFORMATIONAL, PQ-17 (was LOW). The fix: the owner (no code, 110 transactions)
    can make itself an admin with grantAdminRole, then grant the role to a new key and revoke the old one. Role
    holders were read from the creation logs only, so later grants may exist; the card names only the holder it
    checks. Refuter agreed; no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature (MintVoucherVerification.sol 94-96) needs an ECDSA signer holding SIGNER_ROLE; grantRole/revokeRole under DEFAULT_ADMIN_ROLE and the live owner's grantAdminRole rotate it"
  claims: "fc6fbeba7fe50daa4263dd23127b1fd8d6ff7ad9cf148158ec22056aca4f0c92"
related: []
---

## What happens

Wabi Sabi Pass mints NFTs to a buyer who presents a voucher signed with ECDSA by a holder of its signer role. If that signer's account moves to real code, new vouchers stop working; an EIP-7702 delegation keeps working.

## Evidence

- [verifySignature](https://etherscan.io/address/0x74677bfdd1d1f8a8719832dae448b0d51cfba24a#code) recovers the voucher's signer with ECDSA and requires it to hold the signer role.
- [grantRole and revokeRole](https://etherscan.io/address/0x74677bfdd1d1f8a8719832dae448b0d51cfba24a#code) let an admin replace the signer; the owner can make itself an admin.

## Reviewer notes

### Mechanism

mintWithVoucher (SignatureERC721.sol 38-44) checks the supply cap and calls _mintWithVoucher (MintVoucher.sol), which rejects expired vouchers and calls verifySignature (MintVoucherVerification.sol 69-99). That hashes the voucher with the caller, this address and the chain id, recovers the signer with OpenZeppelin ECDSA.recover (plain ecrecover, line 94) and reverts unless the recovered address holds SIGNER_ROLE (line 96). SIGNER_ROLE's admin role is DEFAULT_ADMIN_ROLE (getRoleAdmin at the block), so a DEFAULT_ADMIN_ROLE holder rotates the signer with grantRole and revokeRole; the owner (an account without code, 110 transactions sent) can make itself an admin with grantAdminRole (Helper.sol 60). At the block, 0x04145f87661c39f5cec77681a8379b3c4cb4f0b5 (no code, never sent a transaction) holds SIGNER_ROLE, and 0x4b227e2eb3f39d4ee23938c430821d80dc15a2d5 (a contract) holds DEFAULT_ADMIN_ROLE; both were granted in the creation transaction. 17 tokens are minted and the cap is the uint128 maximum.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verifySignature uses only ECDSA.recover, which calls ecrecover (ECDSA.sol line 152).
- Ruled out: a signature checked after another party relied on it: the voucher is checked in the same call that takes the buyer's payment and mints, so a buyer loses nothing but the mint when it fails.
- Ruled out: a direct path for buyers: adminMintMultiple mints without a voucher but only for the owner or an admin (SignatureERC721.sol 51).
- Ruled out: the four sibling clones (0x8209b204..., 0xa3430e2c..., 0xc4eba3db..., 0xd0d7a07b...) have their own storage and are not described here.
- Ruled out: no fixed gas amount: ECDSA.recover calls ecrecover with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
