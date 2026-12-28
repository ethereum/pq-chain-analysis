---
id: pmmprotocol-73b920dc-fixed-signer
format: 2
title: 'PMMProtocol: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, takers lose the fill and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x73b920dc64ab6156f2d22b85ab9a9b06e597e154'
  name: PMMProtocol
  code: verified
  code_url: https://etherscan.io/address/0x73b920dc64ab6156f2d22b85ab9a9b06e597e154#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 15411
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x73b920dc64ab6156f2d22b85ab9a9b06e597e154'
  file: src/libraries/CallerAuth.sol
  line: 62
  has: address signer = ECDSA.recover(digest, r, vs);
  says: _verifyAuthCommon recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: maker-1271
  source: '0x73b920dc64ab6156f2d22b85ab9a9b06e597e154'
  file: src/PmmProtocol.sol
  line: 128
  has: if (!ECDSA.isValidSignature(order.makerAddress, orderHash, signature)) {
  says: the contract asks for an ERC-1271 answer only from the order's maker, not from the fixed signer
  for:
  - evidence-1
  - what
- id: match
  source: '0x73b920dc64ab6156f2d22b85ab9a9b06e597e154'
  file: src/libraries/CallerAuth.sol
  line: 63
  has: if (signer != AUTH_SIGNER) revert AUTH_BadAuthSig();
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x73b920dc64ab6156f2d22b85ab9a9b06e597e154'
  file: src/libraries/CallerAuth.sol
  line: 26
  has: AUTH_SIGNER = authSigner;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x73b920dc64ab6156f2d22b85ab9a9b06e597e154'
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
  source: '0x73b920dc64ab6156f2d22b85ab9a9b06e597e154'
  file: 'src/libraries/CallerAuth.sol'
  line: 76
  has: 'if (allowedCallers[i] == msg.sender) return true;'
  says: 'the signed authorisation lists who may call, and the caller must be on that list; the signer is not asked'
  for:
  - what
  - justification
  - notes
- id: guard-1
  source: '0x73b920dc64ab6156f2d22b85ab9a9b06e597e154'
  file: "src/libraries/CallerAuth.sol"
  lines: [65, 67]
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
  claims: "716632c4568f74787f970635a14f2d2a1410d602ae9c469cc6295050d0a56d57"
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the cited transaction ran the signed function; _verifyAuthCommon tests only the named caller and an unused nonce, and the source has no owner or pause"
  claims: "a102aa04ff50122f6141a3ade6bf438d3995ef7bc8e0d879dd73e76e7d8af812"
related: []
---

## What happens

PMMProtocol checks an ECDSA signature in _verifyAuthCommon and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Takers can't make the key vouch; an EIP-7702 delegation still works. The verified source has no function that replaces the signer.

## Evidence

- [_verifyAuthCommon](https://etherscan.io/address/0x73b920dc64ab6156f2d22b85ab9a9b06e597e154#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x73b920dc64ab6156f2d22b85ab9a9b06e597e154#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0x9a2d…d0e6](https://etherscan.io/address/0x9a2d7c63a53c9e40ababe7d285a971c11035d0e6), an account without code.

## Reviewer notes

### Mechanism

_verifyAuthCommon (src/libraries/CallerAuth.sol, line 45) recovers a signer on line 62 and tests it on line 63 against a signer fixed at deployment (AUTH_SIGNER() returns 0x9a2d7c63a53c9e40ababe7d285a971c11035d0e6). That account is never asked: the ERC-1271 branches (PmmProtocol.sol lines 128, 132) are for the order's maker. AUTH_SIGNER is written on line 26 of src/libraries/CallerAuth.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Takers lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the fixed signer: _verifyAuthCommon only recovers and compares; ERC-1271 is asked of the order's maker only.
- 2026-12-23: the check that the code holds no ERC-1271 selector was wrong and is replaced (maker-1271).
- The signed function can still run: it did in the transaction cited (check `signed-tx`). Beside the signature, _verifyAuthCommon tests only that the caller is one the signed data names and that its nonce is unused. The contract has no flag, window, cap, pause or owner.
- The contract last recovered a signature on record on 2026-11-17, recovering 0x9a2d…d0e6; 15,411 transactions called the address in the 90 days before the block. 3 different addresses were recovered on record (a wrong signature recovers a random one).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: read whether the signed function can still run (#209).
