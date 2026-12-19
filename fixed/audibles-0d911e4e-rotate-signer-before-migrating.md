---
id: audibles-0d911e4e-rotate-signer-before-migrating
format: 2
title: 'Audibles: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Burning is locked. If the owner unlocks it, a signer with real code breaks signed burns for keys.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d911e4e68e0d98dbd679f0ce6d0afea167eec69'
  name: Audibles
  code: verified
  code_url: https://etherscan.io/address/0x0d911e4e68e0d98dbd679f0ce6d0afea167eec69#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6cacca1f5eb06a4bdeac7c1f3d959c288922bd5b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0d911e4e68e0d98dbd679f0ce6d0afea167eec69'
  file: Audibles.sol
  line: 147
  has: address recovered = hash.toEthSignedMessageHash().recover(signature);
  says: inscribeForKeys recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0d911e4e68e0d98dbd679f0ce6d0afea167eec69'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0d911e4e68e0d98dbd679f0ce6d0afea167eec69'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x0d911e4e68e0d98dbd679f0ce6d0afea167eec69'
  file: Audibles.sol
  line: 148
  has: require(signer == recovered, "Invalid action");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0d911e4e68e0d98dbd679f0ce6d0afea167eec69'
  file: Audibles.sol
  line: 183
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0d911e4e68e0d98dbd679f0ce6d0afea167eec69'
  fn: signer()(address)
  is: '0x45575881759c7bb69401c4bd9e8abfa495e2294e'
  says: The signer it keeps in storage is 0x45575881759c7bb69401c4bd9e8abfa495e2294e at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x45575881759c7bb69401c4bd9e8abfa495e2294e'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x0d911e4e68e0d98dbd679f0ce6d0afea167eec69'
  file: 'Audibles.sol'
  line: 139
  has: 'require(burnUnlocked, "Cannot burn");'
  says: inscribeForKeys, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x0d911e4e68e0d98dbd679f0ce6d0afea167eec69'
  fn: 'burnUnlocked()(bool)'
  is: false
  says: At the block burnUnlocked() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x0d911e4e68e0d98dbd679f0ce6d0afea167eec69'
  file: 'Audibles.sol'
  lines:
  - 167
  - 168
  has: 'function toggleBurnUnlocked() external onlyOwner {'
  says: The owner can unlock it with toggleBurnUnlocked
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x0d911e4e68e0d98dbd679f0ce6d0afea167eec69'
  fn: 'owner()(address)'
  is: '0x6cacca1f5eb06a4bdeac7c1f3d959c288922bd5b'
  says: The owner is an account without code that can reopen it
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(burnUnlocked, \"Cannot burn\");') that fails at the block ( fn: 'burnUnlocked()(bool)'  is: false ); the owner, an account without code, can reopen it ('function toggleBurnUnlocked() external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "a9dbc070017de8a3ad83cf550c511dbfb79bb1c8db897b06c4df2a07970860a5"
related: []
---

## What happens

Audibles checks the signer's ECDSA signature for signed burns for keys, but burning is locked. The owner can unlock it; then a signer that takes real code breaks signed burns for keys. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [inscribeForKeys](https://etherscan.io/address/0x0d911e4e68e0d98dbd679f0ce6d0afea167eec69#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and toggleBurnUnlocked](https://etherscan.io/address/0x0d911e4e68e0d98dbd679f0ce6d0afea167eec69#code) change the signer and unlock burning, which is locked; only the owner can call them.
- The signer at the block is [0x4557…294e](https://etherscan.io/address/0x45575881759c7bb69401c4bd9e8abfa495e2294e), an account without code.

## Reviewer notes

### Mechanism

inscribeForKeys (Audibles.sol, line 134) recovers a signer on line 147 and tests it on line 148 against the signer it keeps in storage (signer() returns 0x45575881759c7bb69401c4bd9e8abfa495e2294e). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (Audibles.sol, line 183) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: burnUnlocked() is false, so inscribeForKeys, the signed entry, reverts at line 139. The owner, an account without code that has sent transactions, can unlock it with toggleBurnUnlocked (line 167); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
