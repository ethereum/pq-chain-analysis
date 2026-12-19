---
id: communalcats-8c036c9a-rotate-signer-before-migrating
format: 2
title: 'CommunalCats: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c036c9aa826cbdbfd976905a7d25c7c661b18b1'
  name: CommunalCats
  code: verified
  code_url: https://etherscan.io/address/0x8c036c9aa826cbdbfd976905a7d25c7c661b18b1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1698485c85181840e6fee09b14de854f8df21382'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8c036c9aa826cbdbfd976905a7d25c7c661b18b1'
  file: CommunalCats.sol
  line: 1565
  has: return _signerAddress == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8c036c9aa826cbdbfd976905a7d25c7c661b18b1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8c036c9aa826cbdbfd976905a7d25c7c661b18b1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x8c036c9aa826cbdbfd976905a7d25c7c661b18b1'
  file: CommunalCats.sol
  line: 1608
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x8c036c9aa826cbdbfd976905a7d25c7c661b18b1'
  file: 'CommunalCats.sol'
  line: 1573
  has: 'require(saleActive, "PUBLIC_SALE_CLOSED");'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x8c036c9aa826cbdbfd976905a7d25c7c661b18b1'
  fn: 'saleActive()(bool)'
  is: false
  says: 'saleActive at the block: mint is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x8c036c9aa826cbdbfd976905a7d25c7c661b18b1'
  file: 'CommunalCats.sol'
  lines: [1604, 1605]
  has: 'function toggleSale() external onlyOwner { saleActive = !saleActive;'
  says: 'the owner can turn it on with toggleSale'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x8c036c9aa826cbdbfd976905a7d25c7c661b18b1'
  fn: 'owner()(address)'
  is: '0x1698485c85181840e6fee09b14de854f8df21382'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: matchAddresSigner (line 1565) compares the recovery with stored _signerAddress, no 1271 selector; onlyOwner setSignerAddress (line 1608) rotates it and the owner is a live EOA"
  claims: "8a75025b0fc2944f15d0006018af6d3d22a0a1f9fdf93be9665c60635f2ec93e"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (saleActive() read; CommunalCats.sol:1573); the owner can reopen it with toggleSale (line 1604); recovery against the signer, no 1271 selector."
  claims: "70ab9c3ec4a4e493868f3d4b03d9156616626cfebec42aa1a24f73e39523da4f"
related: []
---

## What happens

CommunalCats's mint checks the stored signer's ECDSA signature, and at the block mint is shut: saleActive is off. The owner can turn it on; then a signer that takes real code breaks mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0x8c036c9aa826cbdbfd976905a7d25c7c661b18b1#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0x8c036c9aa826cbdbfd976905a7d25c7c661b18b1#code) changes the signer; only the owner can call it.
- At the block saleActive is off; the owner can turn it on with [toggleSale](https://etherscan.io/address/0x8c036c9aa826cbdbfd976905a7d25c7c661b18b1#code).

## Reviewer notes

### Mechanism

matchAddresSigner (CommunalCats.sol, line 1560) recovers a signer on line 1565 and tests it on line 1565 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (CommunalCats.sol, line 1608) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleActive() is false at the block, so mint reverts (line 1573). The owner, an account without code that has sent transactions, can turn it on with toggleSale (line 1604); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
