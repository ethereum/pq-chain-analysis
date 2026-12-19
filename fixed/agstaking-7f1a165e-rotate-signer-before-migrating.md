---
id: agstaking-7f1a165e-rotate-signer-before-migrating
format: 2
title: 'AGStaking: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f1a165eaccfe640e942ac64f62f29df1e4c4c3c'
  name: AGStaking
  code: verified
  code_url: https://etherscan.io/address/0x7f1a165eaccfe640e942ac64f62f29df1e4c4c3c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7e4a29b712a13b36209a01512bae6bb8d8db88cd'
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
  source: '0x7f1a165eaccfe640e942ac64f62f29df1e4c4c3c'
  file: AGStaking.sol
  line: 1628
  has: address receivedAddress = ECDSA.recover(message, _signature);
  says: validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7f1a165eaccfe640e942ac64f62f29df1e4c4c3c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7f1a165eaccfe640e942ac64f62f29df1e4c4c3c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x7f1a165eaccfe640e942ac64f62f29df1e4c4c3c'
  file: AGStaking.sol
  line: 1629
  has: return receivedAddress == signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x7f1a165eaccfe640e942ac64f62f29df1e4c4c3c'
  file: AGStaking.sol
  line: 1596
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x7f1a165eaccfe640e942ac64f62f29df1e4c4c3c'
  fn: signer()(address)
  is: '0x23183e346f7e6dfcfbd1f410a5c7e85a3ca732de'
  says: The signer it keeps in storage is 0x23183e346f7e6dfcfbd1f410a5c7e85a3ca732de at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x23183e346f7e6dfcfbd1f410a5c7e85a3ca732de'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: validateSignature (AGStaking.sol:1628-1629) compares ECDSA.recover with stored signer, no 1271 path; owner-only setSigner (1596) rotates; signer 0x2318\u202632de has no code, owner is live"
  claims: "37707eaa06b8f8b74a600c499b79c5ed6ee84551e439aecd1b18ac0763d9e873"
related: []
---

## What happens

AGStaking checks an ECDSA signature in validateSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [validateSignature](https://etherscan.io/address/0x7f1a165eaccfe640e942ac64f62f29df1e4c4c3c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x7f1a165eaccfe640e942ac64f62f29df1e4c4c3c#code) changes the signer; only the owner can call it.
- The signer at the block is [0x2318…32de](https://etherscan.io/address/0x23183e346f7e6dfcfbd1f410a5c7e85a3ca732de), an account without code.

## Reviewer notes

### Mechanism

validateSignature (AGStaking.sol, line 1618) recovers a signer on line 1628 and tests it on line 1629 against the signer it keeps in storage (signer() returns 0x23183e346f7e6dfcfbd1f410a5c7e85a3ca732de). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (AGStaking.sol, line 1596) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
