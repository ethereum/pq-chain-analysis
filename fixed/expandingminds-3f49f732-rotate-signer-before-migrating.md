---
id: expandingminds-3f49f732-rotate-signer-before-migrating
format: 2
title: 'ExpandingMinds: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f49f7329b5525c55b0152b29f7cb77d04e2f97c'
  name: ExpandingMinds
  code: verified
  code_url: https://etherscan.io/address/0x3f49f7329b5525c55b0152b29f7cb77d04e2f97c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc91bc8eefb4e297a553273fa2e9af9b7791dc6b8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAuthorizerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3f49f7329b5525c55b0152b29f7cb77d04e2f97c'
  file: contracts/ExpandingMinds.sol
  line: 72
  has: ECDSA.recover(message, signature_) == authorizerAddress,
  says: qualifiedMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3f49f7329b5525c55b0152b29f7cb77d04e2f97c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3f49f7329b5525c55b0152b29f7cb77d04e2f97c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x3f49f7329b5525c55b0152b29f7cb77d04e2f97c'
  file: contracts/ExpandingMinds.sol
  line: 106
  has: function setAuthorizerAddress
  says: setAuthorizerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3f49f7329b5525c55b0152b29f7cb77d04e2f97c'
  fn: authorizer()(address)
  is: '0x2e54cb0b8e1b2c3a226ae9b73bdf87584e223d50'
  says: The signer it keeps in storage is 0x2e54cb0b8e1b2c3a226ae9b73bdf87584e223d50 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x2e54cb0b8e1b2c3a226ae9b73bdf87584e223d50'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Settled: qualifiedMint (line 72) compares ECDSA.recover with the stored authorizerAddress, there is no 1271 selector, and the owner-only setter is on line 106. The signer 0x2e54\u2026 has no code."
  claims: "3bf9106d92872029182f810d36abd9c2ac7a6dd68297e0eab57aa38513cf26e2"
related: []
---

## What happens

ExpandingMinds accepts a call to qualifiedMint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAuthorizerAddress changes the signer.

## Evidence

- [qualifiedMint](https://etherscan.io/address/0x3f49f7329b5525c55b0152b29f7cb77d04e2f97c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAuthorizerAddress](https://etherscan.io/address/0x3f49f7329b5525c55b0152b29f7cb77d04e2f97c#code) changes the signer; only the owner can call it.
- The signer at the block is [0x2e54…3d50](https://etherscan.io/address/0x2e54cb0b8e1b2c3a226ae9b73bdf87584e223d50), an account without code.

## Reviewer notes

### Mechanism

qualifiedMint (contracts/ExpandingMinds.sol, line 53) recovers a signer on line 72 and tests it on line 72 against the signer it keeps in storage (authorizer() returns 0x2e54cb0b8e1b2c3a226ae9b73bdf87584e223d50). Neither isValidSignature selector is in the code, so that account is never asked. setAuthorizerAddress (contracts/ExpandingMinds.sol, line 106) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
