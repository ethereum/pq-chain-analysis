---
id: skinshop-c2387ccd-rotate-signer-before-migrating
format: 2
title: 'SkinShop: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The signer is a burn address at the block, so no voucher passes. If the owner sets a signer, real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc2387ccdf14853f51b4875df56a06b8bd910ab60'
  name: SkinShop
  code: verified
  code_url: https://etherscan.io/address/0xc2387ccdf14853f51b4875df56a06b8bd910ab60#code
  copies: 1
  upgradeable: 'no'
  admin: '0xed8048c96e33b48aff86e690ea628fb01ddf7250'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 282
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc2387ccdf14853f51b4875df56a06b8bd910ab60'
  file: src/SkinShop.sol
  line: 338
  has: if (ECDSA.recover(digest, sig) != signer) revert BadSignature();
  says: _buy recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc2387ccdf14853f51b4875df56a06b8bd910ab60'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc2387ccdf14853f51b4875df56a06b8bd910ab60'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc2387ccdf14853f51b4875df56a06b8bd910ab60'
  file: src/SkinShop.sol
  line: 289
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc2387ccdf14853f51b4875df56a06b8bd910ab60'
  fn: signer()(address)
  is: '0x000000000000000000000000000000000000dead'
  says: The signer it keeps in storage is 0x000000000000000000000000000000000000dead at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x000000000000000000000000000000000000dead'
  is: empty
  says: 'the signer address has no code'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xc2387ccdf14853f51b4875df56a06b8bd910ab60'
  file: 'src/SkinShop.sol'
  line: 338
  has: 'if (ECDSA.recover(digest, sig) != signer) revert BadSignature();'
  says: '_buy reverts unless the voucher recovers to the stored signer'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xc2387ccdf14853f51b4875df56a06b8bd910ab60'
  fn: 'signer()(address)'
  is: '0x000000000000000000000000000000000000dead'
  says: 'at the block the signer is 0x...dEaD: buy and buyWithPermit are shut'
  for: [what, justification, evidence-3, notes]
- id: shut-burn
  source: '0xc2387ccdf14853f51b4875df56a06b8bd910ab60'
  file: 'src/SkinShop.sol'
  line: 72
  has: 'address public constant BURN = 0x000000000000000000000000000000000000dEaD;'
  says: 'the contract itself uses that address as its burn address'
  for: [what, justification, evidence-3, notes]
- id: shut-setter
  source: '0xc2387ccdf14853f51b4875df56a06b8bd910ab60'
  file: 'src/SkinShop.sol'
  lines: [289, 292]
  has: 'function setSigner(address newSigner) external onlyOwner {'
  says: 'the owner can set a new signer with setSigner'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0xc2387ccdf14853f51b4875df56a06b8bd910ab60'
  fn: 'owner()(address)'
  is: '0xed8048c96e33b48aff86e690ea628fb01ddf7250'
  says: 'the owner at the block'
  for: [what, evidence-3, notes]
- id: shut-owner-code
  code: '0xed8048c96e33b48aff86e690ea628fb01ddf7250'
  is: empty
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
- id: shut-owner-live
  nonce: '0xed8048c96e33b48aff86e690ea628fb01ddf7250'
  min: 641
  says: 'the owner has sent transactions'
  for: [what, evidence-3, notes]
- id: shut-no-renounce
  source: '0xc2387ccdf14853f51b4875df56a06b8bd910ab60'
  file: 'src/SkinShop.sol'
  lines: [307, 308]
  has: 'function renounceOwnership() public view override onlyOwner { revert("renounce disabled");'
  says: 'ownership cannot be renounced'
  for: [notes]
- id: shut-condition-2
  source: '0xc2387ccdf14853f51b4875df56a06b8bd910ab60'
  file: 'src/SkinShop.sol'
  line: 347
  has: 'if (!sk.exists || !sk.open) revert SkinClosed();'
  says: '_buy reverts for a skin that is not open'
  for: [notes]
- id: shut-flag-2
  call: '0xc2387ccdf14853f51b4875df56a06b8bd910ab60'
  fn: 'skins(uint32)(uint32,uint32,uint32,bool,bool)'
  args: [1]
  is: [1, 4, 2, false, true]
  says: 'skin 1 exists and is closed at the block'
  for: [notes]
- id: shut-setter-2
  source: '0xc2387ccdf14853f51b4875df56a06b8bd910ab60'
  file: 'src/SkinShop.sol'
  line: 280
  has: 'function setOpen(uint32 skinId, bool open) public virtual onlyOwner {'
  says: 'the owner can open a skin with setOpen'
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25ac4-782a"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _buy requires signer (line 338, no 1271); signer is 0x\u2026dEaD (BURN, line 72); live code-less owner (nonce 641, renounce disabled) can setSigner (line 289) and reopen"
  claims: "e608a623a45881a65fa308771ccfaf6a36a964170d487b444cc68e9ee90d9e28"
related: []
---

## What happens

SkinShop's _buy accepts only an ECDSA voucher of the signer it keeps in storage. It is shut at the block: the signer is set to a burn address. The owner can set a new signer with setSigner; if that account later takes real code, its vouchers are refused, so replace it first.

## Evidence

- [_buy](https://etherscan.io/address/0xc2387ccdf14853f51b4875df56a06b8bd910ab60#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xc2387ccdf14853f51b4875df56a06b8bd910ab60#code) changes the signer; only the owner can call it.
- At the block the signer is [0x0000…dead](https://etherscan.io/address/0x000000000000000000000000000000000000dead), the burn address the contract itself uses; the owner can set a new one with [setSigner](https://etherscan.io/address/0xc2387ccdf14853f51b4875df56a06b8bd910ab60#code).

## Reviewer notes

### Mechanism

_buy (src/SkinShop.sol, line 334) recovers a signer on line 338 and tests it on line 338 against the signer it keeps in storage (signer() returns 0x000000000000000000000000000000000000dead). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/SkinShop.sol, line 289) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: _buy reverts unless the voucher recovers to the stored signer (line 338), and at the block that signer is 0x…dEaD, the address the contract names BURN (line 72), so no voucher passes. The owner, an account without code that has sent transactions, can set a new signer with setSigner (line 289); renouncing ownership is disabled (line 307). Skin 1 is also closed at the block (line 347); the owner can open a skin with setOpen (line 280).
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#515) states the shut signed path and how it reopens; migration notice and rating stand.
