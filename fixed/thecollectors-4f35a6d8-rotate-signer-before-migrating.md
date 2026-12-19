---
id: thecollectors-4f35a6d8-rotate-signer-before-migrating
format: 2
title: 'TheCollectors: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f35a6d8423fadd1bfb30aae589af136ecf91e77'
  name: TheCollectors
  code: verified
  code_url: https://etherscan.io/address/0x4f35a6d8423fadd1bfb30aae589af136ecf91e77#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8c47db74f053e81d2d8a00079c4430588605005d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerPublicAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4f35a6d8423fadd1bfb30aae589af136ecf91e77'
  file: contracts/TheCollectors.sol
  line: 275
  has: return ecrecover(hashOfSignature, v, r, s) == signerPublicAddress;
  says: _validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4f35a6d8423fadd1bfb30aae589af136ecf91e77'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4f35a6d8423fadd1bfb30aae589af136ecf91e77'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4f35a6d8423fadd1bfb30aae589af136ecf91e77'
  file: contracts/TheCollectors.sol
  line: 129
  has: function setSignerPublicAddress
  says: setSignerPublicAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4f35a6d8423fadd1bfb30aae589af136ecf91e77'
  fn: signerPublicAddress()(address)
  is: '0x6f5cf0fd35bcad84824bf9c26133118e106c17bd'
  says: The signer it keeps in storage is 0x6f5cf0fd35bcad84824bf9c26133118e106c17bd at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x6f5cf0fd35bcad84824bf9c26133118e106c17bd'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: At line 275, _validateSignature compares the ecrecover result with the stored signer 0x6f5c\u202617bd, which has no code. The owner, a live account, can replace it with setSignerPublicAddress (line 129)."
  claims: "ac7cf56ad635d2086ea4760a7c7c2b1a6221a83f7dd0430a167510833a8352be"
related: []
---

## What happens

TheCollectors checks an ECDSA signature in _validateSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerPublicAddress changes the signer.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x4f35a6d8423fadd1bfb30aae589af136ecf91e77#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerPublicAddress](https://etherscan.io/address/0x4f35a6d8423fadd1bfb30aae589af136ecf91e77#code) changes the signer; only the owner can call it.
- The signer at the block is [0x6f5c…17bd](https://etherscan.io/address/0x6f5cf0fd35bcad84824bf9c26133118e106c17bd), an account without code.

## Reviewer notes

### Mechanism

_validateSignature (contracts/TheCollectors.sol, line 272) recovers a signer on line 275 and tests it on line 275 against the signer it keeps in storage (signerPublicAddress() returns 0x6f5cf0fd35bcad84824bf9c26133118e106c17bd). Neither isValidSignature selector is in the code, so that account is never asked. setSignerPublicAddress (contracts/TheCollectors.sol, line 129) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
