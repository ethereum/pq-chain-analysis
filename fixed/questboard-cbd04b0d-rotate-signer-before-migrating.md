---
id: questboard-cbd04b0d-rotate-signer-before-migrating
format: 2
title: 'QuestBoard: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcbd04b0d0d1d4bffe29520e7cd7a296e16d74a58'
  name: QuestBoard
  code: verified
  code_url: https://etherscan.io/address/0xcbd04b0d0d1d4bffe29520e7cd7a296e16d74a58#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with rotateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xcbd04b0d0d1d4bffe29520e7cd7a296e16d74a58'
  file: mossbound/src/QuestBoard.sol
  line: 121
  has: if (_recover(digest, signature) != signer) revert BadSignature();
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcbd04b0d0d1d4bffe29520e7cd7a296e16d74a58'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcbd04b0d0d1d4bffe29520e7cd7a296e16d74a58'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xcbd04b0d0d1d4bffe29520e7cd7a296e16d74a58'
  file: mossbound/src/QuestBoard.sol
  line: 164
  has: function rotateSigner
  says: rotateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xcbd04b0d0d1d4bffe29520e7cd7a296e16d74a58'
  fn: signer()(address)
  is: '0xa6dd2f2b98dff62d3d659f67b5e921a6754cb46f'
  says: The signer it keeps in storage is 0xa6dd2f2b98dff62d3d659f67b5e921a6754cb46f at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa6dd2f2b98dff62d3d659f67b5e921a6754cb46f'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claim checks _recover against the stored signer (QuestBoard.sol:121) with no 1271 path; rotateSigner (164) lets the steward replace it; signer() 0xa6dd\u2026b46f is a 7702 delegation."
  claims: "4a8467517fb062b5e086218a10f7855efbebf36ff8757d706e7ee118420fcf7b"
related: []
---

## What happens

QuestBoard accepts a call to claim only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. rotateSigner changes the signer.

## Evidence

- [claim](https://etherscan.io/address/0xcbd04b0d0d1d4bffe29520e7cd7a296e16d74a58#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [rotateSigner](https://etherscan.io/address/0xcbd04b0d0d1d4bffe29520e7cd7a296e16d74a58#code) changes the signer.
- The signer at the block is [0xa6dd…b46f](https://etherscan.io/address/0xa6dd2f2b98dff62d3d659f67b5e921a6754cb46f), an account with an EIP-7702 delegation, which keeps working.

## Reviewer notes

### Mechanism

claim (mossbound/src/QuestBoard.sol, line 110) recovers a signer on line 121 and tests it on line 121 against the signer it keeps in storage (signer() returns 0xa6dd2f2b98dff62d3d659f67b5e921a6754cb46f). Neither isValidSignature selector is in the code, so that account is never asked. rotateSigner (mossbound/src/QuestBoard.sol, line 164) writes it. The signer's account holds an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
