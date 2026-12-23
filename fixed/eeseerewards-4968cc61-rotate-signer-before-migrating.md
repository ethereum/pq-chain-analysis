---
id: eeseerewards-4968cc61-rotate-signer-before-migrating
format: 2
title: Claim signers must rotate their keys before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures are recovered with ECDSA and matched to a role holder; the role holder read is an account
  with no code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4968cc611e0ea633bfd8e42f860bc449c2993d75'
  name: EeseeRewards
  code: verified
  code_url: https://etherscan.io/address/0xd62b3df99220e50492ee436e967e8c096f7e4206#code
  proxy_of: '0xd62b3df99220e50492ee436e967e8c096f7e4206'
  copies: 3
  family: aba2cf99bf565ea8a8b6fce172fd7930
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xd62b3df99220e50492ee436e967e8c096f7e4206'
  file: contracts/periphery/EeseeRewards.sol
  line: 10
  has: contract EeseeRewards is
  says: the contract's name
  for:
  - name
- id: claim
  source: '0xd62b3df99220e50492ee436e967e8c096f7e4206'
  file: contracts/periphery/EeseeRewards.sol
  line: 69
  has: function claim(
  says: claim checks the signature before sending tokens
  for:
  - what
- id: ecdsa
  source: '0xd62b3df99220e50492ee436e967e8c096f7e4206'
  file: contracts/periphery/EeseeRewards.sol
  line: 147
  has: address signer = ECDSAUpgradeable.recover(_hashTypedDataV4(structHash), signatureData.signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xd62b3df99220e50492ee436e967e8c096f7e4206'
  file: contracts/periphery/EeseeRewards.sol
  line: 171
  has: return _hasRole(SIGNER_ROLE, _addr);
  says: a signer is an address holding the signer role in the access manager
  for:
  - evidence-1
  - justification
  - what
- id: mgr
  call: '0x4968cc611e0ea633bfd8e42f860bc449c2993d75'
  fn: accessManager()(address)
  is: '0xaf753cc76156ab0f2c9f316049cc3df267f78e1a'
  says: the access manager the proxy reads
  for:
  - what
- id: grant
  logs: '0xaf753cc76156ab0f2c9f316049cc3df267f78e1a'
  topic: '0x2ae6a113c0ed5b78a53413ffbb7679881f11145ccfba4fb92e863dfcd5a1d2f3'
  topics:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  from: 19620297
  to: 19620297
  has: 090c6e10bc48aba95c6cf72ec96a902cdd53575c
  says: the signer role was granted to this address in that block
  for:
  - what
- id: hhas
  call: '0xaf753cc76156ab0f2c9f316049cc3df267f78e1a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x090c6e10bc48aba95c6cf72ec96a902cdd53575c'
  is: 'true'
  says: this address holds the signer role at the block
  for:
  - justification
  - what
- id: hcode
  code: '0x090c6e10bc48aba95c6cf72ec96a902cdd53575c'
  is: empty
  says: the holder has no code
  for:
  - justification
  - what
- id: hnonce
  nonce: '0x090c6e10bc48aba95c6cf72ec96a902cdd53575c'
  is: 55
  says: the holder has sent 55 transactions
  for:
  - what
- id: chk
  source: '0xd62b3df99220e50492ee436e967e8c096f7e4206'
  file: contracts/periphery/EeseeRewards.sol
  line: 137
  has: function _checkSignature(
  says: the function that recovers and checks the signer
  for:
  - evidence-1
- id: call
  source: '0xd62b3df99220e50492ee436e967e8c096f7e4206'
  file: contracts/periphery/EeseeRewards.sol
  line: 75
  has: _checkSignature(
  says: claim calls _checkSignature before sending tokens
  for:
  - evidence-1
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
- who: r-0x4968cc61, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures are recovered with ECDSA and matched to a role holder; the role
    holder read is an account with no code.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (EeseeRewards.sol:69-75) calls _checkSignature, which ECDSA-recovers (l.147) and requires SIGNER_ROLE (l.171); hasRole true, holder nonce 55, no code."
  claims: "bb4224c11569d53c902523e4ab5df254567801bcbe603c2df39a3f893ba68696"
related: []
---

## What happens

The claim function recovers a signature with ECDSA and accepts it when the signer holds the signer role in the access manager. One role holder read has no code and has sent 55 transactions.

## Evidence

- [_checkSignature](https://etherscan.io/address/0xd62b3df99220e50492ee436e967e8c096f7e4206#code) recovers the signer with ECDSA and checks the role.

## Reviewer notes

### Mechanism

ecdsa and role show the recovered address is matched by a role lookup in the access manager that mgr reads. grant, hhas, hcode and hnonce read one holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: The list of role holders is not complete: only the grant logged in one block is read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
