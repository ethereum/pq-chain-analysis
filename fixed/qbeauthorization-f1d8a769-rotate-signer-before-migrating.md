---
id: qbeauthorization-f1d8a769-rotate-signer-before-migrating
format: 2
title: 'QBEAuthorization: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf1d8a7692e8278a2f190b693f5de852ed742641a'
  name: QBEAuthorization
  code: verified
  code_url: https://etherscan.io/address/0xf1d8a7692e8278a2f190b693f5de852ed742641a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf44c031250abf1bc0cf9d1d8c05000dbe456483f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf1d8a7692e8278a2f190b693f5de852ed742641a'
  file: project:/contracts/QBEAuthorization.sol
  line: 23
  has: 'require(signer == keccak256(abi.encodePacked(_address)).toEthSignedMessageHash().recover(signature), "Invalid '
  says: checkIfWhitelisted recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf1d8a7692e8278a2f190b693f5de852ed742641a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf1d8a7692e8278a2f190b693f5de852ed742641a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xf1d8a7692e8278a2f190b693f5de852ed742641a'
  file: project:/contracts/QBEAuthorization.sol
  line: 34
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xf1d8a7692e8278a2f190b693f5de852ed742641a'
  fn: signer()(address)
  is: '0x177b758bff69f0f2ed4d1af587e4065a4d307a65'
  says: The signer it keeps in storage is 0x177b758bff69f0f2ed4d1af587e4065a4d307a65 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x177b758bff69f0f2ed4d1af587e4065a4d307a65'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 23 checks the ECDSA recovery against the stored signer. setSigner (line 34) is onlyOwner, the owner is a live EOA (nonce 8), the signer has no code and there is no 1271 selector."
  claims: "ebfc33ff07108bb7f657cd9c7143d9bf68d438c8d385da30a27357b95c9058ed"
related: []
---

## What happens

QBEAuthorization checks an ECDSA signature in checkIfWhitelisted and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [checkIfWhitelisted](https://etherscan.io/address/0xf1d8a7692e8278a2f190b693f5de852ed742641a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xf1d8a7692e8278a2f190b693f5de852ed742641a#code) changes the signer; only the owner can call it.
- The signer at the block is [0x177b…7a65](https://etherscan.io/address/0x177b758bff69f0f2ed4d1af587e4065a4d307a65), an account without code.

## Reviewer notes

### Mechanism

checkIfWhitelisted (project:/contracts/QBEAuthorization.sol, line 22) recovers a signer on line 23 and tests it on line 23 against the signer it keeps in storage (signer() returns 0x177b758bff69f0f2ed4d1af587e4065a4d307a65). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (project:/contracts/QBEAuthorization.sol, line 34) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
