---
id: tokenswap-6806f081-rotate-signer-before-migrating
format: 2
title: 'TokenSwap: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6806f0817c31d17b123d3fae352b4657120d1e41'
  name: TokenSwap
  code: verified
  code_url: https://etherscan.io/address/0x6806f0817c31d17b123d3fae352b4657120d1e41#code
  copies: 1
  upgradeable: 'no'
  admin: '0x32574165fd0e9df101f727db1a112d65aab166e6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeMasterAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6806f0817c31d17b123d3fae352b4657120d1e41'
  file: src/TokenSwap.sol
  line: 79
  has: address signer = digest.recover(signature);
  says: swapTokens recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6806f0817c31d17b123d3fae352b4657120d1e41'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6806f0817c31d17b123d3fae352b4657120d1e41'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x6806f0817c31d17b123d3fae352b4657120d1e41'
  file: src/TokenSwap.sol
  line: 80
  has: require(signer == masterAddress, "Invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x6806f0817c31d17b123d3fae352b4657120d1e41'
  file: src/TokenSwap.sol
  line: 54
  has: function changeMasterAddress
  says: changeMasterAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x6806f0817c31d17b123d3fae352b4657120d1e41'
  fn: masterAddress()(address)
  is: '0x0f6f6f9ed81699e4b11de95c3c9fcbb87f1f14fe'
  says: The signer it keeps in storage is 0x0f6f6f9ed81699e4b11de95c3c9fcbb87f1f14fe at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x0f6f6f9ed81699e4b11de95c3c9fcbb87f1f14fe'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: swapTokens recovers with ECDSA (line 79) against stored masterAddress (line 80), no 1271 selector; owner-only changeMasterAddress rotates it; signer 0x0f6f\u202614fe has no code."
  claims: "28a78e1fe50cf465dc0512a0085dc2a1726becff6f6843be1c81ad8f3ec48143"
related: []
---

## What happens

TokenSwap accepts a call to swapTokens only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. changeMasterAddress changes the signer.

## Evidence

- [swapTokens](https://etherscan.io/address/0x6806f0817c31d17b123d3fae352b4657120d1e41#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeMasterAddress](https://etherscan.io/address/0x6806f0817c31d17b123d3fae352b4657120d1e41#code) changes the signer; only the owner can call it.
- The signer at the block is [0x0f6f…14fe](https://etherscan.io/address/0x0f6f6f9ed81699e4b11de95c3c9fcbb87f1f14fe), an account without code.

## Reviewer notes

### Mechanism

swapTokens (src/TokenSwap.sol, line 59) recovers a signer on line 79 and tests it on line 80 against the signer it keeps in storage (masterAddress() returns 0x0f6f6f9ed81699e4b11de95c3c9fcbb87f1f14fe). Neither isValidSignature selector is in the code, so that account is never asked. changeMasterAddress (src/TokenSwap.sol, line 54) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
