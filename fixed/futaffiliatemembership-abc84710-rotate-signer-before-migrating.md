---
id: futaffiliatemembership-abc84710-rotate-signer-before-migrating
format: 2
title: 'FUTAffiliateMembership: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xabc84710f5b23cb4fc3632879a61e48c2a4b5bbf'
  name: FUTAffiliateMembership
  code: verified
  code_url: https://etherscan.io/address/0xabc84710f5b23cb4fc3632879a61e48c2a4b5bbf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x001a7f106a754a6c797d3277f0b82e98f5bf4c7a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAuthorizedSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xabc84710f5b23cb4fc3632879a61e48c2a4b5bbf'
  file: FutMembers.sol
  line: 372
  has: ECDSA.recover(
  says: _verifyPayload recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xabc84710f5b23cb4fc3632879a61e48c2a4b5bbf'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xabc84710f5b23cb4fc3632879a61e48c2a4b5bbf'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xabc84710f5b23cb4fc3632879a61e48c2a4b5bbf'
  file: FutMembers.sol
  line: 378
  has: recoveredSigner == authorizedSigner,
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xabc84710f5b23cb4fc3632879a61e48c2a4b5bbf'
  file: FutMembers.sol
  line: 480
  has: function setAuthorizedSigner
  says: setAuthorizedSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xabc84710f5b23cb4fc3632879a61e48c2a4b5bbf'
  fn: authorizedSigner()(address)
  is: '0x001a7f106a754a6c797d3277f0b82e98f5bf4c7a'
  says: The signer it keeps in storage is 0x001a7f106a754a6c797d3277f0b82e98f5bf4c7a at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x001a7f106a754a6c797d3277f0b82e98f5bf4c7a'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifyPayload (FutMembers.sol:372,378) requires ECDSA.recover to equal the stored authorizedSigner, whose account (0x001a\u20264c7a) has no code; the owner-only setAuthorizedSigner (line 480) can replace it. No ERC-1271 path."
  claims: "eba8d91cc8af6c85892dad66fb19e236cccfa1ac35b4eb4c9a7c45e36e4cbebf"
related: []
---

## What happens

FUTAffiliateMembership checks an ECDSA signature in _verifyPayload and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAuthorizedSigner changes the signer.

## Evidence

- [_verifyPayload](https://etherscan.io/address/0xabc84710f5b23cb4fc3632879a61e48c2a4b5bbf#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAuthorizedSigner](https://etherscan.io/address/0xabc84710f5b23cb4fc3632879a61e48c2a4b5bbf#code) changes the signer; only the owner can call it.
- The signer at the block is [0x001a…4c7a](https://etherscan.io/address/0x001a7f106a754a6c797d3277f0b82e98f5bf4c7a), an account without code.

## Reviewer notes

### Mechanism

_verifyPayload (FutMembers.sol, line 333) recovers a signer on line 372 and tests it on line 378 against the signer it keeps in storage (authorizedSigner() returns 0x001a7f106a754a6c797d3277f0b82e98f5bf4c7a). Neither isValidSignature selector is in the code, so that account is never asked. setAuthorizedSigner (FutMembers.sol, line 480) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
