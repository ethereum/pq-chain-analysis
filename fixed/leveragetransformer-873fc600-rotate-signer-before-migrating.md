---
id: leveragetransformer-873fc600-rotate-signer-before-migrating
format: 2
title: 'LeverageTransformer: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x873fc60033e2bcca1858f3551bcee7b8cf63036f'
  name: LeverageTransformer
  code: verified
  code_url: https://etherscan.io/address/0x873fc60033e2bcca1858f3551bcee7b8cf63036f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc5f5e4e6dbd759a9ac9890de04035b792af641c3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use setTrustedSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x873fc60033e2bcca1858f3551bcee7b8cf63036f'
  file: contracts/rb9.sol
  line: 502
  has: address signer = ecrecover(hash, v, r, s);
  says: _verifySignatureMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x873fc60033e2bcca1858f3551bcee7b8cf63036f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x873fc60033e2bcca1858f3551bcee7b8cf63036f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x873fc60033e2bcca1858f3551bcee7b8cf63036f'
  file: contracts/rb9.sol
  line: 503
  has: if (signer == address(0) || !isTrustedSigner[signer]) revert InvalidSignature();
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x873fc60033e2bcca1858f3551bcee7b8cf63036f'
  file: contracts/rb9.sol
  line: 300
  has: function setTrustedSigner
  says: setTrustedSigner changes who may sign
  for:
  - action
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifySignatureMint ecrecovers and checks isTrustedSigner (rb9.sol:502-503), has no 1271 selector; owner-only setTrustedSigner (line 300) rotates it, owner a live 7702 EOA"
  claims: "aee9454c611d58023767c0f8971fe911e95fb0c39ab71ff6de5486cc3869c326"
related: []
---

## What happens

LeverageTransformer checks an ECDSA signature in _verifySignatureMint and accepts only an address on the signer list it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setTrustedSigner changes who may sign.

## Evidence

- [_verifySignatureMint](https://etherscan.io/address/0x873fc60033e2bcca1858f3551bcee7b8cf63036f#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [setTrustedSigner](https://etherscan.io/address/0x873fc60033e2bcca1858f3551bcee7b8cf63036f#code) changes who may sign; only the owner can call it.

## Reviewer notes

### Mechanism

_verifySignatureMint (contracts/rb9.sol, line 453) recovers a signer on line 502 and tests it on line 503 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. setTrustedSigner (contracts/rb9.sol, line 300) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
