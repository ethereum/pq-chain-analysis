---
id: gamblerouter-00a7aa1a-rotate-signer-before-migrating
format: 2
title: 'GambleRouter: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00a7aa1a3cde1a1a04b75158934f9472c5c6a4d1'
  name: GambleRouter
  code: verified
  code_url: https://etherscan.io/address/0x00a7aa1a3cde1a1a04b75158934f9472c5c6a4d1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x231ca8ef19861e1067272918f40a4bc904e5ecb2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setQuoteSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x00a7aa1a3cde1a1a04b75158934f9472c5c6a4d1'
  file: contracts/GambleRouter.sol
  line: 529
  has: address recovered = ECDSA.recover(_hashQuotePermit(permit), signature);
  says: _validateQuotePermit recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x00a7aa1a3cde1a1a04b75158934f9472c5c6a4d1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x00a7aa1a3cde1a1a04b75158934f9472c5c6a4d1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x00a7aa1a3cde1a1a04b75158934f9472c5c6a4d1'
  file: contracts/GambleRouter.sol
  line: 530
  has: if (recovered != quoteSigner) revert InvalidQuotePermit();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x00a7aa1a3cde1a1a04b75158934f9472c5c6a4d1'
  file: contracts/GambleRouter.sol
  line: 376
  has: function setQuoteSigner
  says: setQuoteSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x00a7aa1a3cde1a1a04b75158934f9472c5c6a4d1'
  fn: quoteSigner()(address)
  is: '0x0d235f99f1c61a19843426e0c1420fdf97339796'
  says: The signer it keeps in storage is 0x0d235f99f1c61a19843426e0c1420fdf97339796 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x0d235f99f1c61a19843426e0c1420fdf97339796'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: GambleRouter.sol:529-530 checks ECDSA.recover against the stored quoteSigner, and no 1271 selector is in the code. Owner-only setQuoteSigner (line 376) replaces it, and the signer 0x0d23\u20269796 has no code."
  claims: "d43d84e6b723c8a8d49ff102ef53e799bafe5e11982c10df7a6df71a62126128"
related: []
---

## What happens

GambleRouter checks an ECDSA signature in _validateQuotePermit and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setQuoteSigner changes the signer.

## Evidence

- [_validateQuotePermit](https://etherscan.io/address/0x00a7aa1a3cde1a1a04b75158934f9472c5c6a4d1#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setQuoteSigner](https://etherscan.io/address/0x00a7aa1a3cde1a1a04b75158934f9472c5c6a4d1#code) changes the signer; only the owner can call it.
- The signer at the block is [0x0d23…9796](https://etherscan.io/address/0x0d235f99f1c61a19843426e0c1420fdf97339796), an account without code.

## Reviewer notes

### Mechanism

_validateQuotePermit (contracts/GambleRouter.sol, line 513) recovers a signer on line 529 and tests it on line 530 against the signer it keeps in storage (quoteSigner() returns 0x0d235f99f1c61a19843426e0c1420fdf97339796). Neither isValidSignature selector is in the code, so that account is never asked. setQuoteSigner (contracts/GambleRouter.sol, line 376) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
