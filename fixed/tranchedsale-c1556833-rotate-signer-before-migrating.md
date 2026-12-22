---
id: tranchedsale-c1556833-rotate-signer-before-migrating
format: 2
title: 'TranchedSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc15568330926e2a6f1519992b0364ca00faf6a7a'
  name: TranchedSale
  code: verified
  code_url: https://etherscan.io/address/0xc15568330926e2a6f1519992b0364ca00faf6a7a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAllocator before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc15568330926e2a6f1519992b0364ca00faf6a7a'
  file: contracts/src/nfts/tranched/TranchedSale.sol
  line: 152
  has: address signer = ECDSA.recover(
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc15568330926e2a6f1519992b0364ca00faf6a7a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc15568330926e2a6f1519992b0364ca00faf6a7a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xc15568330926e2a6f1519992b0364ca00faf6a7a'
  file: contracts/src/nfts/tranched/TranchedSale.sol
  line: 156
  has: if (signer != allocator) revert ForgedSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc15568330926e2a6f1519992b0364ca00faf6a7a'
  file: contracts/src/nfts/tranched/TranchedSale.sol
  line: 109
  has: function setAllocator
  says: setAllocator changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc15568330926e2a6f1519992b0364ca00faf6a7a'
  fn: allocator()(address)
  is: '0x4e412d4ec5ab5d0140b526bfd9e1b0e0738cd189'
  says: The signer it keeps in storage is 0x4e412d4ec5ab5d0140b526bfd9e1b0e0738cd189 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x4e412d4ec5ab5d0140b526bfd9e1b0e0738cd189'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint checks ECDSA.recover against stored allocator (lines 152/156), no 1271 selector, setAllocator (line 109) rotates it, allocator 0x4e41\u2026d189 has no code"
  claims: "069cc6befbda58cb06b7116934a6d5089dff675f7942ef4ce2e2497648dcd721"
related: []
---

## What happens

TranchedSale accepts a call to mint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAllocator changes the signer.

## Evidence

- [mint](https://etherscan.io/address/0xc15568330926e2a6f1519992b0364ca00faf6a7a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAllocator](https://etherscan.io/address/0xc15568330926e2a6f1519992b0364ca00faf6a7a#code) changes the signer; only a role holder can call it.
- The signer at the block is [0x4e41…d189](https://etherscan.io/address/0x4e412d4ec5ab5d0140b526bfd9e1b0e0738cd189), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/src/nfts/tranched/TranchedSale.sol, line 130) recovers a signer on line 152 and tests it on line 156 against the signer it keeps in storage (allocator() returns 0x4e412d4ec5ab5d0140b526bfd9e1b0e0738cd189). Neither isValidSignature selector is in the code, so that account is never asked. setAllocator (contracts/src/nfts/tranched/TranchedSale.sol, line 109) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
