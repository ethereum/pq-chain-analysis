---
id: tearbridge-e01bcf35-rotate-signer-before-migrating
format: 2
title: 'TEARBridge: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe01bcf35f80b626a4346b5ce6e1df4f58197b759'
  name: TEARBridge
  code: verified
  code_url: https://etherscan.io/address/0xe01bcf35f80b626a4346b5ce6e1df4f58197b759#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbaa3c19ab7b72db4179cff3a2c9ab943c1583b8b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setOracleAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe01bcf35f80b626a4346b5ce6e1df4f58197b759'
  file: src/TEARBridge.sol
  line: 81
  has: if (ECDSA.recover(message, signature) != oracleAddress) {
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe01bcf35f80b626a4346b5ce6e1df4f58197b759'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe01bcf35f80b626a4346b5ce6e1df4f58197b759'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe01bcf35f80b626a4346b5ce6e1df4f58197b759'
  file: src/TEARBridge.sol
  line: 127
  has: function setOracleAddress
  says: setOracleAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xe01bcf35f80b626a4346b5ce6e1df4f58197b759'
  fn: oracleAddress()(address)
  is: '0xcdf528d22c3b120f9df38b42ebddb89b4f31fe00'
  says: The signer it keeps in storage is 0xcdf528d22c3b120f9df38b42ebddb89b4f31fe00 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xcdf528d22c3b120f9df38b42ebddb89b4f31fe00'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claim checks ECDSA.recover against stored oracleAddress (TEARBridge.sol:81) with no 1271 path; setOracleAddress (line 127) lets the live EOA owner replace the code-less signer 0xcdf5\u2026fe00."
  claims: "b5352ade28f0a03629b24831a5f6d25245a0c967465ddcb14a81f19bd4e3c7f7"
related: []
---

## What happens

TEARBridge accepts a call to claim only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setOracleAddress changes the signer.

## Evidence

- [claim](https://etherscan.io/address/0xe01bcf35f80b626a4346b5ce6e1df4f58197b759#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setOracleAddress](https://etherscan.io/address/0xe01bcf35f80b626a4346b5ce6e1df4f58197b759#code) changes the signer; only the owner can call it.
- The signer at the block is [0xcdf5…fe00](https://etherscan.io/address/0xcdf528d22c3b120f9df38b42ebddb89b4f31fe00), an account without code.

## Reviewer notes

### Mechanism

claim (src/TEARBridge.sol, line 70) recovers a signer on line 81 and tests it on line 81 against the signer it keeps in storage (oracleAddress() returns 0xcdf528d22c3b120f9df38b42ebddb89b4f31fe00). Neither isValidSignature selector is in the code, so that account is never asked. setOracleAddress (src/TEARBridge.sol, line 127) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
