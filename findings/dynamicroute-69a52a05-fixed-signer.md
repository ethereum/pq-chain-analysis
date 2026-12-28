---
id: dynamicroute-69a52a05-fixed-signer
format: 2
title: 'DynamicRoute: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, takers lose the fill and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x69a52a0570636ca391175ce619bbb9d348040bbc'
  name: DynamicRoute
  code: verified
  code_url: https://etherscan.io/address/0x69a52a0570636ca391175ce619bbb9d348040bbc#code
  copies: 2
  family: 1244851b2205da27f0cd58e0e5294bd5
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 128057
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x69a52a0570636ca391175ce619bbb9d348040bbc'
  file: contracts/8/libraries/CallerAuth.sol
  line: 57
  has: address signer = ECDSA.recover(digest, r, vs);
  says: _verifyAuthCommon recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x69a52a0570636ca391175ce619bbb9d348040bbc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x69a52a0570636ca391175ce619bbb9d348040bbc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x69a52a0570636ca391175ce619bbb9d348040bbc'
  file: contracts/8/libraries/CallerAuth.sol
  line: 58
  has: if (signer != AUTH_SIGNER) revert AUTH_BadAuthSig();
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x69a52a0570636ca391175ce619bbb9d348040bbc'
  file: contracts/8/libraries/CallerAuth.sol
  line: 23
  has: AUTH_SIGNER = authSigner;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x69a52a0570636ca391175ce619bbb9d348040bbc'
  fn: AUTH_SIGNER()(address)
  is: '0x9a2d7c63a53c9e40ababe7d285a971c11035d0e6'
  says: A signer fixed at deployment is 0x9a2d7c63a53c9e40ababe7d285a971c11035d0e6 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x9a2d7c63a53c9e40ababe7d285a971c11035d0e6'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0x8e17dd48c26ad50d539870699dcebef0575de1e670bf50c2d35727f569c6b3cb'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: who-sends
  source: '0x69a52a0570636ca391175ce619bbb9d348040bbc'
  file: 'contracts/8/libraries/CallerAuth.sol'
  line: 70
  has: 'if (allowedCallers[i] == msg.sender) return true;'
  says: 'the signed authorisation lists who may call, and the caller must be on that list; the signer is not asked'
  for:
  - what
  - justification
  - notes
- id: guard-1
  source: '0x69a52a0570636ca391175ce619bbb9d348040bbc'
  file: "contracts/8/libraries/CallerAuth.sol"
  lines: [60, 62]
  has: "if (!_isAllowedCaller(allowedCallers)) revert AUTH_UntrustedCaller();\n\n        _useNonce(nonce);"
  says: "the caller and a nonce that works once are the only other tests"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: takers need the key's signature and lose the fill; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "b25ba1120368b5fd779d5a53fc830312787d0677567121291496767c4dc51d48"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran clean at the block, and the new reading of whether the signed function can still run holds against the source and the state."
  claims: "522c7cb03c4268698a68b2d59eef5f54e0860441e71681c72b3ad24195417c33"
related: []
---

## What happens

DynamicRoute checks an ECDSA signature in _verifyAuthCommon and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Takers can't make the key vouch; an EIP-7702 delegation still works. The verified source has no function that replaces the signer.

## Evidence

- [_verifyAuthCommon](https://etherscan.io/address/0x69a52a0570636ca391175ce619bbb9d348040bbc#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x69a52a0570636ca391175ce619bbb9d348040bbc#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0x9a2d…d0e6](https://etherscan.io/address/0x9a2d7c63a53c9e40ababe7d285a971c11035d0e6), an account without code.

## Reviewer notes

### Mechanism

_verifyAuthCommon (contracts/8/libraries/CallerAuth.sol, line 41) recovers a signer on line 57 and tests it on line 58 against a signer fixed at deployment (AUTH_SIGNER() returns 0x9a2d7c63a53c9e40ababe7d285a971c11035d0e6). Neither isValidSignature selector is in the code, so that account is never asked. AUTH_SIGNER is written on line 23 of contracts/8/libraries/CallerAuth.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Takers lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: it did in the transaction cited (check `signed-tx`). Beside the signature, _verifyAuthCommon tests only that the caller is one the signed data names and that its nonce is unused. The contract has no flag, window, cap, pause or owner.
- The contract last recovered a signature on record on 2026-11-18, recovering 0x9a2d…d0e6; 128,057 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: read whether the signed function can still run (#209).
