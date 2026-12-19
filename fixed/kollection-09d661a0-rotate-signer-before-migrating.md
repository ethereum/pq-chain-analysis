---
id: kollection-09d661a0-rotate-signer-before-migrating
format: 2
title: 'KOLLECTION: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09d661a0524745891046876e84655d0d85469ba9'
  name: KOLLECTION
  code: verified
  code_url: https://etherscan.io/address/0x09d661a0524745891046876e84655d0d85469ba9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0d357823677665ae28fc1ff7d0ab1ce06478dd60'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigningAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x09d661a0524745891046876e84655d0d85469ba9'
  file: contracts/Kollection.sol
  line: 149
  has: return signingAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: verifySig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x09d661a0524745891046876e84655d0d85469ba9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x09d661a0524745891046876e84655d0d85469ba9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x09d661a0524745891046876e84655d0d85469ba9'
  file: contracts/Kollection.sol
  line: 157
  has: function setSigningAddress
  says: setSigningAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x09d661a0524745891046876e84655d0d85469ba9'
  fn: signingAddress()(address)
  is: '0x9a16e09123244c1d387dc3f7f875b00a0ac6cd0d'
  says: The signer it keeps in storage is 0x9a16e09123244c1d387dc3f7f875b00a0ac6cd0d at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x9a16e09123244c1d387dc3f7f875b00a0ac6cd0d'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySig (Kollection.sol:149) compares the ECDSA-recovered address to the stored signingAddress with no 1271 path; owner-only setSigningAddress (157) rotates it; signer 0x9a16\u2026cd0d has no code."
  claims: "d6fdd088c06818e51b7c38bea6274af5a9060b4593bb666272136f31a71a19c3"
related: []
---

## What happens

KOLLECTION checks an ECDSA signature in verifySig and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigningAddress changes the signer.

## Evidence

- [verifySig](https://etherscan.io/address/0x09d661a0524745891046876e84655d0d85469ba9#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigningAddress](https://etherscan.io/address/0x09d661a0524745891046876e84655d0d85469ba9#code) changes the signer; only the owner can call it.
- The signer at the block is [0x9a16…cd0d](https://etherscan.io/address/0x9a16e09123244c1d387dc3f7f875b00a0ac6cd0d), an account without code.

## Reviewer notes

### Mechanism

verifySig (contracts/Kollection.sol, line 147) recovers a signer on line 149 and tests it on line 149 against the signer it keeps in storage (signingAddress() returns 0x9a16e09123244c1d387dc3f7f875b00a0ac6cd0d). Neither isValidSignature selector is in the code, so that account is never asked. setSigningAddress (contracts/Kollection.sol, line 157) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
