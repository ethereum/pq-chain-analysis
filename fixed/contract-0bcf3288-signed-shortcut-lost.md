---
id: contract-0bcf3288-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit is live and only accepts ECDSA signatures; the holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0bcf3288c064a4811beb71fefb8ca73834caf236'
  code: bytecode
  code_url: https://etherscan.io/address/0x0bcf3288c064a4811beb71fefb8ca73834caf236#code
  copies: 2
  family: 9f997138ae761a6d9e61426bb4ac395e
  upgradeable: 'no'
  admin: '0x77d546bf921ef46c33b72b71fc2c91f54106d2c7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: bytecode
checks:
- id: ok
  call: '0x0bcf3288c064a4811beb71fefb8ca73834caf236'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c11e756d5de289135cbc37cd39fa9f9e8d43f2893bfee7406560999c065f338ba0604a421bffc9323f02e104d885910d85288f454279e103447309aa95644cf27'
  is: 0x
  says: a permit signed by the owner's own key is accepted (the path runs)
  for:
  - evidence-1
  - justification
  - what
- id: okstub
  call: '0x0bcf3288c064a4811beb71fefb8ca73834caf236'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c11e756d5de289135cbc37cd39fa9f9e8d43f2893bfee7406560999c065f338ba0604a421bffc9323f02e104d885910d85288f454279e103447309aa95644cf27'
  is: 0x
  says: the same permit is accepted when the owner's account holds code that answers the ERC-1271 magic value
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - what
- id: bad
  call: '0x0bcf3288c064a4811beb71fefb8ca73834caf236'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001ccd4db2dabf1ef870753871d7c63b20bc2aa63dcaee9ef61e90c0438632a5d256258595799b25216463145eb7c25c23946988d15d88a34a92831fa5b13de850fa'
  reverts: true
  says: a permit signed by another key is refused
  for:
  - evidence-1
  - what
- id: badstub
  call: '0x0bcf3288c064a4811beb71fefb8ca73834caf236'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001ccd4db2dabf1ef870753871d7c63b20bc2aa63dcaee9ef61e90c0438632a5d256258595799b25216463145eb7c25c23946988d15d88a34a92831fa5b13de850fa'
  reverts: true
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: 'the same permit by another key is still refused with ERC-1271 code at the owner: it is not asked'
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x0bcf3288c064a4811beb71fefb8ca73834caf236'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  - 1
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: the holder's own approve call works from an account with code
  for:
  - justification
  - what
- id: supply
  call: '0x0bcf3288c064a4811beb71fefb8ca73834caf236'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: the token has a non-zero supply, so it has holders
  for:
  - what
- id: noecho
  selector: '0x0bcf3288c064a4811beb71fefb8ca73834caf236'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function; it is not a contract that asks one
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL (candidate, bytecode evidence: unverified code): permit accepts only the
    owner''s own ECDSA key and never asks the owner''s account, approve works; the refuter was unsure only because
    no EIP-8151 replay exists (breaks-by-itself).'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ok/okstub pass an owner-key permit, bad/badstub revert another key's with ERC-1271 code at the owner, approve works from code, supply nonzero; permit path live."
  claims: "520749c80780069a6677a2879eadb4b51266d34a526a05fa10998d99f02970da"
related: []
---

## What happens

Permit accepts a signature from the owner's own key and refuses any other, and it does not ask the owner's account when that holds code. A holder whose account takes real code can still call approve itself; only the signed shortcut is lost. The token has a non-zero supply.

## Evidence

- [Code page](https://etherscan.io/address/0x0bcf3288c064a4811beb71fefb8ca73834caf236#code): unverified; a permit by the owner's key passes and one by another key reverts, with or without code at the owner.

## Reviewer notes

### Mechanism

ok and okstub: a permit signed by the owner's key is accepted. bad and badstub: a permit signed by another key is refused whether or not the owner's account holds code that answers the ERC-1271 magic value; noecho finds no ERC-1271 function. approve: the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 branch for owners with code: badstub shows the owner's code is not asked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
