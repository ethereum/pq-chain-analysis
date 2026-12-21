---
id: hightableog-5992538a-rotate-signer-before-migrating
format: 2
title: 'HightableOG: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5992538ac9dd92a9e864368c0ee7e23c134f705c'
  name: HightableOG
  code: verified
  code_url: https://etherscan.io/address/0x5992538ac9dd92a9e864368c0ee7e23c134f705c#code
  copies: 1
  admin: '0x48cb70861b3a6c012b621539ced6d60c9ed39431'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setWhitelistSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5992538ac9dd92a9e864368c0ee7e23c134f705c'
  file: HightableOG.sol
  line: 1731
  has: return ethHashMessage.recover(_signature) == whitelistSigner;
  says: isAuthorized recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5992538ac9dd92a9e864368c0ee7e23c134f705c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5992538ac9dd92a9e864368c0ee7e23c134f705c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x5992538ac9dd92a9e864368c0ee7e23c134f705c'
  file: HightableOG.sol
  line: 1706
  has: function setWhitelistSigner
  says: setWhitelistSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5992538ac9dd92a9e864368c0ee7e23c134f705c'
  fn: whitelistSigner()(address)
  is: '0xae0123c2efbc5ee44bcb70f79d1d0a1d270b39d1'
  says: The signer it keeps in storage is 0xae0123c2efbc5ee44bcb70f79d1d0a1d270b39d1 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xae0123c2efbc5ee44bcb70f79d1d0a1d270b39d1'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews: []
related: []
---

## What happens

HightableOG checks an ECDSA signature in isAuthorized and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setWhitelistSigner changes the signer.

## Evidence

- [isAuthorized](https://etherscan.io/address/0x5992538ac9dd92a9e864368c0ee7e23c134f705c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setWhitelistSigner](https://etherscan.io/address/0x5992538ac9dd92a9e864368c0ee7e23c134f705c#code) changes the signer; only the owner can call it.
- The signer at the block is [0xae01…39d1](https://etherscan.io/address/0xae0123c2efbc5ee44bcb70f79d1d0a1d270b39d1), an account without code.

## Reviewer notes

### Mechanism

isAuthorized (HightableOG.sol, line 1727) recovers a signer on line 1731 and tests it on line 1731 against the signer it keeps in storage (whitelistSigner() returns 0xae0123c2efbc5ee44bcb70f79d1d0a1d270b39d1). Neither isValidSignature selector is in the code, so that account is never asked. setWhitelistSigner (HightableOG.sol, line 1706) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
