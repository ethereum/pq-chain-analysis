---
id: utbfeemanager-5cb6ae65-rotate-signer-before-migrating
format: 2
title: 'UTBFeeManager: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5cb6ae65d21a51da4ce1285d914c4e7775229e74'
  name: UTBFeeManager
  code: verified
  code_url: https://etherscan.io/address/0x5cb6ae65d21a51da4ce1285d914c4e7775229e74#code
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
  source: '0x5cb6ae65d21a51da4ce1285d914c4e7775229e74'
  file: src/UTBFeeManager.sol
  line: 30
  has: address recovered = ecrecover(constructedHash, v, r, s);
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5cb6ae65d21a51da4ce1285d914c4e7775229e74'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5cb6ae65d21a51da4ce1285d914c4e7775229e74'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x5cb6ae65d21a51da4ce1285d914c4e7775229e74'
  file: src/UTBFeeManager.sol
  line: 31
  has: if (recovered == address(0)) revert ZeroSig();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5cb6ae65d21a51da4ce1285d914c4e7775229e74'
  file: src/UTBFeeManager.sol
  line: 16
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5cb6ae65d21a51da4ce1285d914c4e7775229e74'
  fn: signer()(address)
  is: '0xf5a5e415061470a8b9137959180901aea72450a4'
  says: The signer it keeps in storage is 0xf5a5e415061470a8b9137959180901aea72450a4 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf5a5e415061470a8b9137959180901aea72450a4'
  is: delegation
  target: '0x8a67b5020ee254ef48e3b6a04927f39baf7e408a'
  says: 'the signer''s account holds an EIP-7702 delegation: an ECDSA key still controls it'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySignature (src/UTBFeeManager.sol:30-32) accepts only the stored signer, no 1271 selector; onlyAdmin setSigner (line 16) rotates it; signer 0xf5a5\u202650a4 has a 7702 delegation"
  claims: "d00e7666f449c12a20ce4e4da48d022c9223506b6db4d2b901adf0933b9442f9"
related: []
---

## What happens

UTBFeeManager checks an ECDSA signature in verifySignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [verifySignature](https://etherscan.io/address/0x5cb6ae65d21a51da4ce1285d914c4e7775229e74#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x5cb6ae65d21a51da4ce1285d914c4e7775229e74#code) changes the signer; only a role holder can call it.
- The signer at the block is [0xf5a5…50a4](https://etherscan.io/address/0xf5a5e415061470a8b9137959180901aea72450a4), an account with an EIP-7702 delegation, which keeps working.

## Reviewer notes

### Mechanism

verifySignature (src/UTBFeeManager.sol, line 22) recovers a signer on line 30 and tests it on line 31 against the signer it keeps in storage (signer() returns 0xf5a5e415061470a8b9137959180901aea72450a4). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/UTBFeeManager.sol, line 16) writes it. The signer's account holds an EIP-7702 delegation to 0x8a67b5020ee254ef48e3b6a04927f39baf7e408a. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
