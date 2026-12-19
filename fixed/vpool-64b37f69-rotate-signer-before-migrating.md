---
id: vpool-64b37f69-rotate-signer-before-migrating
format: 2
title: 'VPool: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64b37f69579fc7b4793cac5e9b9db773a1858bf4'
  name: VPool
  code: verified
  code_url: https://etherscan.io/address/0x64b37f69579fc7b4793cac5e9b9db773a1858bf4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xed348e76793c98f0b9e60225deaafb2d30f3ac43'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateManager before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x64b37f69579fc7b4793cac5e9b9db773a1858bf4'
  file: contracts/VPool.sol
  line: 39
  has: address signer = ecrecover(m, v, r, s);
  says: withdraw recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x64b37f69579fc7b4793cac5e9b9db773a1858bf4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x64b37f69579fc7b4793cac5e9b9db773a1858bf4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x64b37f69579fc7b4793cac5e9b9db773a1858bf4'
  file: contracts/VPool.sol
  line: 40
  has: require(signer == publicKey,"Signature verification failed !");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x64b37f69579fc7b4793cac5e9b9db773a1858bf4'
  file: contracts/VPool.sol
  line: 17
  has: function updateManager
  says: updateManager changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x64b37f69579fc7b4793cac5e9b9db773a1858bf4'
  fn: publicKey()(address)
  is: '0xd1447b1421e696dcb115f2f342ca8542ff41218f'
  says: The signer it keeps in storage is 0xd1447b1421e696dcb115f2f342ca8542ff41218f at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xd1447b1421e696dcb115f2f342ca8542ff41218f'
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
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: withdraw only accepts an ECDSA recovery equal to stored publicKey (VPool.sol:39-40), with no 1271 path; the live owner can replace it via updateManager; the signer 0xd144\u2026218f has no code."
  claims: "395357d0e21cc6cb258f71d12cee8aa5d894ee0f6ab1f0567a470911c8110813"
related: []
---

## What happens

VPool accepts a call to withdraw only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateManager changes the signer.

## Evidence

- [withdraw](https://etherscan.io/address/0x64b37f69579fc7b4793cac5e9b9db773a1858bf4#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateManager](https://etherscan.io/address/0x64b37f69579fc7b4793cac5e9b9db773a1858bf4#code) changes the signer; only the owner can call it.
- The signer at the block is [0xd144…218f](https://etherscan.io/address/0xd1447b1421e696dcb115f2f342ca8542ff41218f), an account without code.

## Reviewer notes

### Mechanism

withdraw (contracts/VPool.sol, line 33) recovers a signer on line 39 and tests it on line 40 against the signer it keeps in storage (publicKey() returns 0xd1447b1421e696dcb115f2f342ca8542ff41218f). Neither isValidSignature selector is in the code, so that account is never asked. updateManager (contracts/VPool.sol, line 17) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
