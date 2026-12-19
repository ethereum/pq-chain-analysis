---
id: ramc-5c2c92e5-rotate-signer-before-migrating
format: 2
title: 'RAMC: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5c2c92e513ce9767b229104af451519ee03005c6'
  name: RAMC
  code: verified
  code_url: https://etherscan.io/address/0x5c2c92e513ce9767b229104af451519ee03005c6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x74fd869522d835c1ceba5da3bfa83fd800711d22'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setWalletSignature before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5c2c92e513ce9767b229104af451519ee03005c6'
  file: contracts/RAMC.sol
  line: 172
  has: return (__walletSignature == address(ecrecover(senderHash, v, r, s)));
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5c2c92e513ce9767b229104af451519ee03005c6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5c2c92e513ce9767b229104af451519ee03005c6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x5c2c92e513ce9767b229104af451519ee03005c6'
  file: contracts/RAMC.sol
  line: 208
  has: function setWalletSignature
  says: setWalletSignature changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x6466aa0b119c02dac97f55cb7f6c10aa41c05f8f'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x5c2c92e513ce9767b229104af451519ee03005c6'
  file: 'RAMC.sol'
  line: 48
  has: 'if(!mainSale){'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x5c2c92e513ce9767b229104af451519ee03005c6'
  fn: 'mainSale()(bool)'
  is: true
  says: 'mainSale at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x5c2c92e513ce9767b229104af451519ee03005c6'
  file: 'RAMC.sol'
  lines: [134, 135]
  has: 'function updateMainSaleStatus(bool _mainSale) public onlyOwner { mainSale = _mainSale;'
  says: 'the owner can turn it off with updateMainSaleStatus'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x5c2c92e513ce9767b229104af451519ee03005c6'
  fn: 'owner()(address)'
  is: '0x74fd869522d835c1ceba5da3bfa83fd800711d22'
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
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (mainSale() read; RAMC.sol:48); the owner can reopen it with updateMainSaleStatus (line 134); recovery against the signer, no 1271 selector."
  claims: "dadba9e5de52d4074918588736dc65d22842b8ad5db7786157289b2df386aa49"
related: []
---

## What happens

RAMC's mint checks the stored signer's ECDSA signature, and at the block mint is shut: mainSale is on. The owner can turn it off; then a signer that takes real code breaks mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verify](https://etherscan.io/address/0x5c2c92e513ce9767b229104af451519ee03005c6#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setWalletSignature and updateMainSaleStatus](https://etherscan.io/address/0x5c2c92e513ce9767b229104af451519ee03005c6#code) change the signer and reopen mint, which is shut at the block.
- The address recovered in its latest signature check on record is [0x6466…5f8f](https://etherscan.io/address/0x6466aa0b119c02dac97f55cb7f6c10aa41c05f8f), an account without code.

## Reviewer notes

### Mechanism

verify (contracts/RAMC.sol, line 164) recovers a signer on line 172 and tests it on line 172 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setWalletSignature (contracts/RAMC.sol, line 208) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mainSale() is true at the block, so mint reverts (line 48). The owner, an account without code that has sent transactions, can turn it off with updateMainSaleStatus (line 134); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
