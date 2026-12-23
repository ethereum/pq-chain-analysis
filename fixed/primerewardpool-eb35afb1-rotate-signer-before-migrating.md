---
id: primerewardpool-eb35afb1-rotate-signer-before-migrating
format: 2
title: 'PrimeRewardPool: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb35afb10881f10ba65dd601f18cd00076edbdb1'
  name: PrimeRewardPool
  code: verified
  code_url: https://etherscan.io/address/0xeb35afb10881f10ba65dd601f18cd00076edbdb1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x752dfb1c709eea4621c8e95f48f3d0b6dde5d126'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAdmin before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xeb35afb10881f10ba65dd601f18cd00076edbdb1'
  file: contracts/PrimeRewardPool.sol
  line: 46
  has: address signatory = ecrecover(digest, v, r, s);
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xeb35afb10881f10ba65dd601f18cd00076edbdb1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xeb35afb10881f10ba65dd601f18cd00076edbdb1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xeb35afb10881f10ba65dd601f18cd00076edbdb1'
  file: contracts/PrimeRewardPool.sol
  line: 47
  has: require(signatory == admin, "Invalid signatory");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xeb35afb10881f10ba65dd601f18cd00076edbdb1'
  file: contracts/PrimeRewardPool.sol
  line: 29
  has: function setAdmin
  says: setAdmin changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xeb35afb10881f10ba65dd601f18cd00076edbdb1'
  fn: admin()(address)
  is: '0x89b24455ca6c903dd80c54d417fed91b8380c723'
  says: The signer it keeps in storage is 0x89b24455ca6c903dd80c54d417fed91b8380c723 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x89b24455ca6c903dd80c54d417fed91b8380c723'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claim recovers with ecrecover and requires signatory == admin (lines 46-47) with no ERC-1271 path; setAdmin is onlyOwner; admin 0x89b2\u2026c723 has no code; the owner is a live EOA."
  claims: "02a2ebdf01d3aee67d594155c283bb734012051ba5e8fa55386b36b7d99e4d27"
related: []
---

## What happens

PrimeRewardPool accepts a call to claim only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAdmin changes the signer.

## Evidence

- [claim](https://etherscan.io/address/0xeb35afb10881f10ba65dd601f18cd00076edbdb1#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAdmin](https://etherscan.io/address/0xeb35afb10881f10ba65dd601f18cd00076edbdb1#code) changes the signer; only the owner can call it.
- The signer at the block is [0x89b2…c723](https://etherscan.io/address/0x89b24455ca6c903dd80c54d417fed91b8380c723), an account without code.

## Reviewer notes

### Mechanism

claim (contracts/PrimeRewardPool.sol, line 42) recovers a signer on line 46 and tests it on line 47 against the signer it keeps in storage (admin() returns 0x89b24455ca6c903dd80c54d417fed91b8380c723). Neither isValidSignature selector is in the code, so that account is never asked. setAdmin (contracts/PrimeRewardPool.sol, line 29) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
