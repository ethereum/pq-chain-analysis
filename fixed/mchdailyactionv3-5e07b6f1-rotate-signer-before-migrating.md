---
id: mchdailyactionv3-5e07b6f1-rotate-signer-before-migrating
format: 2
title: 'MCHDailyActionV3: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5e07b6f1b98a11f7e04e7ffa8707b63f1c177753'
  name: MCHDailyActionV3
  code: verified
  code_url: https://etherscan.io/address/0x5e07b6f1b98a11f7e04e7ffa8707b63f1c177753#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe7af11370c3bab51230d8307454350bdf6d68f4a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setValidater before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5e07b6f1b98a11f7e04e7ffa8707b63f1c177753'
  file: MCHDailyActionV3.sol
  line: 280
  has: address signer = recover(ethSignedMessageHash(encodeData(_from, _time)), _signature);
  says: validateSig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5e07b6f1b98a11f7e04e7ffa8707b63f1c177753'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5e07b6f1b98a11f7e04e7ffa8707b63f1c177753'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x5e07b6f1b98a11f7e04e7ffa8707b63f1c177753'
  file: MCHDailyActionV3.sol
  line: 281
  has: return (signer == validator);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5e07b6f1b98a11f7e04e7ffa8707b63f1c177753'
  file: MCHDailyActionV3.sol
  line: 263
  has: function setValidater
  says: setValidater changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5e07b6f1b98a11f7e04e7ffa8707b63f1c177753'
  fn: validator()(address)
  is: '0x984e7b0f2cb06b847dd465eec65a3a41c1e27c06'
  says: The signer it keeps in storage is 0x984e7b0f2cb06b847dd465eec65a3a41c1e27c06 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x984e7b0f2cb06b847dd465eec65a3a41c1e27c06'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: validateSig (line 280-281) compares the ecrecover result with the stored validator. The owner-only setValidater (line 263) replaces it. The signer 0x984e\u20267c06 has no code, and no 1271 path exists."
  claims: "ddcb859f5a926a589e6f0b29bb62052c2b9ff69ef72e20b3e6ac918871ec9655"
related: []
---

## What happens

MCHDailyActionV3 checks an ECDSA signature in validateSig and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setValidater changes the signer.

## Evidence

- [validateSig](https://etherscan.io/address/0x5e07b6f1b98a11f7e04e7ffa8707b63f1c177753#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setValidater](https://etherscan.io/address/0x5e07b6f1b98a11f7e04e7ffa8707b63f1c177753#code) changes the signer; only the owner can call it.
- The signer at the block is [0x984e…7c06](https://etherscan.io/address/0x984e7b0f2cb06b847dd465eec65a3a41c1e27c06), an account without code.

## Reviewer notes

### Mechanism

validateSig (MCHDailyActionV3.sol, line 278) recovers a signer on line 280 and tests it on line 281 against the signer it keeps in storage (validator() returns 0x984e7b0f2cb06b847dd465eec65a3a41c1e27c06). Neither isValidSignature selector is in the code, so that account is never asked. setValidater (MCHDailyActionV3.sol, line 263) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
