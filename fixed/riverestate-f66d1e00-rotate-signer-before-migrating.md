---
id: riverestate-f66d1e00-rotate-signer-before-migrating
format: 2
title: 'RiverEstate: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Minting is paused at the block. If the admin reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf66d1e00f4882c48dba369947234b54884a01129'
  name: RiverEstate
  code: verified
  code_url: https://etherscan.io/address/0xf66d1e00f4882c48dba369947234b54884a01129#code
  copies: 1
  upgradeable: 'no'
  admin: '0x455ff547b1adbeaf7a82f2e37479d413fe8c82a6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf66d1e00f4882c48dba369947234b54884a01129'
  file: src/RiverEstate.sol
  line: 106
  has: require(ECDSA.recover(messageHash, signature) == hostSigner, "invalid signature");
  says: mintWithSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf66d1e00f4882c48dba369947234b54884a01129'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf66d1e00f4882c48dba369947234b54884a01129'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xf66d1e00f4882c48dba369947234b54884a01129'
  file: src/RiverEstate.sol
  line: 150
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xf66d1e00f4882c48dba369947234b54884a01129'
  fn: hostSigner()(address)
  is: '0x83c2a6ffd992b3775da96eca53a779144dc56b9d'
  says: The signer it keeps in storage is 0x83c2a6ffd992b3775da96eca53a779144dc56b9d at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x83c2a6ffd992b3775da96eca53a779144dc56b9d'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xf66d1e00f4882c48dba369947234b54884a01129'
  file: 'RiverEstate.sol'
  line: 101
  has: ') external override(IRiverEstate) whenNotPaused nonReentrant {'
  says: 'mintWithSignature reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xf66d1e00f4882c48dba369947234b54884a01129'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: mintWithSignature is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xf66d1e00f4882c48dba369947234b54884a01129'
  file: 'RiverEstate.sol'
  lines: [146, 147]
  has: 'function unpause() external override onlyRole(DEFAULT_ADMIN_ROLE) { _unpause();'
  says: 'the admin can unpause it with unpause'
  for: [what, evidence-2, notes]
- id: shut-admin
  call: '0xf66d1e00f4882c48dba369947234b54884a01129'
  fn: 'hasRole(bytes32,address)(bool)'
  args: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0x5fb1b0c710db828f8b0e1242a44737e1fe046d3f']
  is: true
  says: '0x5fb1…6d3f holds the admin role'
  for: [what, notes]
- id: shut-admin-unpause
  call: '0xf66d1e00f4882c48dba369947234b54884a01129'
  data: '0x3f4ba83a'
  from: '0x5fb1b0c710db828f8b0e1242a44737e1fe046d3f'
  is: '0x'
  says: 'unpause succeeds from that admin, an account without code'
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWithSignature is shut at the block (paused() read; RiverEstate.sol:101); the admin can reopen it with unpause (line 146); recovery against the signer, no 1271 selector."
  claims: "e408ed5eebb195fe51eb762ec895fde703aefacdfbfd1e3f50fb595cd910b814"
related: []
---

## What happens

RiverEstate's mintWithSignature checks the stored signer's ECDSA signature, and at the block mintWithSignature is shut: minting is paused. The admin can unpause it; then a signer that takes real code breaks mintWithSignature. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mintWithSignature](https://etherscan.io/address/0xf66d1e00f4882c48dba369947234b54884a01129#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and unpause](https://etherscan.io/address/0xf66d1e00f4882c48dba369947234b54884a01129#code) change the signer and reopen mintWithSignature, which is shut at the block.
- The signer at the block is [0x83c2…6b9d](https://etherscan.io/address/0x83c2a6ffd992b3775da96eca53a779144dc56b9d), an account without code.

## Reviewer notes

### Mechanism

mintWithSignature (src/RiverEstate.sol, line 96) recovers a signer on line 106 and tests it on line 106 against the signer it keeps in storage (hostSigner() returns 0x83c2a6ffd992b3775da96eca53a779144dc56b9d). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/RiverEstate.sol, line 150) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true, so mintWithSignature, which is whenNotPaused (line 101), reverts. Two admins, accounts without code that have sent transactions, can unpause it (line 146); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
