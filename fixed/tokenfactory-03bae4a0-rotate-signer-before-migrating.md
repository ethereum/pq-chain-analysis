---
id: tokenfactory-03bae4a0-rotate-signer-before-migrating
format: 2
title: Token factory admins must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if admin keys move to real code; the owner can replace admins with updateAdmins first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x03bae4a0f24755a220fa935b9352aa5c3c5caee5'
  name: TokenFactory
  code: verified
  code_url: https://etherscan.io/address/0xd9914f0accd222ec2a46f02ca0286ab05c7412ea#code
  proxy_of: '0xd9914f0accd222ec2a46f02ca0286ab05c7412ea'
  copies: 1
  upgradeable: 'yes'
  admin: '0x74c95bdcfb780928e2a77c1cfd3cf267bc16fb06'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new admin key with updateAdmins before an admin's account moves to real code, and remove the old one.
evidence_level: source
checks:
- id: recover
  source: '0xd9914f0accd222ec2a46f02ca0286ab05c7412ea'
  file: contracts/TokenFactory.sol
  line: 102
  has: address signer_ = ECDSA.recover(_hashTypedDataV4(structHash_), v_, r_, s_);
  says: deployTokenContract recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: isadmin
  source: '0xd9914f0accd222ec2a46f02ca0286ab05c7412ea'
  file: contracts/TokenFactory.sol
  line: 103
  has: 'require(isAdmin(signer_), "TokenFactory: Invalid signature.");'
  says: the recovered signer must be in the admin set
  for:
  - evidence-1
  - justification
  - what
- id: update
  source: '0xd9914f0accd222ec2a46f02ca0286ab05c7412ea'
  file: contracts/TokenFactory.sol
  lines:
  - 68
  - 76
  has: _updateAddressSet(_admins, adminsToUpdate_, isAdding_);
  says: updateAdmins, onlyOwner, adds or removes admins
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x03bae4a0f24755a220fa935b9352aa5c3c5caee5'
  fn: owner()(address)
  is: '0x74c95bdcfb780928e2a77c1cfd3cf267bc16fb06'
  says: the factory's owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x74c95bdcfb780928e2a77c1cfd3cf267bc16fb06'
  is: empty
  says: the owner's account has no code
  for:
  - notes
- id: ownerlive
  nonce: '0x74c95bdcfb780928e2a77c1cfd3cf267bc16fb06'
  is: 13
  says: the owner has sent 13 transactions
  for:
  - action
- id: admins
  call: '0x03bae4a0f24755a220fa935b9352aa5c3c5caee5'
  fn: getAdmins()(address[])
  is:
  - '0x74c95bdcfb780928e2a77c1cfd3cf267bc16fb06'
  - '0x1485272145d88259ee1818caf4a379cd48e34c48'
  - '0xb8e11752853ca722c1af55d33644bc99def31bb2'
  - '0xfd7368e092921fb317aff33cccd35743f0c5aca1'
  - '0x111849dd05d8c5e84c82113386b609f98ce9d625'
  says: five admin keys are set at the block
  for:
  - what
- id: count
  call: '0x03bae4a0f24755a220fa935b9352aa5c3c5caee5'
  fn: getTokenContractsCount()(uint256)
  is: 0
  says: no token contract has been deployed through the factory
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
- who: r-03bae4a0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A TokenFactory proxy: tokens are deployed only on an ECDSA signature from one of five stored admin
    keys (none with code), with no ERC-1271 path; the owner (no code, 13 transactions, itself an admin) can replace
    the admins with updateAdmins without an upgrade. Moved from signer-upgrade-only to rotate-signer-before-migrating,
    INFORMATIONAL (PQ-17). No token has been deployed through it; it holds nothing. The refuter agrees; no correction
    to the author''s draft.'
- who: "reader-18"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the ECDSA recovery against the stored admins, the owner-only updateAdmins, the owner a live plain account. PQ-17 INFORMATIONAL fits as a migration notice."
  claims: "50fb68e4868d29d867eb199d8f90dc4342d5b9e54e6ba5e1db2b8811c5aaab82"
related: []
---

## What happens

This token factory deploys a new token contract only with an ECDSA signature from one of five admin keys kept in its storage. An admin whose account takes real code can no longer sign; an EIP-7702 delegation keeps working. No token contract has been deployed through it yet.

## Evidence

- [deployTokenContract](https://etherscan.io/address/0xd9914f0accd222ec2a46f02ca0286ab05c7412ea#code) recovers the signature with ECDSA and reverts unless the signer is in the admin set.
- The [owner](https://etherscan.io/address/0x74c95bdcfb780928e2a77c1cfd3cf267bc16fb06) can add or remove admins with [updateAdmins](https://etherscan.io/address/0xd9914f0accd222ec2a46f02ca0286ab05c7412ea#code).

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy running TokenFactory (0xd9914f0a). deployTokenContract (TokenFactory.sol lines 78-125) builds an EIP-712 digest of the Create parameters, recovers the signer with OpenZeppelin ECDSA.recover (line 102) and requires isAdmin(signer) (line 103), which looks the address up in the _admins set (lines 184-186). On success it deploys a beacon proxy token contract. updateAdmins (lines 68-76) is onlyOwner and adds or removes admins; the owner calls it directly, so an owner whose account has real code keeps that power. At the block the owner is 0x74c95bdc (no code, nonce 13), the admin set has five accounts, all without code, the owner among them, and getTokenContractsCount is 0: the signed path has never deployed a token contract. Any one admin signature suffices, so the path stops only when no listed admin can sign.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for admins: deployTokenContract compares the ECDSA recovery with the admin set only (lines 102-103).
- Ruled out: a key only an upgrade can replace (the row's old root issue): updateAdmins replaces admins without an upgrade (lines 68-76).
- Ruled out: a gas amount fixed in the code: ECDSA.recover uses Solidity's ecrecover, which forwards the gas it needs.
- Ruled out: a path closed for good: the owner is a live account with no code, and the admins are set.
- Ruled out: deployed children: getTokenContractsCount is 0 at the block, so no token contract runs from this factory.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
