---
id: quakeminer-4419bf19-rotate-signer-before-migrating
format: 2
title: 'QuakeMiner: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Settlement is paused at the block. If the guardian reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4419bf19911bde32ae5a85d45490b00cc5e2108f'
  name: QuakeMiner
  code: verified
  code_url: https://etherscan.io/address/0x4419bf19911bde32ae5a85d45490b00cc5e2108f#code
  copies: 1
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
  source: '0x4419bf19911bde32ae5a85d45490b00cc5e2108f'
  file: src/QuakeMiner.sol
  line: 127
  has: address signer = ECDSA.recover(batchDigest(prev, rounds), signature);
  says: settle recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4419bf19911bde32ae5a85d45490b00cc5e2108f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4419bf19911bde32ae5a85d45490b00cc5e2108f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x4419bf19911bde32ae5a85d45490b00cc5e2108f'
  file: src/QuakeMiner.sol
  line: 128
  has: if (signer != oracle) revert BadSignature(signer);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x4419bf19911bde32ae5a85d45490b00cc5e2108f'
  file: src/QuakeMiner.sol
  line: 158
  has: function setOracle
  says: setOracle changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4419bf19911bde32ae5a85d45490b00cc5e2108f'
  fn: oracle()(address)
  is: '0x7c5bf1d40fe37f8c64c079b1e914708cf043b3d5'
  says: The signer it keeps in storage is 0x7c5bf1d40fe37f8c64c079b1e914708cf043b3d5 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x7c5bf1d40fe37f8c64c079b1e914708cf043b3d5'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x4419bf19911bde32ae5a85d45490b00cc5e2108f'
  file: 'QuakeMiner.sol'
  line: 121
  has: 'if (paused) revert IsPaused();'
  says: 'settle reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x4419bf19911bde32ae5a85d45490b00cc5e2108f'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: settle is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x4419bf19911bde32ae5a85d45490b00cc5e2108f'
  file: 'QuakeMiner.sol'
  lines: [198, 200]
  has: 'function unpause() external { if (msg.sender != guardian) revert Unauthorized(msg.sender); paused = false;'
  says: 'the guardian can unpause it with unpause'
  for: [what, evidence-2, notes]
- id: shut-guardian
  call: '0x4419bf19911bde32ae5a85d45490b00cc5e2108f'
  fn: 'guardian()(address)'
  is: '0x7fce27fea365403950c8db8df99a3321c5748044'
  says: 'the guardian is an account without code'
  for: [what, notes]
- id: shut-guardian-unpause
  call: '0x4419bf19911bde32ae5a85d45490b00cc5e2108f'
  data: '0x3f4ba83a'
  from: '0x7fce27fea365403950c8db8df99a3321c5748044'
  is: '0x'
  says: 'unpause succeeds from the guardian'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: settle recovers via ECDSA.recover (QuakeMiner.sol:127) against stored oracle (128), no 1271 selectors; setOracle (158) by live authority rotates it; oracle 0x7c5b\u2026b3d5 has no code."
  claims: "77235a90b0b17c7aec6c868302cd870d6100c9d720ad4800177ff7c249eb4f89"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settle is shut at the block (paused() read; QuakeMiner.sol:121); the guardian can reopen it with unpause (line 198); recovery against the signer, no 1271 selector."
  claims: "7aa042b4b2f86b48a315994d108a73f2f55406c52dbf76e208969a87b06a3978"
related: []
---

## What happens

QuakeMiner's settle checks the stored signer's ECDSA signature, and at the block settle is shut: settlement is paused. The guardian can unpause it; then a signer that takes real code breaks settle. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [settle](https://etherscan.io/address/0x4419bf19911bde32ae5a85d45490b00cc5e2108f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setOracle and unpause](https://etherscan.io/address/0x4419bf19911bde32ae5a85d45490b00cc5e2108f#code) change the signer and unpause settle, which is shut at the block; only the guardian can call them.
- The signer at the block is [0x7c5b…b3d5](https://etherscan.io/address/0x7c5bf1d40fe37f8c64c079b1e914708cf043b3d5), an account without code.

## Reviewer notes

### Mechanism

settle (src/QuakeMiner.sol, line 120) recovers a signer on line 127 and tests it on line 128 against the signer it keeps in storage (oracle() returns 0x7c5bf1d40fe37f8c64c079b1e914708cf043b3d5). Neither isValidSignature selector is in the code, so that account is never asked. setOracle (src/QuakeMiner.sol, line 158) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true, so settle reverts at line 121. The guardian, an account without code that has sent transactions, can unpause it (line 198); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
