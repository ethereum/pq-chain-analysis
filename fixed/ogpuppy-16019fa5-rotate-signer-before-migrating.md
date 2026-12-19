---
id: ogpuppy-16019fa5-rotate-signer-before-migrating
format: 2
title: 'OGPuppy: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The signature check is off. If the owner turns whitelist mode on, a signer with real code breaks whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16019fa5d56d5c76b52d443e46ef4faa72cbdb10'
  name: OGPuppy
  code: verified
  code_url: https://etherscan.io/address/0x16019fa5d56d5c76b52d443e46ef4faa72cbdb10#code
  copies: 2
  family: 6885a0f96acf93b75138c44d62ec5a55
  upgradeable: 'no'
  admin: '0x4cbdfcbb6c1fd0dbb3afce8720f8905c0a449242'
value:
  usd: 1299
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x16019fa5d56d5c76b52d443e46ef4faa72cbdb10'
  file: contracts/OGPuppy.sol
  line: 257
  has: recoverySigner = ecrecover(hash, v, r, s);
  says: _verifyHashSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x16019fa5d56d5c76b52d443e46ef4faa72cbdb10'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x16019fa5d56d5c76b52d443e46ef4faa72cbdb10'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x16019fa5d56d5c76b52d443e46ef4faa72cbdb10'
  file: contracts/OGPuppy.sol
  line: 259
  has: return signer == recoverySigner;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x16019fa5d56d5c76b52d443e46ef4faa72cbdb10'
  file: contracts/OGPuppy.sol
  line: 102
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x16019fa5d56d5c76b52d443e46ef4faa72cbdb10'
  fn: signer()(address)
  is: '0x0893383e01685bebcb87af96a3d04f4f602ed662'
  says: The signer it keeps in storage is 0x0893383e01685bebcb87af96a3d04f4f602ed662 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x0893383e01685bebcb87af96a3d04f4f602ed662'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x16019fa5d56d5c76b52d443e46ef4faa72cbdb10'
  file: '/contracts/OGPuppy.sol'
  line: 182
  has: 'if (whitelisted) {'
  says: 'mint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x16019fa5d56d5c76b52d443e46ef4faa72cbdb10'
  fn: 'whitelisted()(bool)'
  is: false
  says: 'At the block whitelisted() is false, so mint skips the signature check'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x16019fa5d56d5c76b52d443e46ef4faa72cbdb10'
  file: '/contracts/OGPuppy.sol'
  lines:
  - 112
  - 113
  has: 'function setWhitelisted(bool _whitelisted) external onlyOwner {'
  says: 'The owner can turn whitelist mode on with setWhitelisted'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x16019fa5d56d5c76b52d443e46ef4faa72cbdb10'
  fn: 'owner()(address)'
  is: '0x4cbdfcbb6c1fd0dbb3afce8720f8905c0a449242'
  says: 'The owner is an account without code that can reopen it'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('if (whitelisted) {') that fails at the block ( fn: 'whitelisted()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setWhitelisted(bool _whitelisted) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "f94f600dad7b194a8a661e7634be57ccab726e90c07fc7d1768f7899a6ff0044"
related: []
---

## What happens

OGPuppy checks the signer's ECDSA signature for whitelist mints, but whitelist mode is off, so mints skip the signature check. The owner can turn whitelist mode on; then a signer that takes real code breaks whitelist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verifyHashSignature](https://etherscan.io/address/0x16019fa5d56d5c76b52d443e46ef4faa72cbdb10#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setWhitelisted](https://etherscan.io/address/0x16019fa5d56d5c76b52d443e46ef4faa72cbdb10#code) change the signer and turn whitelist mode on, which is off; only the owner can call them.
- The signer at the block is [0x0893…d662](https://etherscan.io/address/0x0893383e01685bebcb87af96a3d04f4f602ed662), an account without code.

## Reviewer notes

### Mechanism

_verifyHashSignature (contracts/OGPuppy.sol, line 230) recovers a signer on line 257 and tests it on line 259 against the signer it keeps in storage (signer() returns 0x0893383e01685bebcb87af96a3d04f4f602ed662). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/OGPuppy.sol, line 102) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: whitelisted() is false, so mint, the signed entry, skips the signature check at line 182. The owner, an account without code that has sent transactions, can turn whitelist mode on with setWhitelisted (line 112); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
