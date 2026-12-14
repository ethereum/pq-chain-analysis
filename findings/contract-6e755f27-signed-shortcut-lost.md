---
id: contract-6e755f27-signed-shortcut-lost
format: 2
title: Signed shortcut stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A signer with real code would be refused by the signed call; the direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6e755f27cfbb8ea5e2c9b1042b3ec33d0a61dd73'
  code: bytecode
  code_url: https://etherscan.io/address/0x6e755f27cfbb8ea5e2c9b1042b3ec33d0a61dd73#code
  copies: 3
  family: a77487bffed90c1e3f0e6170a897442d
  upgradeable: 'no'
  admin: '0xcc62552df3a11d369da8c9ec6af9757f45cc1f79'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use the direct call before moving your account to real code; an EIP-7702 delegation is not affected.
evidence_level: bytecode
checks:
- id: live
  call: '0x6e755f27cfbb8ea5e2c9b1042b3ec33d0a61dd73'
  data: '0xc3cda52000000000000000000000000010000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c4ccf14933d84fbc34b3f934d459e9f94b5db5907b249aaad3946ca3110ffab6c4ec5c43c7f916537ef1725218e752b3213e3bd8ff6dcdc13fd692236ed39efed'
  from: '0x2000000000000000000000000000000000000003'
  is: 0x
  says: a call carrying a valid ECDSA signature of a throwaway key (nonce 0, far expiry) is accepted
  for:
  - justification
  - what
- id: badsig
  call: '0x6e755f27cfbb8ea5e2c9b1042b3ec33d0a61dd73'
  data: '0xc3cda52000000000000000000000000010000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000004ccf14933d84fbc34b3f934d459e9f94b5db5907b249aaad3946ca3110ffab6c4ec5c43c7f916537ef1725218e752b3213e3bd8ff6dcdc13fd692236ed39efed'
  reverts_with: 'LUA::delegateBySig: invalid signature'
  says: the same call with an unrecoverable signature is refused, so the signature is what the call relies on
  for:
  - what
- id: expiry
  call: '0x6e755f27cfbb8ea5e2c9b1042b3ec33d0a61dd73'
  data: '0xc3cda520000000000000000000000000100000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c4ccf14933d84fbc34b3f934d459e9f94b5db5907b249aaad3946ca3110ffab6c4ec5c43c7f916537ef1725218e752b3213e3bd8ff6dcdc13fd692236ed39efed'
  reverts_with: 'LUA::delegateBySig: signature expired'
  says: the same call with an expiry in the past is refused
  for:
  - what
- id: direct
  call: '0x6e755f27cfbb8ea5e2c9b1042b3ec33d0a61dd73'
  data: '0x5c19a95c0000000000000000000000001000000000000000000000000000000000000002'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 0x
  says: the direct call with one address argument succeeds from the signing account itself
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0x6e755f27cfbb8ea5e2c9b1042b3ec33d0a61dd73'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no1271legacy
  bytecode: '0x6e755f27cfbb8ea5e2c9b1042b3ec33d0a61dd73'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector either
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x6e755f27cfbb8ea5e2c9b1042b3ec33d0a61dd73'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000000'
  says: total supply reads 10000000000000000000000000000
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; the refuter was unsure only about an EIP-8151 replay (none listed); no objection
    to a claim.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: live check shows a valid signature accepted (state live), badsig/expiry show it is read, no1271/no1271legacy show selectors absent, direct succeeds, supply read as stated"
  claims: "617a0f5003789f8d2dd35f0de74bec5dc26a531f5b58fe1fd7c8db8f381a3998"
related: []
---

## What happens

The token has a total supply of 10000000000000000000000000000 and accepts a call with a valid ECDSA signature. The code has no ERC-1271 selector, so a signer whose account takes real code is not asked; the direct call from the holder works.

## Evidence

- [Code page](https://etherscan.io/address/0x6e755f27cfbb8ea5e2c9b1042b3ec33d0a61dd73#code) holds no ERC-1271 selector.

## Reviewer notes

### Mechanism

live accepts a valid signature; badsig and expiry show the signature and expiry are read; no1271 and no1271legacy show no ERC-1271 selector in the code; direct succeeds from the signing account.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a nonce or expiry guard closing the path: live passes at nonce 0 and expiry shows only an expired call is refused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
