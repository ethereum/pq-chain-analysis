---
id: goldenpoop-77b75d4d-rotate-signer-before-migrating
format: 2
title: 'GOLDENPOOP: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x77b75d4d4ed7c65e85c99b115c22548049d69ff9'
  name: GOLDENPOOP
  code: verified
  code_url: https://etherscan.io/address/0x77b75d4d4ed7c65e85c99b115c22548049d69ff9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0fee15ad477e4fad69eede88072640b7ea1d4e13'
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
  source: '0x77b75d4d4ed7c65e85c99b115c22548049d69ff9'
  file: GOLDENPOOP.sol
  line: 4326
  has: address recovered = ECDSA.recover(digest, v, r, s);
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x77b75d4d4ed7c65e85c99b115c22548049d69ff9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x77b75d4d4ed7c65e85c99b115c22548049d69ff9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x77b75d4d4ed7c65e85c99b115c22548049d69ff9'
  file: GOLDENPOOP.sol
  line: 4327
  has: require(recovered == signer, "invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x77b75d4d4ed7c65e85c99b115c22548049d69ff9'
  file: GOLDENPOOP.sol
  line: 4275
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x77b75d4d4ed7c65e85c99b115c22548049d69ff9'
  fn: signer()(address)
  is: '0xa7ae237d53c00d0e8abe1c52d89eb638067d0f57'
  says: The signer it keeps in storage is 0xa7ae237d53c00d0e8abe1c52d89eb638067d0f57 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa7ae237d53c00d0e8abe1c52d89eb638067d0f57'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claim (GOLDENPOOP.sol:4326-4327) recovers ECDSA and requires the stored signer (no code); the owner can replace it with setSigner (line 4275); no 1271 selector and no other mint path."
  claims: "7051a2ac5aeeb81ee8050953914ebdf9a5cc4ad472be6146936139ed8cb3ff04"
related: []
---

## What happens

GOLDENPOOP accepts a call to claim only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [claim](https://etherscan.io/address/0x77b75d4d4ed7c65e85c99b115c22548049d69ff9#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x77b75d4d4ed7c65e85c99b115c22548049d69ff9#code) changes the signer (through _setSigner); only the owner can call it.
- The signer at the block is [0xa7ae…0f57](https://etherscan.io/address/0xa7ae237d53c00d0e8abe1c52d89eb638067d0f57), an account without code.

## Reviewer notes

### Mechanism

claim (GOLDENPOOP.sol, line 4300) recovers a signer on line 4326 and tests it on line 4327 against the signer it keeps in storage (signer() returns 0xa7ae237d53c00d0e8abe1c52d89eb638067d0f57). Neither isValidSignature selector is in the code, so that account is never asked. _setSigner (GOLDENPOOP.sol, line 4287) writes it, called by setSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
