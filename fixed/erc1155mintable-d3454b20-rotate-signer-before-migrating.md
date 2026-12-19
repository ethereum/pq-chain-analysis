---
id: erc1155mintable-d3454b20-rotate-signer-before-migrating
format: 2
title: 'ERC1155Mintable: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd3454b2071e85abbd62d0ba81a3b35a67036dfa0'
  name: ERC1155Mintable
  code: verified
  code_url: https://etherscan.io/address/0xd3454b2071e85abbd62d0ba81a3b35a67036dfa0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x94ffd2331aabaa65863ea47246fa1772c58f4264'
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
  source: '0xd3454b2071e85abbd62d0ba81a3b35a67036dfa0'
  file: ERC1155Mintable.sol
  line: 1471
  has: require(ECDSA.recover(hash, signature) == signer, "sign error");
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd3454b2071e85abbd62d0ba81a3b35a67036dfa0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd3454b2071e85abbd62d0ba81a3b35a67036dfa0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xd3454b2071e85abbd62d0ba81a3b35a67036dfa0'
  file: ERC1155Mintable.sol
  line: 1460
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd3454b2071e85abbd62d0ba81a3b35a67036dfa0'
  fn: signer()(address)
  is: '0x049dbb9928d5ba9271225bf9af1b20c8a31dfa0b'
  says: The signer it keeps in storage is 0x049dbb9928d5ba9271225bf9af1b20c8a31dfa0b at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x049dbb9928d5ba9271225bf9af1b20c8a31dfa0b'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint checks ECDSA.recover against stored signer (ERC1155Mintable.sol:1471), no 1271 selector; setSigner (1460) is onlyOwner and owner is a live EOA; signer has no code."
  claims: "7ce49d26c14b793a4a449ce421dcf67bf3f2f2c69ef6c391035b32ad8038d9ef"
related: []
---

## What happens

ERC1155Mintable accepts a call to mint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [mint](https://etherscan.io/address/0xd3454b2071e85abbd62d0ba81a3b35a67036dfa0#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xd3454b2071e85abbd62d0ba81a3b35a67036dfa0#code) changes the signer; only the owner can call it.
- The signer at the block is [0x049d…fa0b](https://etherscan.io/address/0x049dbb9928d5ba9271225bf9af1b20c8a31dfa0b), an account without code.

## Reviewer notes

### Mechanism

mint (ERC1155Mintable.sol, line 1468) recovers a signer on line 1471 and tests it on line 1471 against the signer it keeps in storage (signer() returns 0x049dbb9928d5ba9271225bf9af1b20c8a31dfa0b). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (ERC1155Mintable.sol, line 1460) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
