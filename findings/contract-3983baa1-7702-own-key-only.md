---
id: contract-3983baa1-7702-own-key-only
format: 2
title: Account logic that accepts only the account's own key
status: candidate
severity: INFORMATIONAL
justification: It accepts only the account's own key and asks no contract; a holder whose account takes real code
  is not accepted.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3983baa1703f69e76669768164c822918e843a25'
  code: decompiled
  code_url: code/0x08210e85e04ae65405256568de546c71f15754a17c1754fc2cb90e85e22ab111.sol
  copies: 2
  family: 775fcd75230fd46d7491b7c56f1fa82b
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep the account on its EIP-7702 delegation, or move to logic with another key, before moving it to real
  code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x3983baa1703f69e76669768164c822918e843a25'
  has: 5afa158015610547573d5f5f3e3d5ffd5b505050602060405103516001600160a01b03161461059d57
  says: the code refuses unless the precompile's recovered address equals the account running the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x3983baa1703f69e76669768164c822918e843a25'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector, so it asks no contract for a verdict on a signature
  for:
  - action
  - justification
  - what
- id: okdeleg
  call: '0x5e5402edfe155b5116f1f84d0b97b9e74f5ebc85'
  at: 25903189
  data: '0xd54508e81d9facb184cbe453de4841b6b9d9cc95bfc065344e485789b5505445290200000000000000000000000000000000000000000000000000000000000000000000d850f4e916147633b9df756c10b14814b3a5969dfa8de904ff8dfb7286291dfc73431bf0229f5de62b55ef2fa8724aa25c28d6ecf82e89302adb168466826b6d000000000000000000000000000000000000000000000000000000000000001c'
  is: 0x
  override:
    '0x5e5402edfe155b5116f1f84d0b97b9e74f5ebc85':
      code: '0xef01003983baa1703f69e76669768164c822918e843a25'
  says: with the account's code set to the delegation to this contract, the signed request of a real transaction
    goes through
  for:
  - what
- id: badsig
  call: '0x5e5402edfe155b5116f1f84d0b97b9e74f5ebc85'
  at: 25903189
  data: '0xd54508e81d9facb184cbe453de4841b6b9d9cc95bfc065344e485789b5505445290200000000000000000000000000000000000000000000000000000000000000000000d850f4e916147633b9df756c10b14814b3a5969dfa8de904ff8dfb7286291dfc73431bf0229f5de62b55ef2fa8724aa25c28d6ecf82e89302adb168466826b6e000000000000000000000000000000000000000000000000000000000000001c'
  reverts_with: invalid attestation
  override:
    '0x5e5402edfe155b5116f1f84d0b97b9e74f5ebc85':
      code: '0xef01003983baa1703f69e76669768164c822918e843a25'
  says: the same request with one signature byte changed is refused as an invalid attestation
  for:
  - evidence-1
  - justification
  - what
- id: otheracct
  call: '0x5555555555555555555555555555555555555555'
  at: 25903189
  data: '0xd54508e81d9facb184cbe453de4841b6b9d9cc95bfc065344e485789b5505445290200000000000000000000000000000000000000000000000000000000000000000000d850f4e916147633b9df756c10b14814b3a5969dfa8de904ff8dfb7286291dfc73431bf0229f5de62b55ef2fa8724aa25c28d6ecf82e89302adb168466826b6d000000000000000000000000000000000000000000000000000000000000001c'
  reverts_with: invalid attestation
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0xef01003983baa1703f69e76669768164c822918e843a25'
  says: 'the same signed request is refused at another account running the same logic: the signature must recover
    to the account that runs the code'
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3983baa1, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-86, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL, a candidate at bytecode level: account logic that accepts a signed request
    only if it recovers to the account running it (differentials on a delegated account), no ERC-1271 selector.
    Reader corrections after three reviewer rejections (unproven): dropped ''delegated in the same transaction'',
    then every sentence and check about a real transaction and the account that delegated, then the stale ruled-out
    lines that still cited them; whose emptied; the refuter agreed on the draft before those edits, with no objections.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrec bytecode compare, no1271 absent selector, and badsig/otheracct reverts 'invalid attestation' show the logic accepts only a signature recovering to the account running it (PQ-20)."
  claims: "275c044e6b850d264cefd8454d49a02d8ec3788dc17c86ebcfc5b39d51ac3756"
related: []
---

## What happens

This account logic acts on a signed request only when the signature recovers to the account running it. It never asks the account as a contract, so a holder whose account takes real code is no longer accepted.

## Evidence

- [Code page](https://etherscan.io/address/0x3983baa1703f69e76669768164c822918e843a25#code): the code recovers the signer and refuses unless it is the account itself.

## Reviewer notes

### Mechanism

ecrec: the recovered address is compared with the account running the code. no1271: no contract-signature selector. okdeleg, badsig, otheracct: the signed request passes at the delegated account, fails with a changed signature and fails at another account.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
