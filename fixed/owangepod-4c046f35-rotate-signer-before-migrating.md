---
id: owangepod-4c046f35-rotate-signer-before-migrating
format: 2
title: 'OwangePod: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'WhitelistMint is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c046f350f93211649b6aa647263a6ca83ace2b0'
  name: OwangePod
  code: verified
  code_url: https://etherscan.io/address/0x4c046f350f93211649b6aa647263a6ca83ace2b0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x72476d15413e84191f71de12f3ae250926503d86'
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
  source: '0x4c046f350f93211649b6aa647263a6ca83ace2b0'
  file: src/OwangePod.sol
  line: 166
  has: return hash.toEthSignedMessageHash().recover(signature) == signer;
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4c046f350f93211649b6aa647263a6ca83ace2b0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4c046f350f93211649b6aa647263a6ca83ace2b0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4c046f350f93211649b6aa647263a6ca83ace2b0'
  file: src/OwangePod.sol
  line: 136
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4c046f350f93211649b6aa647263a6ca83ace2b0'
  fn: signer()(address)
  is: '0x22bb7f78c51dc8283950ecd516e6da4e1f34ef9e'
  says: The signer it keeps in storage is 0x22bb7f78c51dc8283950ecd516e6da4e1f34ef9e at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x22bb7f78c51dc8283950ecd516e6da4e1f34ef9e'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x4c046f350f93211649b6aa647263a6ca83ace2b0'
  file: 'OwangePod.sol'
  line: 83
  has: 'require(saleStatus == SaleStatus.WHITELIST, "Sale is not active");'
  says: 'whitelistMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x4c046f350f93211649b6aa647263a6ca83ace2b0'
  fn: 'saleStatus()(uint8)'
  is: 0
  says: 'saleStatus at the block: whitelistMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x4c046f350f93211649b6aa647263a6ca83ace2b0'
  file: 'OwangePod.sol'
  lines: [127, 128]
  has: 'function setSaleStatus(SaleStatus _saleStatus) external onlyOwner { saleStatus = _saleStatus;'
  says: 'the owner can set the state it needs with setSaleStatus'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x4c046f350f93211649b6aa647263a6ca83ace2b0'
  fn: 'owner()(address)'
  is: '0x72476d15413e84191f71de12f3ae250926503d86'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySignature (OwangePod.sol:166) compares an ECDSA recovery to the stored signer, with no 1271 selector; owner-only setSigner (line 136) rotates it; signer 0x22bb\u2026ef9e has no code."
  claims: "90af29383597f9cfb6cb25642cb25c9b5d73007f2a80f9bf8830f2d3d05fc2b5"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint is shut at the block (saleStatus() read; OwangePod.sol:83); the owner can reopen it with setSaleStatus (line 127); recovery against the signer, no 1271 selector."
  claims: "96c2e626b059979d1dd237a321ee00efec5ea76e7200ae1fd73a5861f19db892"
related: []
---

## What happens

OwangePod's whitelistMint checks the stored signer's ECDSA signature and is shut at the block: saleStatus is not in the state whitelistMint needs. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [verifySignature](https://etherscan.io/address/0x4c046f350f93211649b6aa647263a6ca83ace2b0#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setSaleStatus](https://etherscan.io/address/0x4c046f350f93211649b6aa647263a6ca83ace2b0#code) change the signer and reopen whitelistMint, which is shut at the block.
- The signer at the block is [0x22bb…ef9e](https://etherscan.io/address/0x22bb7f78c51dc8283950ecd516e6da4e1f34ef9e), an account without code.

## Reviewer notes

### Mechanism

verifySignature (src/OwangePod.sol, line 165) recovers a signer on line 166 and tests it on line 166 against the signer it keeps in storage (signer() returns 0x22bb7f78c51dc8283950ecd516e6da4e1f34ef9e). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/OwangePod.sol, line 136) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleStatus() is 0 at the block, so whitelistMint reverts (line 83). The owner, an account without code that has sent transactions, can set the state it needs with setSaleStatus (line 127); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
