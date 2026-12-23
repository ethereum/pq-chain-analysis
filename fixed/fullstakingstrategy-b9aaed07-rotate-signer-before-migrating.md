---
id: fullstakingstrategy-b9aaed07-rotate-signer-before-migrating
format: 2
title: 'FullStakingStrategy: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb9aaed070b9f79a2558f0471e2388318805b75b0'
  name: FullStakingStrategy
  code: verified
  code_url: https://etherscan.io/address/0xb9aaed070b9f79a2558f0471e2388318805b75b0#code
  copies: 1
  upgradeable: 'no'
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
  source: '0xb9aaed070b9f79a2558f0471e2388318805b75b0'
  file: src/lib/Cryptography.sol
  line: 22
  has: address signer_ = extractSigner(data, signature);
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb9aaed070b9f79a2558f0471e2388318805b75b0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb9aaed070b9f79a2558f0471e2388318805b75b0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xb9aaed070b9f79a2558f0471e2388318805b75b0'
  file: src/lib/Cryptography.sol
  line: 23
  has: return signer == signer_;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xb9aaed070b9f79a2558f0471e2388318805b75b0'
  file: src/reward-system/strategies/FullStakingStrategy.sol
  line: 48
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb9aaed070b9f79a2558f0471e2388318805b75b0'
  fn: signer()(address)
  is: '0xf764be65754002b350129b88fee5468d391e93eb'
  says: The signer it keeps in storage is 0xf764be65754002b350129b88fee5468d391e93eb at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf764be65754002b350129b88fee5468d391e93eb'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: calculateReward (FullStakingStrategy.sol:110) checks an ECDSA recovery only against stored signer 0xf764\u202693eb (no code); admin-only setSigner (line 48) can replace it; no 1271 selector."
  claims: "2b5fee4fa3c571c91bedefc4bc20225b0df3537a4dd1ff7541b8891dcb3a3122"
related: []
---

## What happens

FullStakingStrategy checks an ECDSA signature in verifySignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [verifySignature](https://etherscan.io/address/0xb9aaed070b9f79a2558f0471e2388318805b75b0#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xb9aaed070b9f79a2558f0471e2388318805b75b0#code) changes the signer; only a role holder can call it.
- The signer at the block is [0xf764…93eb](https://etherscan.io/address/0xf764be65754002b350129b88fee5468d391e93eb), an account without code.

## Reviewer notes

### Mechanism

verifySignature (src/lib/Cryptography.sol, line 17) recovers a signer on line 22 and tests it on line 23 against the signer it keeps in storage (signer() returns 0xf764be65754002b350129b88fee5468d391e93eb). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/reward-system/strategies/FullStakingStrategy.sol, line 48) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
