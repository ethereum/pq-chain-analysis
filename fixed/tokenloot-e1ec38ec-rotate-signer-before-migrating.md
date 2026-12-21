---
id: tokenloot-e1ec38ec-rotate-signer-before-migrating
format: 2
title: 'TokenLoot: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe1ec38ec1575ccaa3281f0b26cc7a18b8366674a'
  name: TokenLoot
  code: verified
  code_url: https://etherscan.io/address/0xe1ec38ec1575ccaa3281f0b26cc7a18b8366674a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xabdfc957830135599a43bf6ee7c7587dd073f554'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setNeverdieSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe1ec38ec1575ccaa3281f0b26cc7a18b8366674a'
  file: TokenLoot.sol
  line: 132
  has: address signer = ecrecover(keccak256(msg.sender,
  says: receiveTokenLoot recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe1ec38ec1575ccaa3281f0b26cc7a18b8366674a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe1ec38ec1575ccaa3281f0b26cc7a18b8366674a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xe1ec38ec1575ccaa3281f0b26cc7a18b8366674a'
  file: TokenLoot.sol
  line: 135
  has: require(signer == neverdieSigner,
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xe1ec38ec1575ccaa3281f0b26cc7a18b8366674a'
  file: TokenLoot.sol
  line: 98
  has: function setNeverdieSignerAddress
  says: setNeverdieSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xe1ec38ec1575ccaa3281f0b26cc7a18b8366674a'
  fn: neverdieSigner()(address)
  is: '0xec7d692198556d4f6b8bd611ad28ef0ec3c28b5f'
  says: The signer it keeps in storage is 0xec7d692198556d4f6b8bd611ad28ef0ec3c28b5f at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xec7d692198556d4f6b8bd611ad28ef0ec3c28b5f'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: receiveTokenLoot ecrecovers (line 132) and requires neverdieSigner (line 135), there is no 1271 path, the owner-only setter is at line 98, and the signer 0xec7d\u20268b5f has no code."
  claims: "9fa4e5c5e8ae264169debbaa559f94518de45f654129ddf7ca84a457f1eec0fd"
related: []
---

## What happens

TokenLoot accepts a call to receiveTokenLoot only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setNeverdieSignerAddress changes the signer.

## Evidence

- [receiveTokenLoot](https://etherscan.io/address/0xe1ec38ec1575ccaa3281f0b26cc7a18b8366674a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setNeverdieSignerAddress](https://etherscan.io/address/0xe1ec38ec1575ccaa3281f0b26cc7a18b8366674a#code) changes the signer; only the owner can call it.
- The signer at the block is [0xec7d…8b5f](https://etherscan.io/address/0xec7d692198556d4f6b8bd611ad28ef0ec3c28b5f), an account without code.

## Reviewer notes

### Mechanism

receiveTokenLoot (TokenLoot.sol, line 120) recovers a signer on line 132 and tests it on line 135 against the signer it keeps in storage (neverdieSigner() returns 0xec7d692198556d4f6b8bd611ad28ef0ec3c28b5f). Neither isValidSignature selector is in the code, so that account is never asked. setNeverdieSignerAddress (TokenLoot.sol, line 98) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
