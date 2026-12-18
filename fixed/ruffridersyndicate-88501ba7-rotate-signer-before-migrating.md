---
id: ruffridersyndicate-88501ba7-rotate-signer-before-migrating
format: 2
title: 'RuffRiderSyndicate: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'MintPresale is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88501ba74630705749dd0b1470099e5c57af38d9'
  name: RuffRiderSyndicate
  code: verified
  code_url: https://etherscan.io/address/0x88501ba74630705749dd0b1470099e5c57af38d9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2086d879202a40c9b95b27be7ced99e827d08fbc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with setWhiteListSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x88501ba74630705749dd0b1470099e5c57af38d9'
  file: contracts/RuffRiderSyndicate.sol
  line: 93
  has: address signer = digest.recover(signature);
  says: mintPresale recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x88501ba74630705749dd0b1470099e5c57af38d9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x88501ba74630705749dd0b1470099e5c57af38d9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x88501ba74630705749dd0b1470099e5c57af38d9'
  file: contracts/RuffRiderSyndicate.sol
  line: 95
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x88501ba74630705749dd0b1470099e5c57af38d9'
  file: contracts/RuffRiderSyndicate.sol
  line: 78
  has: function setWhiteListSigner
  says: setWhiteListSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x88501ba74630705749dd0b1470099e5c57af38d9'
  fn: whiteListSigner()(address)
  is: '0xd4f7d59dc0b9a40bf36dcb7a564d1f69e6af19a6'
  says: The signer it keeps in storage is 0xd4f7d59dc0b9a40bf36dcb7a564d1f69e6af19a6 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xd4f7d59dc0b9a40bf36dcb7a564d1f69e6af19a6'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x88501ba74630705749dd0b1470099e5c57af38d9'
  file: 'RuffRiderSyndicate.sol'
  line: 84
  has: 'require(presaleActive, "Presale is not active.");'
  says: 'mintPresale reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x88501ba74630705749dd0b1470099e5c57af38d9'
  fn: 'presaleActive()(bool)'
  is: false
  says: 'presaleActive at the block: mintPresale is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x88501ba74630705749dd0b1470099e5c57af38d9'
  file: 'RuffRiderSyndicate.sol'
  lines: [70, 75]
  has: 'function togglePresaleActive() external onlyOwner { if (saleActive) { assert(presaleActive == false); saleActive = false; } presaleActive = !presaleActive;'
  says: 'the owner can turn it on with togglePresaleActive'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x88501ba74630705749dd0b1470099e5c57af38d9'
  fn: 'owner()(address)'
  is: '0x2086d879202a40c9b95b27be7ced99e827d08fbc'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: mintPresale is shut at the block (presaleActive() read; RuffRiderSyndicate.sol:84); the owner can reopen it with togglePresaleActive (line 70); recovery against the signer, no 1271 selector."
  claims: "b14a40e5cacbb16cb6a731983d6bab77899320afd69382fc632fbe1749f81751"
related: []
---

## What happens

RuffRiderSyndicate's mintPresale checks the stored signer's ECDSA signature, and at the block mintPresale is shut: presaleActive is off. The owner can turn it on; then a signer that takes real code breaks mintPresale. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mintPresale](https://etherscan.io/address/0x88501ba74630705749dd0b1470099e5c57af38d9#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setWhiteListSigner and togglePresaleActive](https://etherscan.io/address/0x88501ba74630705749dd0b1470099e5c57af38d9#code) change the signer and reopen mintPresale, which is shut at the block.
- The signer at the block is [0xd4f7…19a6](https://etherscan.io/address/0xd4f7d59dc0b9a40bf36dcb7a564d1f69e6af19a6), an account without code.

## Reviewer notes

### Mechanism

mintPresale (contracts/RuffRiderSyndicate.sol, line 83) recovers a signer on line 93 and tests it on line 95 against the signer it keeps in storage (whiteListSigner() returns 0xd4f7d59dc0b9a40bf36dcb7a564d1f69e6af19a6). Neither isValidSignature selector is in the code, so that account is never asked. setWhiteListSigner (contracts/RuffRiderSyndicate.sol, line 78) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleActive() is false at the block, so mintPresale reverts (line 84). The owner, an account without code that has sent transactions, can turn it on with togglePresaleActive (line 70); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
