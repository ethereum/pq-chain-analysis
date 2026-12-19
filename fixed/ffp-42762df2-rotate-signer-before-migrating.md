---
id: ffp-42762df2-rotate-signer-before-migrating
format: 2
title: 'FFP: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PresaleMint is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x42762df23aab024ab934b62b8d0eb8893dba448b'
  name: FFP
  code: verified
  code_url: https://etherscan.io/address/0x42762df23aab024ab934b62b8d0eb8893dba448b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3ff683eb175282cede087ca9f1ead10b47e65f8c'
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
  source: '0x42762df23aab024ab934b62b8d0eb8893dba448b'
  file: FFP.sol
  line: 1549
  has: return (_recover(hash, token) == _signer);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x42762df23aab024ab934b62b8d0eb8893dba448b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x42762df23aab024ab934b62b8d0eb8893dba448b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x42762df23aab024ab934b62b8d0eb8893dba448b'
  file: FFP.sol
  line: 1682
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x42762df23aab024ab934b62b8d0eb8893dba448b'
  file: 'FFP.sol'
  line: 1593
  has: 'require(status == Status.PreSale, "FFP: Presale is not active.");'
  says: 'presaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x42762df23aab024ab934b62b8d0eb8893dba448b'
  fn: 'status()(uint8)'
  is: 3
  says: 'status at the block: presaleMint is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x42762df23aab024ab934b62b8d0eb8893dba448b'
  file: 'FFP.sol'
  lines: [1677, 1678]
  has: 'function setStatus(Status _status) external onlyOwner { status = _status;'
  says: 'the owner can set the state it needs with setStatus'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x42762df23aab024ab934b62b8d0eb8893dba448b'
  fn: 'owner()(address)'
  is: '0x3ff683eb175282cede087ca9f1ead10b47e65f8c'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (FFP.sol:1549) compares the ECDSA-recovered address with the stored _signer; no 1271 selector; onlyOwner setSigner (1682) rewrites it and the owner is a live EOA."
  claims: "7983b0e8e5bfe532e9f6070eafcfd80f01bce6f99b3781cdfaa89e9aadd7c770"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut at the block (status() read; FFP.sol:1593); the owner can reopen it with setStatus (line 1677); recovery against the signer, no 1271 selector."
  claims: "df9ee32a78bcb36a451e2d68e2da1e6ad942f501ebcf5da12ddb3f3987635f5f"
related: []
---

## What happens

FFP's presaleMint checks the stored signer's ECDSA signature and is shut at the block: status is not in the state presaleMint needs. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [_verify](https://etherscan.io/address/0x42762df23aab024ab934b62b8d0eb8893dba448b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x42762df23aab024ab934b62b8d0eb8893dba448b#code) changes the signer; only the owner can call it.
- At the block status is not in the state presaleMint needs; the owner can set the state it needs with [setStatus](https://etherscan.io/address/0x42762df23aab024ab934b62b8d0eb8893dba448b#code).

## Reviewer notes

### Mechanism

_verify (FFP.sol, line 1544) recovers a signer on line 1549 and tests it on line 1549 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (FFP.sol, line 1682) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: status() is 3 at the block, so presaleMint reverts (line 1593). The owner, an account without code that has sent transactions, can set the state it needs with setStatus (line 1677); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
