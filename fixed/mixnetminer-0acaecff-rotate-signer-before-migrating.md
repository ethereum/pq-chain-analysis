---
id: mixnetminer-0acaecff-rotate-signer-before-migrating
format: 2
title: 'MixnetMiner: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The contract is paused. If the guardian unpauses it, a signer with real code breaks batch settlements.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0acaecff55d4f5e40551e51c6c6e7c475b9db935'
  name: MixnetMiner
  code: verified
  code_url: https://etherscan.io/address/0x0acaecff55d4f5e40551e51c6c6e7c475b9db935#code
  copies: 2
  family: 5123d1605307f9843a722015a7ecac11
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setOracle before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0acaecff55d4f5e40551e51c6c6e7c475b9db935'
  file: src/MixnetMiner.sol
  line: 129
  has: address signer = ECDSA.recover(batchDigest(prev, rounds), signature);
  says: settle recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0acaecff55d4f5e40551e51c6c6e7c475b9db935'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0acaecff55d4f5e40551e51c6c6e7c475b9db935'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x0acaecff55d4f5e40551e51c6c6e7c475b9db935'
  file: src/MixnetMiner.sol
  line: 130
  has: if (signer != oracle) revert BadSignature(signer);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0acaecff55d4f5e40551e51c6c6e7c475b9db935'
  file: src/MixnetMiner.sol
  line: 160
  has: function setOracle
  says: setOracle changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0acaecff55d4f5e40551e51c6c6e7c475b9db935'
  fn: oracle()(address)
  is: '0x8c1cf67859dc18a7aa77241fd0559a2100a5e166'
  says: The signer it keeps in storage is 0x8c1cf67859dc18a7aa77241fd0559a2100a5e166 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x8c1cf67859dc18a7aa77241fd0559a2100a5e166'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x0acaecff55d4f5e40551e51c6c6e7c475b9db935'
  file: 'src/MixnetMiner.sol'
  line: 123
  has: 'if (paused) revert IsPaused();'
  says: 'settle, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x0acaecff55d4f5e40551e51c6c6e7c475b9db935'
  fn: 'paused()(bool)'
  is: true
  says: 'At the block paused() is true, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x0acaecff55d4f5e40551e51c6c6e7c475b9db935'
  file: 'src/MixnetMiner.sol'
  lines:
  - 200
  - 202
  has: 'function unpause() external {'
  says: 'The owner can unpause it with unpause'
  for:
  - what
  - evidence-2
  - notes
- id: guardian
  call: '0x0acaecff55d4f5e40551e51c6c6e7c475b9db935'
  fn: 'guardian()(address)'
  is: '0x61a766bba1b4a474bec18f8e5b5d1b672f1b107a'
  says: 'The guardian is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settle reverts while paused (line 123); paused() is true; unpause (line 200) needs the guardian, an account without code. Every claim is backed."
  claims: "079c80e9c9753ecce7f4fb0686d7a3ef66c3f19d262a15e3c25c15c5cfcfd699"
related: []
---

## What happens

MixnetMiner checks the oracle's ECDSA signature on settled batches, but the contract is paused. The guardian can unpause it; then an oracle that takes real code breaks settlements. EIP-7702 delegations still work. The oracle can be replaced first.

## Evidence

- [settle](https://etherscan.io/address/0x0acaecff55d4f5e40551e51c6c6e7c475b9db935#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setOracle and unpause](https://etherscan.io/address/0x0acaecff55d4f5e40551e51c6c6e7c475b9db935#code) change the signer and unpause the contract, which is paused; the guardian can unpause it.
- The signer at the block is [0x8c1c…e166](https://etherscan.io/address/0x8c1cf67859dc18a7aa77241fd0559a2100a5e166), an account without code.

## Reviewer notes

### Mechanism

settle (src/MixnetMiner.sol, line 122) recovers a signer on line 129 and tests it on line 130 against the signer it keeps in storage (oracle() returns 0x8c1cf67859dc18a7aa77241fd0559a2100a5e166). Neither isValidSignature selector is in the code, so that account is never asked. setOracle (src/MixnetMiner.sol, line 160) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true, so settle, the signed entry, reverts at line 123. The guardian, an account without code that has sent transactions, can unpause with unpause (line 200); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
