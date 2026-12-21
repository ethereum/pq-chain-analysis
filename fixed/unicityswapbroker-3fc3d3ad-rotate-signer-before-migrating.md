---
id: unicityswapbroker-3fc3d3ad-rotate-signer-before-migrating
format: 2
title: 'UnicitySwapBroker: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3fc3d3ad9ec5fe34dcf72a806b6368de3ed2c4db'
  name: UnicitySwapBroker
  code: verified
  code_url: https://etherscan.io/address/0x3fc3d3ad9ec5fe34dcf72a806b6368de3ed2c4db#code
  copies: 1
  upgradeable: 'no'
  admin: '0x775f5615855fe25a7983b6c1392609f93339543a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setOperator before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3fc3d3ad9ec5fe34dcf72a806b6368de3ed2c4db'
  file: src/UnicitySwapBroker.sol
  line: 415
  has: address signer = ethSignedMessageHash.recover(signature);
  says: _verifyOperatorSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3fc3d3ad9ec5fe34dcf72a806b6368de3ed2c4db'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3fc3d3ad9ec5fe34dcf72a806b6368de3ed2c4db'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x3fc3d3ad9ec5fe34dcf72a806b6368de3ed2c4db'
  file: src/UnicitySwapBroker.sol
  line: 418
  has: if (signer != operator) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x3fc3d3ad9ec5fe34dcf72a806b6368de3ed2c4db'
  file: src/UnicitySwapBroker.sol
  line: 180
  has: function setOperator
  says: setOperator changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3fc3d3ad9ec5fe34dcf72a806b6368de3ed2c4db'
  fn: operator()(address)
  is: '0xed3f3f5974599f6455b06bb566c267cc64a6f1d1'
  says: The signer it keeps in storage is 0xed3f3f5974599f6455b06bb566c267cc64a6f1d1 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xed3f3f5974599f6455b06bb566c267cc64a6f1d1'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Lines 415/418 recover and compare to stored operator; setOperator (line 180, onlyOwner, owner live via 7702) replaces it; operator 0xed3f\u2026f1d1 has no code; no 1271 selectors."
  claims: "02542e9e0a399af7f9b1f096d4fe3bbbadb1bd1e3b1ba42f920959084a774b2d"
related: []
---

## What happens

UnicitySwapBroker checks an ECDSA signature in _verifyOperatorSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setOperator changes the signer.

## Evidence

- [_verifyOperatorSignature](https://etherscan.io/address/0x3fc3d3ad9ec5fe34dcf72a806b6368de3ed2c4db#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setOperator](https://etherscan.io/address/0x3fc3d3ad9ec5fe34dcf72a806b6368de3ed2c4db#code) changes the signer; only the owner can call it.
- The signer at the block is [0xed3f…f1d1](https://etherscan.io/address/0xed3f3f5974599f6455b06bb566c267cc64a6f1d1), an account without code.

## Reviewer notes

### Mechanism

_verifyOperatorSignature (src/UnicitySwapBroker.sol, line 388) recovers a signer on line 415 and tests it on line 418 against the signer it keeps in storage (operator() returns 0xed3f3f5974599f6455b06bb566c267cc64a6f1d1). Neither isValidSignature selector is in the code, so that account is never asked. setOperator (src/UnicitySwapBroker.sol, line 180) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
