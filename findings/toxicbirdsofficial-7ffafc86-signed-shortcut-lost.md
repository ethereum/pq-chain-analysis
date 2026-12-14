---
id: toxicbirdsofficial-7ffafc86-signed-shortcut-lost
format: 2
title: Signed relayed calls stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relayed path is lost; the same actions stay open to the user by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ffafc868512459aaf6a7b5b6df2b5dcd00b11f0'
  name: ToxicBirdsOfficial
  code: verified
  code_url: https://etherscan.io/address/0x7ffafc868512459aaf6a7b5b6df2b5dcd00b11f0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x886aefde0af53595b7c9e9529e97f987427dabc4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use direct calls instead of signed relayed calls before moving the account to real code.
evidence_level: source
checks:
- id: relay
  source: '0x7ffafc868512459aaf6a7b5b6df2b5dcd00b11f0'
  file: ToxicBirdsOfficial.sol
  line: 1570
  has: function executeMetaTransaction(
  says: the signed relayed entry
  for:
  - action
  - evidence-1
  - what
- id: ecrec
  source: '0x7ffafc868512459aaf6a7b5b6df2b5dcd00b11f0'
  file: ToxicBirdsOfficial.sol
  lines:
  - 1635
  - 1636
  has: ecrecover(
  says: the user is compared with the address recovered by ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: valid
  call: '0x7ffafc868512459aaf6a7b5b6df2b5dcd00b11f0'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x2b0a8b70F0E5105941b638016C0ce45D20D08FAC'
  - '0xa22cb46500000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  - '0x7dd9c841bb178dbb4f7ff29e218ca334779b061d763f2308e49f72252f65e2f6'
  - '0x6790d7cb78bf270ba3cf5f899de858f7114b69f134a76ec46ccff4f42725fbda'
  - 28
  is: 0x
  says: a correct signature of a throwaway key is accepted and the call runs
  for:
  - what
- id: direct
  call: '0x7ffafc868512459aaf6a7b5b6df2b5dcd00b11f0'
  fn: setApprovalForAll(address,bool)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - true
  from: '0x2b0a8b70F0E5105941b638016C0ce45D20D08FAC'
  is: 0x
  says: the same action works as a direct call by the user
  for:
  - action
  - justification
  - what
- id: no1271
  call: '0x7ffafc868512459aaf6a7b5b6df2b5dcd00b11f0'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '0xa22cb46500000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  - '0x7dd9c841bb178dbb4f7ff29e218ca334779b061d763f2308e49f72252f65e2f6'
  - '0x6790d7cb78bf270ba3cf5f899de858f7114b69f134a76ec46ccff4f42725fbda'
  - 28
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: Signer and signature do not match
  says: an address with code that answers the ERC-1271 magic value is still refused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x7ffafc86, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction compares the user with ecrecover (ToxicBirdsOfficial.sol:1635-1636); valid accepts a signature, direct works, no1271 reverts 'Signer and signature do not match'."
  claims: "8a71e9f8fb6f1d65c1fb968f7ac34b18dba52ab257728b77f43e909aa4aba935"
related: []
---

## What happens

A relayer can run a user's call if an ECDSA signature recovers to that user, and the contract asks nobody else. A user whose account takes real code can no longer sign this way, but the direct call still works. A valid signature is accepted today.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x7ffafc868512459aaf6a7b5b6df2b5dcd00b11f0#code) accepts the call only when the recovered address equals the user.

## Reviewer notes

### Mechanism

relay and ecrec show the signed entry compares the user with the recovered address. no1271 shows an address that holds code answering the ERC-1271 magic value is refused with a signature that does not recover to it. valid shows a correct signature is accepted; direct shows the same action by the user's own call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: no1271 shows none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
