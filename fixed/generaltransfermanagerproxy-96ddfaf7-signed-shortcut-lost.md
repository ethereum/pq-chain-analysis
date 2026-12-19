---
id: generaltransfermanagerproxy-96ddfaf7-signed-shortcut-lost
format: 2
title: GREYZ KYC approvers lose signed approvals once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals by an approver whose account takes real code fail; direct admin calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x96ddfaf77837135c22852d47bea67975a44d6405'
  name: GeneralTransferManagerProxy
  code: verified
  code_url: https://etherscan.io/address/0x96ddfaf77837135c22852d47bea67975a44d6405#code
  copies: 127
  family: 5d53e00eb811a17ba35e7ba024e0d7c3
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Update investor KYC with direct modifyKYCData calls, not signed approvals, from any approver moving to real
  code.
evidence_level: source
checks:
- id: impl
  storage: '0x96ddfaf77837135c22852d47bea67975a44d6405'
  slot: '0x8'
  is: '0x0000000000000000000000003ef62f9d8c8c75fe62549599400c130907d4c1b9'
  says: the proxy runs GeneralTransferManager at 0x3ef62f9d
  for:
  - notes
- id: token
  storage: '0x96ddfaf77837135c22852d47bea67975a44d6405'
  slot: '0x5'
  is: '0x000000000000000000000000ce6dde1cede905408c1d135ba977f591415db27a'
  says: the module belongs to the security token 0xce6dde1c
  for:
  - what
- id: recover
  source: '0x3ef62f9d8c8c75fe62549599400c130907d4c1b9'
  file: GeneralTransferManager.sol
  line: 2137
  has: address signer = _hash.toEthSignedMessageHash().recover(_signature);
  says: the signer of a KYC update is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: perm
  source: '0x3ef62f9d8c8c75fe62549599400c130907d4c1b9'
  file: GeneralTransferManager.sol
  line: 2138
  has: '!_checkPerm(OPERATOR, signer)'
  says: the recovered signer must hold the operator permission
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x3ef62f9d8c8c75fe62549599400c130907d4c1b9'
  file: GeneralTransferManager.sol
  lines:
  - 1888
  - 1896
  has: withPerm(ADMIN)
  says: modifyKYCData sets KYC data by direct call for owner, factory or admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0xce6dde1cede905408c1d135ba977f591415db27a'
  fn: name()(string)
  is: GREYZ
  says: the security token is named GREYZ
  for:
  - what
- id: attached
  call: '0xce6dde1cede905408c1d135ba977f591415db27a'
  data: '0xac90b4220000000000000000000000000000000000000000000000000000000000000002'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000096ddfaf77837135c22852d47bea67975a44d6405'
  says: the token's only transfer manager (module type 2) is this module
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-96ddfaf7, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-20, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Polymath GeneralTransferManager (v3) module of the GREYZ security token: KYC updates signed with
    ECDSA by the token owner, the factory or an OPERATOR delegate, beside a direct modifyKYCData for the owner,
    factory or an ADMIN. Moved from signer-upgrade-only to signed-shortcut-lost and re-rated from HIGH to INFORMATIONAL
    (PQ-19): the signer is no stored key, and only the signed shortcut is lost by an approver whose account takes
    real code. The refuter agreed. Reader correction: the author''s open question (is the module attached and in
    use?) answered with a check: the token''s getModulesByType(2) lists this module as its only transfer manager,
    so the card is confirmed rather than a candidate.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _checkSig recovers via ECDSA (line 2137) and needs _checkPerm(OPERATOR) (2138, 1228-1231); modifyKYCData withPerm(ADMIN) is the direct path; module attached to GREYZ"
  claims: "0422b9f4dec85a808530d6ab6046796b70bdaa53dea9b6e30dba55ee64da0e15"
related: []
---

## What happens

This module keeps the KYC list of the GREYZ security token. Anyone can submit a KYC update signed with ECDSA by the token owner, the factory or an operator. A signer whose account takes real code is refused; an EIP-7702 delegation keeps working, and admins can still call modifyKYCData directly.

## Evidence

- [_checkSig](https://etherscan.io/address/0x3ef62f9d8c8c75fe62549599400c130907d4c1b9#code) recovers the signer with ECDSA and accepts it only if it holds the operator permission.
- [modifyKYCData](https://etherscan.io/address/0x3ef62f9d8c8c75fe62549599400c130907d4c1b9#code) lets the token owner, the factory or an admin delegate set the same data without a signature.

## Reviewer notes

### Mechanism

The proxy delegates to GeneralTransferManager 3.0.0 (storage slot 8). modifyKYCDataSigned hashes the KYC data and calls _checkSig, which recovers the signer from an eth_sign message (line 2137) and requires _checkPerm(OPERATOR, signer): the security token's owner, the module factory, or a delegate holding OPERATOR through checkPermission (lines 1228-1231). modifyKYCData and modifyKYCDataMulti (withPerm(ADMIN), lines 1888-1925) write the same data by direct call. The signer set is whoever holds the permission at the token, changeable through its permission manager, not only by upgrade. The GREYZ token lists this module as its only transfer manager (getModulesByType(2), check attached), so the module is in use whatever its recent activity.

### Checks

- Header facts: this address alone, at block 26,438,999; 127 addresses run this code.
- Ruled out: signer-upgrade-only (the row's old issue): the signer is not a stored key; it is any holder of the OPERATOR permission on the token, plus its owner and the factory (lines 1228-1231).
- Ruled out: an ERC-1271 path for signers with code: _checkSig has none (lines 2134-2142).
- Ruled out: the old note's 'no admin, no upgrade function': the proxy has upgradeTo under ifOwner, and its upgrade owner (slot 9) is the factory 0x5fafcfc0afd80d2f95133170172b045024ca8fd1.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
