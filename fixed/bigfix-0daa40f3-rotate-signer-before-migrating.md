---
id: bigfix-0daa40f3-rotate-signer-before-migrating
format: 2
title: 'BigFix: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0daa40f3f69bdf87343b1d3673ac26952507e283'
  name: BigFix
  code: verified
  code_url: https://etherscan.io/address/0x0daa40f3f69bdf87343b1d3673ac26952507e283#code
  copies: 2
  family: 3ebd725c23ee93b0f371060692397fa8
  upgradeable: 'no'
  admin: '0x4747c87e007361c0e482bc934f8fd1e68055344f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0daa40f3f69bdf87343b1d3673ac26952507e283'
  file: contracts/BigFix.sol
  line: 126
  has: owner() == ECDSA.recover(digest, signature),
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0daa40f3f69bdf87343b1d3673ac26952507e283'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0daa40f3f69bdf87343b1d3673ac26952507e283'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0x0daa40f3f69bdf87343b1d3673ac26952507e283'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0daa40f3f69bdf87343b1d3673ac26952507e283'
  fn: owner()(address)
  is: '0x4747c87e007361c0e482bc934f8fd1e68055344f'
  says: Its owner is 0x4747c87e007361c0e482bc934f8fd1e68055344f at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x4747c87e007361c0e482bc934f8fd1e68055344f'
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (BigFix.sol:126) compares ECDSA.recover with owner(); no 1271 selector; transferOwnership rotates it; owner 0x4747\u2026344f has no code."
  claims: "e706f0ff2e27ffd09f2451d16f67148ca0174318cdd7476282dedba3570111b4"
related: []
---

## What happens

BigFix checks an ECDSA signature in _verify and accepts only its owner. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. transferOwnership changes the signer.

## Evidence

- [_verify](https://etherscan.io/address/0x0daa40f3f69bdf87343b1d3673ac26952507e283#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership](https://etherscan.io/address/0x0daa40f3f69bdf87343b1d3673ac26952507e283#code) changes the signer; only the owner can call it.
- The signer at the block is [0x4747…344f](https://etherscan.io/address/0x4747c87e007361c0e482bc934f8fd1e68055344f), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/BigFix.sol, line 107) recovers a signer on line 126 and tests it on line 126 against its owner (owner() returns 0x4747c87e007361c0e482bc934f8fd1e68055344f). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
