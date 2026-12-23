---
id: zombyworld-e8e33164-rotate-signer-before-migrating
format: 2
title: 'ZombyWorld: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The sale is off. If the owner turns it on, a signer with real code breaks it; the signer can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe8e331649506124dedd6d4da4f249336bdb66dfc'
  name: ZombyWorld
  code: verified
  code_url: https://etherscan.io/address/0xe8e331649506124dedd6d4da4f249336bdb66dfc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3dc7123b2e40df013dfedf4c499134ba0799b8ef'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe8e331649506124dedd6d4da4f249336bdb66dfc'
  file: contracts/Augminted/ERC721Base.sol
  line: 271
  has: require(signer == ECDSA.recover(
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe8e331649506124dedd6d4da4f249336bdb66dfc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe8e331649506124dedd6d4da4f249336bdb66dfc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe8e331649506124dedd6d4da4f249336bdb66dfc'
  file: contracts/Augminted/ERC721Base.sol
  line: 239
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xe8e331649506124dedd6d4da4f249336bdb66dfc'
  fn: signer()(address)
  is: '0x48759927f4233b842c094d571162c3f3521216f6'
  says: The signer it keeps in storage is 0x48759927f4233b842c094d571162c3f3521216f6 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x48759927f4233b842c094d571162c3f3521216f6'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: sale-guard
  source: '0xe8e331649506124dedd6d4da4f249336bdb66dfc'
  file: 'contracts/Augminted/ERC721Base.sol'
  line: 266
  has: 'require(saleActive, "Sale is not active");'
  says: 'mint needs saleActive, before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: sale-off
  call: '0xe8e331649506124dedd6d4da4f249336bdb66dfc'
  fn: 'saleActive()(bool)'
  is: 'false'
  says: 'saleActive is false at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: sale-setter
  source: '0xe8e331649506124dedd6d4da4f249336bdb66dfc'
  file: 'contracts/Augminted/ERC721Base.sol'
  lines:
  - 256
  - 257
  has: 'function flipSaleActive() public lockable onlyOwner { saleActive = !saleActive;'
  says: 'The owner can turn the sale on unless the function is locked'
  for:
  - what
  - evidence-2
  - notes
- id: lock-check
  source: '0xe8e331649506124dedd6d4da4f249336bdb66dfc'
  file: 'contracts/Augminted/ERC721Base.sol'
  line: 116
  has: 'require(!functionLocked[msg.sig], "Function is locked");'
  says: 'A locked function reverts'
  for:
  - what
  - notes
- id: sale-setter-unlocked
  call: '0xe8e331649506124dedd6d4da4f249336bdb66dfc'
  fn: 'functionLocked(bytes4)(bool)'
  args:
  - '0xde8b51e1'
  is: 'false'
  says: 'flipSaleActive (selector 0xde8b51e1) is not locked at the block'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xe8e331649506124dedd6d4da4f249336bdb66dfc'
  fn: 'owner()(address)'
  is: '0x3dc7123b2e40df013dfedf4c499134ba0799b8ef'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - notes
  - evidence-3
- id: owner-code
  code: '0x3dc7123b2e40df013dfedf4c499134ba0799b8ef'
  is: 'empty'
  says: 'The owner has no code'
  for:
  - notes
  - evidence-3
- id: owner-nonce
  nonce: '0x3dc7123b2e40df013dfedf4c499134ba0799b8ef'
  min: 1
  says: 'The owner''s transaction count at the block'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: saleActive false; flipSaleActive not locked (functionLocked false) and owner EOA can call it; setSigner replaces signer; no 1271"
  claims: "44cd8e022a5061b4e7e5a619393ed101eb34a515ca238f871c93b0a9b4cbd09c"
related: []
---

## What happens

ZombyWorld's signed mint is dormant: saleActive is false. The owner can turn it on, as flipSaleActive is not locked; then mints need the stored signer's ECDSA signature and fail if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- [mint](https://etherscan.io/address/0xe8e331649506124dedd6d4da4f249336bdb66dfc#code) needs saleActive, then checks an ECDSA signature against the stored signer.
- [flipSaleActive](https://etherscan.io/address/0xe8e331649506124dedd6d4da4f249336bdb66dfc#code) turns the sale on and is not locked; only the owner can call it, and setSigner replaces the signer.
- The sale is off; the owner is [0x3dc7…b8ef](https://etherscan.io/address/0x3dc7123b2e40df013dfedf4c499134ba0799b8ef), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/Augminted/ERC721Base.sol, line 265) recovers a signer on line 271 and tests it on line 271 against the signer it keeps in storage (signer() returns 0x48759927f4233b842c094d571162c3f3521216f6). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Augminted/ERC721Base.sol, line 239) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleActive is false and mint (line 266) needs it. The owner, an account without code that has sent transactions, can turn it on with flipSaleActive (line 256), which is not locked; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states saleActive off and the owner's unlocked flipSaleActive that reopens it; migration notice and rating stand.
