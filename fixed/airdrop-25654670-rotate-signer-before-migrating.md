---
id: airdrop-25654670-rotate-signer-before-migrating
format: 2
title: 'Airdrop: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2565467093408da0115bd0e12c998cd4db08413d'
  name: Airdrop
  code: verified
  code_url: https://etherscan.io/address/0x2565467093408da0115bd0e12c998cd4db08413d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5aa4e90dc2452195a5e5654f549df0f2bc5d9996'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2565467093408da0115bd0e12c998cd4db08413d'
  file: contracts/EIP712Verifier.sol
  line: 20
  has: address recovered_signer = ecrecover(digest, v, r, s);
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2565467093408da0115bd0e12c998cd4db08413d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2565467093408da0115bd0e12c998cd4db08413d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x2565467093408da0115bd0e12c998cd4db08413d'
  file: contracts/EIP712Verifier.sol
  line: 21
  has: if (recovered_signer != external_signer) {
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x2565467093408da0115bd0e12c998cd4db08413d'
  file: contracts/Airdrop.sol
  line: 76
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x2565467093408da0115bd0e12c998cd4db08413d'
  fn: external_signer()(address)
  is: '0xc14649c7f1977b657f6100a18bfd1ecac7b21d89'
  says: The signer it keeps in storage is 0xc14649c7f1977b657f6100a18bfd1ecac7b21d89 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xc14649c7f1977b657f6100a18bfd1ecac7b21d89'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verify (EIP712Verifier.sol:20-30) accepts only the stored external_signer, which has no code. Owner-only changeSigner (Airdrop.sol:76) can replace it, and the owner is an EOA. No 1271 path exists."
  claims: "1ee02fa73bf108ed10d815e8a76704cd4788f5142d50a045be960920d2fb2a93"
related: []
---

## What happens

Airdrop checks an ECDSA signature in verify and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. changeSigner changes the signer.

## Evidence

- [verify](https://etherscan.io/address/0x2565467093408da0115bd0e12c998cd4db08413d#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSigner](https://etherscan.io/address/0x2565467093408da0115bd0e12c998cd4db08413d#code) changes the signer; only the owner can call it.
- The signer at the block is [0xc146…1d89](https://etherscan.io/address/0xc14649c7f1977b657f6100a18bfd1ecac7b21d89), an account without code.

## Reviewer notes

### Mechanism

verify (contracts/EIP712Verifier.sol, line 18) recovers a signer on line 20 and tests it on line 21 against the signer it keeps in storage (external_signer() returns 0xc14649c7f1977b657f6100a18bfd1ecac7b21d89). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/Airdrop.sol, line 76) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
