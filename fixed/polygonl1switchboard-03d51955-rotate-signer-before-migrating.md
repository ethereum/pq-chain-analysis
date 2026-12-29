---
id: polygonl1switchboard-03d51955-rotate-signer-before-migrating
format: 2
title: Trip signer account must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures of a role holder that takes real code stop being accepted; the owner can move the roles
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x03d51955216a7e6f301e0613515fa86a6f3d59a9'
  name: PolygonL1Switchboard
  code: verified
  code_url: https://etherscan.io/address/0x03d51955216a7e6f301e0613515fa86a6f3d59a9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x752b38fa38f53df7fa60e6113cfd9094b7e040aa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the trip and untrip roles to a new key and revoke them from the owner account before that account
  takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x03d51955216a7e6f301e0613515fa86a6f3d59a9'
  file: contracts/switchboard/native/NativeSwitchboardBase.sol
  line: 174
  has: address watcher = SignatureVerifierLib.recoverSignerFromDigest(
  says: tripGlobal recovers its signer with the library's ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: trip-role
  source: '0x03d51955216a7e6f301e0613515fa86a6f3d59a9'
  file: contracts/switchboard/native/NativeSwitchboardBase.sol
  line: 180
  has: if (!_hasRole(TRIP_ROLE, watcher)) revert NoPermit(TRIP_ROLE);
  says: the recovered address must hold the trip role
  for:
  - evidence-1
  - justification
  - what
- id: untrip-role
  source: '0x03d51955216a7e6f301e0613515fa86a6f3d59a9'
  file: contracts/switchboard/native/NativeSwitchboardBase.sol
  line: 199
  has: if (!_hasRole(UNTRIP_ROLE, watcher)) revert NoPermit(UNTRIP_ROLE);
  says: the recovered address must hold the untrip role
  for:
  - what
- id: ecrec
  source: '0x03d51955216a7e6f301e0613515fa86a6f3d59a9'
  file: contracts/libraries/SignatureVerifierLib.sol
  line: 32
  has: signer = ecrecover(digest, sigV, sigR, sigS);
  says: the library recovers with ecrecover
  for:
  - evidence-2
  - justification
  - what
- id: grant-guard
  source: '0x03d51955216a7e6f301e0613515fa86a6f3d59a9'
  file: contracts/utils/AccessControl.sol
  line: 26
  has: external virtual onlyOwner
  says: grantRole is an owner call
  for:
  - action
  - justification
- id: revoke-guard
  source: '0x03d51955216a7e6f301e0613515fa86a6f3d59a9'
  file: contracts/utils/AccessControl.sol
  line: 33
  has: external virtual onlyOwner
  says: revokeRole is an owner call
  for:
  - action
- id: name
  source: '0x03d51955216a7e6f301e0613515fa86a6f3d59a9'
  file: contracts/switchboard/native/PolygonL1Switchboard.sol
  line: 7
  has: contract PolygonL1Switchboard is
  says: the contract's name
  for:
  - name
- id: grant-trip
  logs: '0x03d51955216a7e6f301e0613515fa86a6f3d59a9'
  from: 16988474
  to: 16988474
  topic: '0x2ae6a113c0ed5b78a53413ffbb7679881f11145ccfba4fb92e863dfcd5a1d2f3'
  topics:
  - '0xd66a896d5b3e8cd31bfd557e6ebdb5bba4561c7ce6573d5c6716876cbc83dbdd'
  has: '0x752b38fa38f53df7fa60e6113cfd9094b7e040aa'
  min: 1
  says: a RoleGranted log for the trip role id names the owner address
  for:
  - notes
- id: grant-untrip
  logs: '0x03d51955216a7e6f301e0613515fa86a6f3d59a9'
  from: 16988474
  to: 16988474
  topic: '0x2ae6a113c0ed5b78a53413ffbb7679881f11145ccfba4fb92e863dfcd5a1d2f3'
  topics:
  - '0xb14f4f29cd650d2ed8175ba99049c680a02b015df5d21c2161e1a433231bf4e2'
  has: '0x752b38fa38f53df7fa60e6113cfd9094b7e040aa'
  min: 1
  says: a RoleGranted log for the untrip role id names the owner address
  for:
  - notes
- id: has-trip
  call: '0x03d51955216a7e6f301e0613515fa86a6f3d59a9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd66a896d5b3e8cd31bfd557e6ebdb5bba4561c7ce6573d5c6716876cbc83dbdd'
  - '0x752b38fa38f53df7fa60e6113cfd9094b7e040aa'
  is: true
  says: the owner address holds the trip role at the block
  for:
  - action
  - justification
  - what
- id: has-untrip
  call: '0x03d51955216a7e6f301e0613515fa86a6f3d59a9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb14f4f29cd650d2ed8175ba99049c680a02b015df5d21c2161e1a433231bf4e2'
  - '0x752b38fa38f53df7fa60e6113cfd9094b7e040aa'
  is: true
  says: the owner address holds the untrip role at the block
  for:
  - action
  - what
- id: owner
  call: '0x03d51955216a7e6f301e0613515fa86a6f3d59a9'
  fn: owner()(address)
  args: []
  is: '0x752b38fa38f53df7fa60e6113cfd9094b7e040aa'
  says: the owner is that address
  for:
  - action
  - justification
  - what
- id: code
  code: '0x752b38fa38f53df7fa60e6113cfd9094b7e040aa'
  is: empty
  says: the owner account has no code
  for:
  - what
- id: nonce
  nonce: '0x752b38fa38f53df7fa60e6113cfd9094b7e040aa'
  min: 1
  says: the owner account has sent transactions
  for:
  - what
- id: fuse
  call: '0x03d51955216a7e6f301e0613515fa86a6f3d59a9'
  fn: tripGlobalFuse()(bool)
  args: []
  is: false
  says: the global fuse reads false
  for:
  - what
- id: next-nonce
  call: '0x03d51955216a7e6f301e0613515fa86a6f3d59a9'
  fn: nextNonce(address)(uint256)
  args:
  - '0x752b38fa38f53df7fa60e6113cfd9094b7e040aa'
  is: 0
  says: the owner's next nonce reads 0
  for:
  - what
- id: decl-trip
  source: '0x03d51955216a7e6f301e0613515fa86a6f3d59a9'
  file: contracts/switchboard/native/NativeSwitchboardBase.sol
  line: 173
  has: function tripGlobal(
  says: tripGlobal is declared here
  for:
  - evidence-1
  - what
- id: decl-untrip
  source: '0x03d51955216a7e6f301e0613515fa86a6f3d59a9'
  file: contracts/switchboard/native/NativeSwitchboardBase.sol
  line: 192
  has: function untrip(
  says: untrip is declared here
  for:
  - what
- id: decl-fuse
  source: '0x03d51955216a7e6f301e0613515fa86a6f3d59a9'
  file: contracts/switchboard/native/NativeSwitchboardBase.sol
  line: 18
  has: bool public tripGlobalFuse;
  says: the fuse is declared here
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
- who: r-0x03d51955, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures of a role holder that takes real code stop being accepted; the
    owner can move the roles first.; the refuter was agree, with no objections. The wording the refuter or reviewer
    remarked on was fixed by the author after that answer and the reviewer accepts it later, so no new refuter was
    run.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: tripGlobal/untrip require TRIP_ROLE/UNTRIP_ROLE on the ecrecover signer (NativeSwitchboardBase.sol:180,199; SignatureVerifierLib.sol:32); owner holds both roles per hasRole at the block."
  claims: "4a7af70dc9c46dfcf616920f543cd73cca6d292ee8b73252596128becd353961"
related: []
---

## What happens

tripGlobal accepts an ecrecover signer only if it holds the trip role; untrip does the same with the untrip role. The owner holds both roles, has no code and has sent transactions. tripGlobalFuse reads false. If that account took real code, its signatures would stop working.

## Evidence

- [tripGlobal](https://etherscan.io/address/0x03d51955216a7e6f301e0613515fa86a6f3d59a9#code) recovers the signer and requires the trip role.
- [ecrecover](https://etherscan.io/address/0x03d51955216a7e6f301e0613515fa86a6f3d59a9#code) is where the signature library recovers the signer, at line 32.

## Reviewer notes

### Mechanism

recover and trip-role show tripGlobal recovering and comparing with the trip role; untrip-role the same for untrip; ecrec line 32 of the library; grant-trip and grant-untrip the grants to the owner, has-trip and has-untrip that it holds them at the block; code, nonce, fuse, next-nonce its state; grant-guard and revoke-guard the owner-only role setters.

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: re-read for issue #6132. Holds.
