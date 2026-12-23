---
id: madmemberpassdressupsbt-2f62c029-rotate-signer-before-migrating
format: 2
title: MadMemberPass DressUp free claims stop if the signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Free claims work until the signer's account takes real code; the admin can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f62c0294440e3547bddffd7f2d52148011be871'
  name: MadMemberPassDressUpSbt
  code: verified
  code_url: https://etherscan.io/address/0x2f62c0294440e3547bddffd7f2d52148011be871#code
  copies: 1
  upgradeable: 'no'
  admin: '0x188c4b3a3f2263e47316182681749b3f9ff746f1'
value:
  usd: 4
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2f62c0294440e3547bddffd7f2d52148011be871'
  file: contracts/MadMemberPassDressUpSbt.sol
  line: 56
  has: ).toEthSignedMessageHash().recover(_signature);
  says: the claim signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x2f62c0294440e3547bddffd7f2d52148011be871'
  file: contracts/MadMemberPassDressUpSbt.sol
  line: 57
  has: require(recoveredAddress == signer, "Invalid Signature");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: claim
  source: '0x2f62c0294440e3547bddffd7f2d52148011be871'
  file: contracts/MadMemberPassDressUpSbt.sol
  lines:
  - 68
  - 73
  has: isValidSignature(_mmpTokenId, _tokenId, _signature)
  says: claim mints without payment after the signature check
  for:
  - what
- id: paused
  call: '0x2f62c0294440e3547bddffd7f2d52148011be871'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: claims are not paused at the block
  for:
  - what
- id: signer
  storage: '0x2f62c0294440e3547bddffd7f2d52148011be871'
  slot: '0x10'
  is: '0x000000000000000000000000fbd8c6490dfe7096047abc32a5b8a536c2e3c8e6'
  says: the stored signer is set
  for:
  - notes
- id: signercode
  code: '0xfbd8c6490dfe7096047abc32a5b8a536c2e3c8e6'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: setsigner
  source: '0x2f62c0294440e3547bddffd7f2d52148011be871'
  file: contracts/MadMemberPassDressUpSbt.sol
  lines:
  - 117
  - 118
  has: function setSigner(address _value) external onlyRole(ADMIN) {
  says: an ADMIN role holder replaces the signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x2f62c0294440e3547bddffd7f2d52148011be871'
  fn: owner()(address)
  args: []
  is: '0x188C4B3A3F2263e47316182681749B3F9FF746f1'
  says: the owner at the block
  for:
  - evidence-2
- id: admin
  call: '0x2f62c0294440e3547bddffd7f2d52148011be871'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x41444d494e000000000000000000000000000000000000000000000000000000'
  - '0x188C4B3A3F2263e47316182681749B3F9FF746f1'
  is: 'true'
  says: the owner holds the ADMIN role
  for:
  - action
  - evidence-2
  - justification
- id: airdrip
  source: '0x2f62c0294440e3547bddffd7f2d52148011be871'
  file: contracts/MadMemberPassDressUpSbt.sol
  lines:
  - 81
  - 83
  has: function airdrip(uint256 _mmpTokenId, uint256 _tokenId) external onlyRole(ADMIN)
  says: an ADMIN can mint without a signature
  for:
  - what
- id: withdraw
  source: '0x2f62c0294440e3547bddffd7f2d52148011be871'
  file: contracts/MadMemberPassDressUpSbt.sol
  lines:
  - 91
  - 92
  has: 'payable(withdrawAddress).call{value: address(this).balance}'
  says: an ADMIN withdraws all ETH held to the contract's withdrawAddress
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2f62c0294440e3547bddffd7f2d52148011be871'
  is: '2000000000000000'
  says: the contract holds 0.002 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2f62c029, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MadMemberPass DressUp SBT: free claims need an ECDSA signature from one stored signer, replaceable
    by the ADMIN owner (163 txs) with setSigner; the admin''s airdrip mints without a signature. PQ-17, INFORMATIONAL
    (re-rated from LOW); operator''s funds. Refuter agreed.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim's isValidSignature modifier requires ecrecover == stored signer (lines 48-57, no ERC-1271); setSigner is onlyRole(ADMIN) held by owner; not paused, signer EOA with no code"
  claims: "4cc1832b33a2c766ff948e0a847e4d3ade331d7978af471893c3554a0db2d24e"
related: []
---

## What happens

This soulbound badge contract mints a free claim when a stored signer key signs it with ECDSA; claims are not paused. If the signer's account moves to real code, claims stop; an EIP-7702 delegation keeps working, and the admin can still mint by airdrip.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x2f62c0294440e3547bddffd7f2d52148011be871#code) recovers the claim signature with ECDSA and requires it to equal the stored signer.
- [setSigner](https://etherscan.io/address/0x2f62c0294440e3547bddffd7f2d52148011be871#code) lets an ADMIN role holder replace the signer; the owner holds that role.

## Reviewer notes

### Mechanism

claim (lines 68-74) runs whenNotPaused and the isValidSignature modifier (lines 48-59): it hashes msg.sender, the pass token id, the token id and the nonce, recovers the signer with OpenZeppelin ECDSA and requires recoveredAddress == signer (storage slot 16, 0xfbd8c6490dfe7096047abc32a5b8a536c2e3c8e6 at the block, an account with no code and nonce 0). On success it bumps the nonce (94 at the block) and mints the badge to the pass's ERC-6551 account. setSigner (lines 117-119) is onlyRole(ADMIN); owner() 0x188c4b3a3f2263e47316182681749b3f9ff746f1 holds ADMIN and grants roles (lines 144-146). Other mints: mint (lines 75-80) for a token with a price, and airdrip (lines 81-84) by an ADMIN.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the modifier has none (lines 48-59).
- Ruled out: a key that is unset: slot 16 holds a nonzero address with no code at the block.
- Ruled out: a closed path: paused() is false at the block and the admin can still change the signer.
- Ruled out: a break with nobody migrating: the recovery goes through the ecrecover precompile with all gas forwarded by the library; no replay is listed and no fixed gas amount is in the code.
- Ruled out: a direct mint as the same act: mint needs a price, and mintCosts(5040), the token of an earlier claim, is 0; airdrip needs the ADMIN role.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
