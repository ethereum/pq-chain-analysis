---
id: contract-b20e7b85-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a signed shortcut is lost; the holder's direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb20e7b859df631c00da89cbc406be3a48aca7e38'
  code: bytecode
  code_url: https://etherscan.io/address/0xb20e7b859df631c00da89cbc406be3a48aca7e38#code
  copies: 6
  family: 42e0d5f71b6ed5f438e573d9b45fc235
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve directly, not a signed permit, once your account runs real code.
evidence_level: bytecode
checks:
- id: supply
  call: '0xb20e7b859df631c00da89cbc406be3a48aca7e38'
  fn: totalSupply()(uint256)
  is: 0
  says: the total supply reads 0, so no account holds a balance
  for:
  - what
- id: permit-sel
  selector: '0xb20e7b859df631c00da89cbc406be3a48aca7e38'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has a permit function
  for:
  - evidence-1
- id: no1271
  selector: '0xb20e7b859df631c00da89cbc406be3a48aca7e38'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0xb20e7b859df631c00da89cbc406be3a48aca7e38'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a0000000000000000000000000000000000000000000000000000000000000abc0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c47873e4743c30e19d1c1b17557ad534939bcba8dbddd265e2a383f89675d9e5c394fd8eae6eb753c7e362e8ff7146be9708c38616a0a495c716a617a6c44797e'
  is: 0x
  says: 'a permit signed by a throwaway key for its own address is accepted: the call returns without reverting'
  for:
  - what
- id: permit-bad
  call: '0xb20e7b859df631c00da89cbc406be3a48aca7e38'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000005a10000000000000000000000000000000000000000000000000000000000000abc0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b5118752a43daaac1d72dbdbfd1b933ab8d7a68337f710fecf2bfcc22ce46666b305ee1343bef46b3a199f74b1d9ba11e510d2281e23dd2b5fa337f4e963ee2f6'
  reverts_with: 'Permittable: Invalid signature'
  says: the same permit with another address as owner and the same key's signature reverts
  for:
  - notes
- id: permit-bad-code
  call: '0xb20e7b859df631c00da89cbc406be3a48aca7e38'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000005a10000000000000000000000000000000000000000000000000000000000000abc0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b5118752a43daaac1d72dbdbfd1b933ab8d7a68337f710fecf2bfcc22ce46666b305ee1343bef46b3a199f74b1d9ba11e510d2281e23dd2b5fa337f4e963ee2f6'
  override:
    '0x00000000000000000000000000000000000005a1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'Permittable: Invalid signature'
  says: with the owner address given code that answers the ERC-1271 magic value, the same call still reverts, so
    the owner is not asked
  for:
  - justification
  - what
- id: approve-plain
  call: '0xb20e7b859df631c00da89cbc406be3a48aca7e38'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000abc'
  - 5
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: true
  says: the holder's direct approve call succeeds
  for:
  - notes
- id: approve-code
  call: '0xb20e7b859df631c00da89cbc406be3a48aca7e38'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000abc'
  - 5
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: the same direct approve call succeeds when the holder's address holds code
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
- who: r-0xb20e7b85, the row's refuter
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
    holder''s direct call still works (candidate, bytecode evidence: unverified code); refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: supply 0, permit-ok accepts a valid signature (live), permit-bad-code reverts with ERC-1271 code at owner, no1271 absent, approve-code succeeds with code at holder"
  claims: "a633573b0072edd59807ce51a4415cc515db39342b3ef926eb4785ff121c9ea5"
related: []
---

## What happens

Total supply reads 0, so no one holds a balance yet. Permit accepts a valid signature, but an owner address holding code is not asked through ERC-1271. A holder's direct approve call still works.

## Evidence

- [The contract's code](https://etherscan.io/address/0xb20e7b859df631c00da89cbc406be3a48aca7e38#code) has a permit function but no ERC-1271 isValidSignature.

## Reviewer notes

### Mechanism

permit-ok: a valid signature is accepted. permit-bad and permit-bad-code: a signature that does not recover to the named owner reverts, with or without code at the owner. approve-plain and approve-code: the direct approve call works with or without code at the holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: ERC-1271: no1271 shows no isValidSignature selector, and permit-bad-code shows an owner with code is not asked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
