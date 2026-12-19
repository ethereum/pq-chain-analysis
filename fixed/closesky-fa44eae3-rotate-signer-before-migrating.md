---
id: closesky-fa44eae3-rotate-signer-before-migrating
format: 2
title: 'CloseSky: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa44eae37f312080755886c9f23d572afbfab1d9'
  name: CloseSky
  code: verified
  code_url: https://etherscan.io/address/0xfa44eae37f312080755886c9f23d572afbfab1d9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8cc432ce8654a8d39b7c9f112b0ab743ecf1acb7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setVerifierAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfa44eae37f312080755886c9f23d572afbfab1d9'
  file: contracts/opensky.sol
  line: 59
  has: address hash_address = ecrecover(finalHash, v, r, s);
  says: requireValidSign recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfa44eae37f312080755886c9f23d572afbfab1d9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfa44eae37f312080755886c9f23d572afbfab1d9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xfa44eae37f312080755886c9f23d572afbfab1d9'
  file: contracts/opensky.sol
  line: 60
  has: 'require(hash_address == _verifier, "CloseSky: Invalid signature");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xfa44eae37f312080755886c9f23d572afbfab1d9'
  file: contracts/opensky.sol
  line: 67
  has: function setVerifierAddress
  says: setVerifierAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xfa44eae37f312080755886c9f23d572afbfab1d9'
  fn: _verifier()(address)
  is: '0xaaaa0fbaef82c76d332bf3f11c6e30af0976626e'
  says: The signer it keeps in storage is 0xaaaa0fbaef82c76d332bf3f11c6e30af0976626e at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xaaaa0fbaef82c76d332bf3f11c6e30af0976626e'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: opensky.sol:59-60 checks the ecrecover result against the stored _verifier, and setVerifierAddress (line 67, onlyOwner) replaces it. At the block the signer 0xaaaa\u2026626e has no code."
  claims: "d1e18777926e613671294498295b9a274a1cd00cb638ef2ce36859b6a27842cd"
related: []
---

## What happens

CloseSky checks an ECDSA signature in requireValidSign and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setVerifierAddress changes the signer.

## Evidence

- [requireValidSign](https://etherscan.io/address/0xfa44eae37f312080755886c9f23d572afbfab1d9#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setVerifierAddress](https://etherscan.io/address/0xfa44eae37f312080755886c9f23d572afbfab1d9#code) changes the signer; only the owner can call it.
- The signer at the block is [0xaaaa…626e](https://etherscan.io/address/0xaaaa0fbaef82c76d332bf3f11c6e30af0976626e), an account without code.

## Reviewer notes

### Mechanism

requireValidSign (contracts/opensky.sol, line 52) recovers a signer on line 59 and tests it on line 60 against the signer it keeps in storage (_verifier() returns 0xaaaa0fbaef82c76d332bf3f11c6e30af0976626e). Neither isValidSignature selector is in the code, so that account is never asked. setVerifierAddress (contracts/opensky.sol, line 67) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
