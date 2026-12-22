---
id: ntfuloangenesis-7f245d03-rotate-signer-before-migrating
format: 2
title: 'NtfULoanGenesis: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The presale window has closed. If the owner moves the sales date later, a signer with real code breaks whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f245d0327225f2d8a3e7fa260235a0d287b8b9e'
  name: NtfULoanGenesis
  code: verified
  code_url: https://etherscan.io/address/0x7f245d0327225f2d8a3e7fa260235a0d287b8b9e#code
  copies: 1
  admin: '0x9b7b05f27419a8add8094b68038179a3218ef598'
value:
  usd: 541
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAdmin before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7f245d0327225f2d8a3e7fa260235a0d287b8b9e'
  file: NtfULoanGenesis.sol
  line: 750
  has: bool isFromAdmin = (ecrecover(messageDigest, v, r, s)==admin());
  says: whitelistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7f245d0327225f2d8a3e7fa260235a0d287b8b9e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7f245d0327225f2d8a3e7fa260235a0d287b8b9e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x7f245d0327225f2d8a3e7fa260235a0d287b8b9e'
  file: NtfULoanGenesis.sol
  line: 153
  has: function setAdmin
  says: setAdmin changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x7f245d0327225f2d8a3e7fa260235a0d287b8b9e'
  fn: admin()(address)
  is: '0x738c30758b22bce4ee64d4dd2dc9f0dccd097229'
  says: The signer it keeps in storage is 0x738c30758b22bce4ee64d4dd2dc9f0dccd097229 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x738c30758b22bce4ee64d4dd2dc9f0dccd097229'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x7f245d0327225f2d8a3e7fa260235a0d287b8b9e'
  file: 'NtfULoanGenesis.sol'
  line: 757
  has: 'require(block.timestamp<salesDate, "Pre-minting is closed");'
  says: 'whitelistMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x7f245d0327225f2d8a3e7fa260235a0d287b8b9e'
  fn: 'salesDate()(uint256)'
  is: 1656338400
  says: 'At the block salesDate() is 1656338400, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x7f245d0327225f2d8a3e7fa260235a0d287b8b9e'
  file: 'NtfULoanGenesis.sol'
  lines:
  - 961
  - 966
  has: 'function setSalesDate(uint newDate) external onlyOwner'
  says: 'The owner can move the sales date later with setSalesDate'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x7f245d0327225f2d8a3e7fa260235a0d287b8b9e'
  fn: 'owner()(address)'
  is: '0x9b7b05f27419a8add8094b68038179a3218ef598'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(block.timestamp<salesDate, \"Pre-minting is closed\");') that fails at the block ( fn: 'salesDate()(uint256)'  is: 1656338400 ); the owner, an account without code, can reopen it ('function setSalesDate(uint newDate) external onlyOwner'). Every claim is backed by a check that passed on the node."
  claims: "fce3c85d66d9294bae366bebca0cd94fe9839185d6662c04d78a3c4c5653e140"
related: []
---

## What happens

NtfULoanGenesis checks the signer's ECDSA signature for whitelist mints, but the presale window closed in June 2022. The owner can move the sales date later; then a signer that takes real code breaks whitelist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x7f245d0327225f2d8a3e7fa260235a0d287b8b9e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAdmin and setSalesDate](https://etherscan.io/address/0x7f245d0327225f2d8a3e7fa260235a0d287b8b9e#code) change the signer and move the sales date later; the presale window closed in June 2022; only the owner can call them.
- The signer at the block is [0x738c…7229](https://etherscan.io/address/0x738c30758b22bce4ee64d4dd2dc9f0dccd097229), an account without code.

## Reviewer notes

### Mechanism

whitelistMint (NtfULoanGenesis.sol, line 739) recovers a signer on line 750 and tests it on line 750 against the signer it keeps in storage (admin() returns 0x738c30758b22bce4ee64d4dd2dc9f0dccd097229). Neither isValidSignature selector is in the code, so that account is never asked. setAdmin (NtfULoanGenesis.sol, line 153) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: salesDate() is 1656338400, a time in June 2022, so whitelistMint, the signed entry, reverts at line 757. The owner, an account without code that has sent transactions, can move the sales date later with setSalesDate (line 961); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
