---
id: mockpresalenft-0b536ea9-rotate-signer-before-migrating
format: 2
title: 'MockPresaleNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b536ea94ebda443f0aeba76a49559a322e9493d'
  name: MockPresaleNFT
  code: verified
  code_url: https://etherscan.io/address/0x0b536ea94ebda443f0aeba76a49559a322e9493d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdeb9e55e0f20bc59029271372ecea50e67182a3a'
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
  source: '0x0b536ea94ebda443f0aeba76a49559a322e9493d'
  file: contracts/mock/MockPresaleNFT.sol
  line: 84
  has: address recovered = ECDSA.recover(ECDSA.toEthSignedMessageHash(digest), signature);
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0b536ea94ebda443f0aeba76a49559a322e9493d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0b536ea94ebda443f0aeba76a49559a322e9493d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x0b536ea94ebda443f0aeba76a49559a322e9493d'
  file: contracts/mock/MockPresaleNFT.sol
  line: 85
  has: return recovered == authorizedSigner && recovered != address(0);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0b536ea94ebda443f0aeba76a49559a322e9493d'
  file: contracts/mock/MockPresaleNFT.sol
  line: 113
  has: function setAuthorizedSigner
  says: setAuthorizedSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0b536ea94ebda443f0aeba76a49559a322e9493d'
  fn: authorizedSigner()(address)
  is: '0xe605fd2d2666f837a48c67076f386063941a2250'
  says: The signer it keeps in storage is 0xe605fd2d2666f837a48c67076f386063941a2250 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xe605fd2d2666f837a48c67076f386063941a2250'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifySignature (lines 84-85) accepts only stored authorizedSigner, no 1271 selector; owner-only setAuthorizedSigner (line 113) rotates it; signer 0xe605\u20262250 has no code; owner is a live account."
  claims: "7b6167926317181b96b11d2cbcecf30e93b0700642453266d7790ee9cb2c3377"
related: []
---

## What happens

MockPresaleNFT checks an ECDSA signature in _verifySignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAuthorizedSigner changes the signer.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x0b536ea94ebda443f0aeba76a49559a322e9493d#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAuthorizedSigner](https://etherscan.io/address/0x0b536ea94ebda443f0aeba76a49559a322e9493d#code) changes the signer; only the owner can call it.
- The signer at the block is [0xe605…2250](https://etherscan.io/address/0xe605fd2d2666f837a48c67076f386063941a2250), an account without code.

## Reviewer notes

### Mechanism

_verifySignature (contracts/mock/MockPresaleNFT.sol, line 82) recovers a signer on line 84 and tests it on line 85 against the signer it keeps in storage (authorizedSigner() returns 0xe605fd2d2666f837a48c67076f386063941a2250). Neither isValidSignature selector is in the code, so that account is never asked. setAuthorizedSigner (contracts/mock/MockPresaleNFT.sol, line 113) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
