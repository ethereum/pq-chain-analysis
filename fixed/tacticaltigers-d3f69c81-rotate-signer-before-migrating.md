---
id: tacticaltigers-d3f69c81-rotate-signer-before-migrating
format: 2
title: 'TacticalTigers: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd3f69c8173e9ff0d31c0c8c9ef3ef4956214df31'
  name: TacticalTigers
  code: verified
  code_url: https://etherscan.io/address/0xd3f69c8173e9ff0d31c0c8c9ef3ef4956214df31#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7511c2d2a94662b98fc616c77cdaac6780845a74'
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
  source: '0xd3f69c8173e9ff0d31c0c8c9ef3ef4956214df31'
  file: TacticalTigers.sol
  line: 2276
  has: require(signer == ECDSA.recover(
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd3f69c8173e9ff0d31c0c8c9ef3ef4956214df31'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd3f69c8173e9ff0d31c0c8c9ef3ef4956214df31'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xd3f69c8173e9ff0d31c0c8c9ef3ef4956214df31'
  file: TacticalTigers.sol
  line: 2244
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd3f69c8173e9ff0d31c0c8c9ef3ef4956214df31'
  fn: signer()(address)
  is: '0xb3a9fa3b664a8fdb34c42dffc8a34f8e11a55954'
  says: The signer it keeps in storage is 0xb3a9fa3b664a8fdb34c42dffc8a34f8e11a55954 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xb3a9fa3b664a8fdb34c42dffc8a34f8e11a55954'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xd3f69c8173e9ff0d31c0c8c9ef3ef4956214df31'
  file: 'TacticalTigers.sol'
  line: 2271
  has: 'require(saleActive, "Sale is not active");'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xd3f69c8173e9ff0d31c0c8c9ef3ef4956214df31'
  fn: 'saleActive()(bool)'
  is: false
  says: 'saleActive at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xd3f69c8173e9ff0d31c0c8c9ef3ef4956214df31'
  file: 'TacticalTigers.sol'
  lines: [2261, 2262]
  has: 'function flipSaleActive() public lockable onlyOwner { saleActive = !saleActive;'
  says: 'the owner can turn it on with flipSaleActive'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xd3f69c8173e9ff0d31c0c8c9ef3ef4956214df31'
  fn: 'owner()(address)'
  is: '0x7511c2d2a94662b98fc616c77cdaac6780845a74'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint requires signer == ECDSA.recover (line 2276), no 1271 selector; onlyOwner setSigner (line 2244) rotates it; signer 0xb3a9\u20265954 has no code, owner is a live EOA."
  claims: "78c4a36f649beb942a0c3b9a2b49d26ccbcb8f4bb75b5f8eb97806dc6f51466e"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (saleActive() read; TacticalTigers.sol:2271); the owner can reopen it with flipSaleActive (line 2261); recovery against the signer, no 1271 selector."
  claims: "ca3bf845ce414b5e59d57323317bb0bd2c17fefe47dddb2b11c84aac746a2bd7"
related: []
---

## What happens

TacticalTigers's mint checks the stored signer's ECDSA signature, and at the block mint is shut: saleActive is off. The owner can turn it on; then a signer that takes real code breaks mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0xd3f69c8173e9ff0d31c0c8c9ef3ef4956214df31#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and flipSaleActive](https://etherscan.io/address/0xd3f69c8173e9ff0d31c0c8c9ef3ef4956214df31#code) change the signer and reopen mint, which is shut at the block.
- The signer at the block is [0xb3a9…5954](https://etherscan.io/address/0xb3a9fa3b664a8fdb34c42dffc8a34f8e11a55954), an account without code.

## Reviewer notes

### Mechanism

mint (TacticalTigers.sol, line 2270) recovers a signer on line 2276 and tests it on line 2276 against the signer it keeps in storage (signer() returns 0xb3a9fa3b664a8fdb34c42dffc8a34f8e11a55954). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (TacticalTigers.sol, line 2244) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleActive() is false at the block, so mint reverts (line 2271). The owner, an account without code that has sent transactions, can turn it on with flipSaleActive (line 2261); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
