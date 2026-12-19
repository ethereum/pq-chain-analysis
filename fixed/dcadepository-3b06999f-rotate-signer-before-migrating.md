---
id: dcadepository-3b06999f-rotate-signer-before-migrating
format: 2
title: 'DCADepository: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b06999f37cc5f39314c56215147934f152e1b51'
  name: DCADepository
  code: verified
  code_url: https://etherscan.io/address/0x3b06999f37cc5f39314c56215147934f152e1b51#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3b06999f37cc5f39314c56215147934f152e1b51'
  file: contracts/DCADepository.sol
  line: 155
  has: address recoveredSigner = ECDSA.recover(ethSignedMessageHash, signature);
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3b06999f37cc5f39314c56215147934f152e1b51'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3b06999f37cc5f39314c56215147934f152e1b51'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x3b06999f37cc5f39314c56215147934f152e1b51'
  file: contracts/DCADepository.sol
  line: 156
  has: if (recoveredSigner != signer) return false;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x3b06999f37cc5f39314c56215147934f152e1b51'
  file: contracts/DCADepository.sol
  line: 243
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3b06999f37cc5f39314c56215147934f152e1b51'
  fn: signer()(address)
  is: '0x57b124721fcd52cf19557edacf0ac056aa772948'
  says: The signer it keeps in storage is 0x57b124721fcd52cf19557edacf0ac056aa772948 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x57b124721fcd52cf19557edacf0ac056aa772948'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySignature (DCADepository.sol:155-156) accepts only the stored signer (0x57b1\u20262948, no code); no 1271 selector is in the code; updateSigner (line 243) replaces the signer."
  claims: "3e5b74216823c1ba4607820328a4ba92dea25835f3448bb1612086ab6c7b91ec"
related: []
---

## What happens

DCADepository checks an ECDSA signature in verifySignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateSigner changes the signer.

## Evidence

- [verifySignature](https://etherscan.io/address/0x3b06999f37cc5f39314c56215147934f152e1b51#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSigner](https://etherscan.io/address/0x3b06999f37cc5f39314c56215147934f152e1b51#code) changes the signer; only a role holder can call it.
- The signer at the block is [0x57b1…2948](https://etherscan.io/address/0x57b124721fcd52cf19557edacf0ac056aa772948), an account without code.

## Reviewer notes

### Mechanism

verifySignature (contracts/DCADepository.sol, line 151) recovers a signer on line 155 and tests it on line 156 against the signer it keeps in storage (signer() returns 0x57b124721fcd52cf19557edacf0ac056aa772948). Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (contracts/DCADepository.sol, line 243) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
