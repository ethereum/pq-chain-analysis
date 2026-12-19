---
id: passionspaces-816d7d36-rotate-signer-before-migrating
format: 2
title: 'PassionSpaces: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x816d7d3643f4bd698f11ae235aafcf2a2a485570'
  name: PassionSpaces
  code: verified
  code_url: https://etherscan.io/address/0x816d7d3643f4bd698f11ae235aafcf2a2a485570#code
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
  source: '0x816d7d3643f4bd698f11ae235aafcf2a2a485570'
  file: contracts/Mixins/AuthorizerV1.sol
  line: 41
  has: ECDSA.recover(message, signature_) == authorizerAddress,
  says: requireRecovery recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x816d7d3643f4bd698f11ae235aafcf2a2a485570'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x816d7d3643f4bd698f11ae235aafcf2a2a485570'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x816d7d3643f4bd698f11ae235aafcf2a2a485570'
  file: contracts/Mixins/AuthorizerV1.sol
  line: 56
  has: function setAuthorizerAddress
  says: setAuthorizerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x816d7d3643f4bd698f11ae235aafcf2a2a485570'
  fn: authorizer()(address)
  is: '0x193a08f09201316c699da0bcd64248af1e8ba463'
  says: The signer it keeps in storage is 0x193a08f09201316c699da0bcd64248af1e8ba463 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x193a08f09201316c699da0bcd64248af1e8ba463'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: AuthorizerV1.sol:41 compares ECDSA.recover with stored authorizerAddress, no 1271 selector; owner-only setAuthorizerAddress (line 56) rotates it; signer 0x193a\u2026a463 has no code."
  claims: "714ccb5e56f1ddbae8f4b7c3205af292a2e4380ea42abc8f2c2f1d47a94a9976"
related: []
---

## What happens

PassionSpaces checks an ECDSA signature in requireRecovery and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAuthorizerAddress changes the signer.

## Evidence

- [requireRecovery](https://etherscan.io/address/0x816d7d3643f4bd698f11ae235aafcf2a2a485570#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAuthorizerAddress](https://etherscan.io/address/0x816d7d3643f4bd698f11ae235aafcf2a2a485570#code) changes the signer; only the owner can call it.
- The signer at the block is [0x193a…a463](https://etherscan.io/address/0x193a08f09201316c699da0bcd64248af1e8ba463), an account without code.

## Reviewer notes

### Mechanism

requireRecovery (contracts/Mixins/AuthorizerV1.sol, line 32) recovers a signer on line 41 and tests it on line 41 against the signer it keeps in storage (authorizer() returns 0x193a08f09201316c699da0bcd64248af1e8ba463). Neither isValidSignature selector is in the code, so that account is never asked. setAuthorizerAddress (contracts/Mixins/AuthorizerV1.sol, line 56) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
