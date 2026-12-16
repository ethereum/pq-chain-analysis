---
id: contract-4954f616-7702-own-key-only
format: 2
title: EIP-7702 delegate code checks the account's own key; plan before real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; a delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4954f6161ad5b852f46f40408e18f20f45f81b28'
  code: bytecode
  code_url: https://etherscan.io/address/0x4954f6161ad5b852f46f40408e18f20f45f81b28#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move to logic with another signing key, before the account takes real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x4954f6161ad5b852f46f40408e18f20f45f81b28'
  is: contract
  bytes: 12072
  says: the address holds contract code of 12,072 bytes
  for:
  - notes
- id: sel
  selector: '0x4954f6161ad5b852f46f40408e18f20f45f81b28'
  fn: isValidSignature(bytes32,bytes)
  says: the code has the ERC-1271 isValidSignature function
  for:
  - what
- id: cmp
  bytecode: '0x4954f6161ad5b852f46f40408e18f20f45f81b28'
  has: 5f516001600160a01b03163014610cee576001600160e01b031990565b
  says: a test loads the recovered address and compares it with the address the code runs at, returning the valid
    value on a match
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rec
  bytecode: '0x4954f6161ad5b852f46f40408e18f20f45f81b28'
  has: 60015afa15610676575f516001600160a01b0316
  says: 'a recovery call pattern: a static call to address 1 with all gas, then the returned address is read'
  for:
  - evidence-2
  - what
- id: own
  call: '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed'
  data: '0x1626ba7e000000000000000000000000000000000000000000000000000000000000303900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041655d9f6deb2f605ac5b4c5c5156015059007d20326235bb235fec33ae80e00f27edc0e8745e806cebf4681422f2473fe63230e8b84bad9ee3e62c26eeeac7f261c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  override:
    '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed':
      code: '0xef01004954f6161ad5b852f46f40408e18f20f45f81b28'
  says: on a fresh key A given this delegation, a signature by key A gets the valid value
  for:
  - action
  - evidence-1
  - justification
  - what
- id: other
  call: '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed'
  data: '0x1626ba7e0000000000000000000000000000000000000000000000000000000000003039000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000415d9f43fac9dfe93645f836f4eaf066733944d018d59d62e4276ca9279c21828d1befda9828d53afcfe525c578f0f863a472ec22f126e626b078ab2d81e4f2e851b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  override:
    '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed':
      code: '0xef01004954f6161ad5b852f46f40408e18f20f45f81b28'
  says: on the same key A, a signature by another key gets 0xffffffff
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ownb
  call: '0x6e005d9282b90ca4cff0921e299540615b6e7683'
  data: '0x1626ba7e0000000000000000000000000000000000000000000000000000000000003039000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000415d9f43fac9dfe93645f836f4eaf066733944d018d59d62e4276ca9279c21828d1befda9828d53afcfe525c578f0f863a472ec22f126e626b078ab2d81e4f2e851b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  override:
    '0x6e005d9282b90ca4cff0921e299540615b6e7683':
      code: '0xef01004954f6161ad5b852f46f40408e18f20f45f81b28'
  says: on a second fresh key B given the same delegation, a signature by key B gets the valid value
  for:
  - action
  - evidence-1
  - justification
  - what
- id: otherb
  call: '0x6e005d9282b90ca4cff0921e299540615b6e7683'
  data: '0x1626ba7e000000000000000000000000000000000000000000000000000000000000303900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041655d9f6deb2f605ac5b4c5c5156015059007d20326235bb235fec33ae80e00f27edc0e8745e806cebf4681422f2473fe63230e8b84bad9ee3e62c26eeeac7f261c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  override:
    '0x6e005d9282b90ca4cff0921e299540615b6e7683':
      code: '0xef01004954f6161ad5b852f46f40408e18f20f45f81b28'
  says: on key B, the signature by key A gets 0xffffffff
  for:
  - action
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-0x4954f616, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: 'agree: minor wording: the code is a flash-loan/vault bot (owner, vault, sweepToVault), not purely account
    logic; the card does not say so'
- who: reader-107, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: with the delegation given, the account''s code accepts a signed request
    only from the account''s own key (bytecode-level differential) (candidate, bytecode evidence: unverified code);
    refuter agreed, no objections.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Differential own/other and ownb/otherb (only the signature changes per account) show valid for own key, 0xffffffff for another's; cmp/rec bytecode show the ADDRESS comparison."
  claims: "e0b606e54d49e95e92ebb64ef0cc8e106efc5441db369a81259b8aa4374cc499"
related: []
---

## What happens

Its isValidSignature compares the ecrecover result with the address the code runs at. An account that delegates to it gets the valid value for its own key's signature and 0xffffffff for another key's. If that account takes real code, ecrecover stops recovering it.

## Evidence

- [Code](https://etherscan.io/address/0x4954f6161ad5b852f46f40408e18f20f45f81b28#code), unverified: a fresh key given a delegation to it gets the valid value for its own signature and 0xffffffff for another key's.
- [Code](https://etherscan.io/address/0x4954f6161ad5b852f46f40408e18f20f45f81b28#code): bytecode compares the recovered address with the address it runs at.

## Reviewer notes

### Mechanism

Checks: code (contract code at the address), sel (isValidSignature present), cmp (recovered address compared with ADDRESS), rec (recovery call pattern), own/other and ownb/otherb (differential runs with the delegation set on two throwaway keys).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Read from bytecode, not verified source; no decompiler used.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
