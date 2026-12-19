---
id: frqtalbatchtransfer-ead72161-rotate-signer-before-migrating
format: 2
title: 'FrqtalBatchTransfer: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xead72161839d2ea6610f75a4d804c9f3c2379007'
  name: FrqtalBatchTransfer
  code: verified
  code_url: https://etherscan.io/address/0xead72161839d2ea6610f75a4d804c9f3c2379007#code
  copies: 1
  upgradeable: 'no'
  admin: '0x01699be3195398ebfc1a81f0a84825352a3c72af'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSystemSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xead72161839d2ea6610f75a4d804c9f3c2379007'
  file: FrqtalBatchTransfer.sol
  line: 215
  has: if (ethSignedMessageHash.recover(signature) != systemSigner) revert InvalidSignature();
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xead72161839d2ea6610f75a4d804c9f3c2379007'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xead72161839d2ea6610f75a4d804c9f3c2379007'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xead72161839d2ea6610f75a4d804c9f3c2379007'
  file: FrqtalBatchTransfer.sol
  line: 40
  has: function setSystemSigner
  says: setSystemSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xead72161839d2ea6610f75a4d804c9f3c2379007'
  fn: systemSigner()(address)
  is: '0xc0fe23de3b69dbf09b7c5d98a4f550018bd214cf'
  says: The signer it keeps in storage is 0xc0fe23de3b69dbf09b7c5d98a4f550018bd214cf at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xc0fe23de3b69dbf09b7c5d98a4f550018bd214cf'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 215 checks the ECDSA recovery against the stored systemSigner, and setSystemSigner (line 40, onlyOwner) replaces it; the signer 0xc0fe\u202614cf has no code, and neither 1271 selector is in the bytecode."
  claims: "4a43ba85d3d92b8ef37ff0b1acee4fdcd8e48b4ea250bde497541596799dc92d"
related: []
---

## What happens

FrqtalBatchTransfer checks an ECDSA signature in _verifySignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSystemSigner changes the signer.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xead72161839d2ea6610f75a4d804c9f3c2379007#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSystemSigner](https://etherscan.io/address/0xead72161839d2ea6610f75a4d804c9f3c2379007#code) changes the signer; only the owner can call it.
- The signer at the block is [0xc0fe…14cf](https://etherscan.io/address/0xc0fe23de3b69dbf09b7c5d98a4f550018bd214cf), an account without code.

## Reviewer notes

### Mechanism

_verifySignature (FrqtalBatchTransfer.sol, line 195) recovers a signer on line 215 and tests it on line 215 against the signer it keeps in storage (systemSigner() returns 0xc0fe23de3b69dbf09b7c5d98a4f550018bd214cf). Neither isValidSignature selector is in the code, so that account is never asked. setSystemSigner (FrqtalBatchTransfer.sol, line 40) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
