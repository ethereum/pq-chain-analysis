---
id: apefellazcontract-9ce96bcc-signed-shortcut-lost
format: 2
title: Signed relayed calls stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relay is lost; the user's own direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ce96bcc698d5d385a8102920a9fac4caad02cdb'
  name: ApeFellazContract
  code: verified
  code_url: https://etherscan.io/address/0x9ce96bcc698d5d385a8102920a9fac4caad02cdb#code
  copies: 2
  family: 3fa2abe4c33bdfb3dda12ecd3583b767
  upgradeable: 'no'
  admin: '0xd54f235268b5bd38b9193231f4151b58c874080d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell users whose accounts will take real code to make their calls directly, not through a signed relay.
evidence_level: source
checks:
- id: name
  source: '0x9ce96bcc698d5d385a8102920a9fac4caad02cdb'
  file: ApeFellazContract.sol
  line: 1902
  has: contract ApeFellazContract is ERC721Tradable
  says: the contract's name
  for:
  - name
- id: relay
  source: '0x9ce96bcc698d5d385a8102920a9fac4caad02cdb'
  file: ApeFellazContract.sol
  line: 382
  has: function executeMetaTransaction(
  says: the signed relay entry
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0x9ce96bcc698d5d385a8102920a9fac4caad02cdb'
  file: ApeFellazContract.sol
  lines:
  - 447
  - 448
  has: ecrecover(
  says: the signer is compared with the ecrecover result
  for:
  - action
  - evidence-1
  - what
- id: valid
  call: '0x9ce96bcc698d5d385a8102920a9fac4caad02cdb'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0xe05fcc23807536bee418f142d19fa0d21bb0cff7'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0xb3b55016c0c58661c789ab87fa9ce936c782e370fe4bcfef0c916b442c79d80e'
  - '0x024cc2601c13970ea01990d6d5e08ee33f687b5c7a053a800ccf082fc2ed53fe'
  - 27
  is: 0x
  says: a valid signature by a throwaway key is accepted at the block
  for:
  - what
- id: badnocode
  call: '0x9ce96bcc698d5d385a8102920a9fac4caad02cdb'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0xe05fcc23807536bee418f142d19fa0d21bb0cff7'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0xc44c05c5a1dda000435a220d20cffd0b79e7f9d4fef7fe67a9e7e1ed51578d65'
  - '0x205b11e67376891542026f275e459514b6bf003441fc1f145bbad40033458094'
  - 27
  reverts_with: Signer and signature do not match
  says: a bad signature for the named user is refused, the user's account holding no code
  for:
  - what
- id: badstub
  call: '0x9ce96bcc698d5d385a8102920a9fac4caad02cdb'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0xe05fcc23807536bee418f142d19fa0d21bb0cff7'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0xc44c05c5a1dda000435a220d20cffd0b79e7f9d4fef7fe67a9e7e1ed51578d65'
  - '0x205b11e67376891542026f275e459514b6bf003441fc1f145bbad40033458094'
  - 27
  reverts_with: Signer and signature do not match
  override:
    '0xe05fcc23807536bee418f142d19fa0d21bb0cff7':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: a bad signature for the named user is refused, although that user's account holds code that answers the
    ERC-1271 magic value
  for:
  - what
- id: direct
  call: '0x9ce96bcc698d5d385a8102920a9fac4caad02cdb'
  fn: setApprovalForAll(address,bool)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - true
  from: '0xe05fcc23807536bee418f142d19fa0d21bb0cff7'
  override:
    '0xe05fcc23807536bee418f142d19fa0d21bb0cff7':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: ''
  says: the same user account holding code makes the direct call successfully
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x9ce96bcc, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction (ApeFellazContract.sol:382) compares signer to ecrecover (447-448); badstub refuses a user with ERC-1271 code, valid accepts a good signature, direct call works."
  claims: "52a5fdf3f2e9132c31dccdf465a45810a3d80e904046a6c976db0267abb8475c"
related: []
---

## What happens

executeMetaTransaction runs a call as the user only if ECDSA recovery returns that user. It has no ERC-1271 path: a user account holding code that answers the magic value is refused all the same. The user's own direct call works.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x9ce96bcc698d5d385a8102920a9fac4caad02cdb#code) accepts the user only if `ecrecover` returns that address.

## Reviewer notes

### Mechanism

relay and ecrec: the signer is compared with the ecrecover result alone. valid: a signature by a throwaway key is accepted. badnocode and badstub: a bad signature is refused the same with or without ERC-1271 answering code at the user. direct: the user's own call to the same function works.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 branch: badstub refuses a user account whose code answers the magic value, exactly as badnocode refuses one without code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
