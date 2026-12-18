---
id: skeletonkingtoken-caee27b2-rotate-signer-before-migrating
format: 2
title: 'SkeletonKingToken: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcaee27b28ac22c164ffcf6a571aedcbe1bbfd856'
  name: SkeletonKingToken
  code: verified
  code_url: https://etherscan.io/address/0xcaee27b28ac22c164ffcf6a571aedcbe1bbfd856#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5df9eaf48d9ac8f603c9209af8cca08e2702b1be'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xcaee27b28ac22c164ffcf6a571aedcbe1bbfd856'
  file: contracts/SkeletonKing.sol
  line: 87
  has: require(message.toEthSignedMessageHash().recover(_signature) == verifier, "Invalid signature");
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcaee27b28ac22c164ffcf6a571aedcbe1bbfd856'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcaee27b28ac22c164ffcf6a571aedcbe1bbfd856'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xcaee27b28ac22c164ffcf6a571aedcbe1bbfd856'
  file: contracts/SkeletonKing.sol
  line: 165
  has: function setVerifier
  says: setVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xcaee27b28ac22c164ffcf6a571aedcbe1bbfd856'
  fn: verifier()(address)
  is: '0xe9a3f5261f3776b0b344916ad7fe19172c17e668'
  says: The signer it keeps in storage is 0xe9a3f5261f3776b0b344916ad7fe19172c17e668 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xe9a3f5261f3776b0b344916ad7fe19172c17e668'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claim (SkeletonKing.sol:87) recovers with ECDSA against stored verifier 0xe9a3\u2026e668 (no code); no 1271 selector; owner-only setVerifier (line 165) rotates it, owner live."
  claims: "2d0b5859e49105f6436aff2543fd4d0cf4bfc4a0b28cf7bf7d3924d5d70ae3d5"
related: []
---

## What happens

SkeletonKingToken accepts a call to claim only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setVerifier changes the signer.

## Evidence

- [claim](https://etherscan.io/address/0xcaee27b28ac22c164ffcf6a571aedcbe1bbfd856#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setVerifier](https://etherscan.io/address/0xcaee27b28ac22c164ffcf6a571aedcbe1bbfd856#code) changes the signer; only the owner can call it.
- The signer at the block is [0xe9a3…e668](https://etherscan.io/address/0xe9a3f5261f3776b0b344916ad7fe19172c17e668), an account without code.

## Reviewer notes

### Mechanism

claim (contracts/SkeletonKing.sol, line 79) recovers a signer on line 87 and tests it on line 87 against the signer it keeps in storage (verifier() returns 0xe9a3f5261f3776b0b344916ad7fe19172c17e668). Neither isValidSignature selector is in the code, so that account is never asked. setVerifier (contracts/SkeletonKing.sol, line 165) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
