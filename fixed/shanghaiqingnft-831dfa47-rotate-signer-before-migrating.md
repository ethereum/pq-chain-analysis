---
id: shanghaiqingnft-831dfa47-rotate-signer-before-migrating
format: 2
title: 'ShangHaiQingNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Both sales are closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x831dfa477ec875912d1c98e698d689770241db81'
  name: ShangHaiQingNFT
  code: verified
  code_url: https://etherscan.io/address/0x831dfa477ec875912d1c98e698d689770241db81#code
  copies: 2
  family: d505215c73637688c7a87ee07bbcca38
  upgradeable: 'no'
  admin: '0xed7029ac14209ae5d707d02e880ec0e0393a813a'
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
  source: '0x831dfa477ec875912d1c98e698d689770241db81'
  file: contracts/ShangHaiQingNFT.sol
  line: 47
  has: return _signer == _recover(hash, token);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x831dfa477ec875912d1c98e698d689770241db81'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x831dfa477ec875912d1c98e698d689770241db81'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x831dfa477ec875912d1c98e698d689770241db81'
  file: contracts/ShangHaiQingNFT.sol
  line: 87
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x831dfa477ec875912d1c98e698d689770241db81'
  file: 'ShangHaiQingNFT.sol'
  line: 64
  has: 'require(status == Status.PublicSale, "SHQE006");'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x831dfa477ec875912d1c98e698d689770241db81'
  fn: 'status()(uint8)'
  is: 0
  says: 'status at the block: mint is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x831dfa477ec875912d1c98e698d689770241db81'
  file: 'ShangHaiQingNFT.sol'
  lines: [83, 84]
  has: 'function setStatus(Status _status) external onlyOwner { status = _status;'
  says: 'the owner can set a sale status with setStatus'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x831dfa477ec875912d1c98e698d689770241db81'
  fn: 'owner()(address)'
  is: '0xed7029ac14209ae5d707d02e880ec0e0393a813a'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
- id: shut-also-1
  source: '0x831dfa477ec875912d1c98e698d689770241db81'
  file: 'ShangHaiQingNFT.sol'
  line: 76
  has: 'require(status == Status.PreSale, "SHQE006");'
  says: 'preSaleMint, another signed entry, reverts unless this holds'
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
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (status() read; ShangHaiQingNFT.sol:64); the owner can reopen it with setStatus (line 83); recovery against the signer, no 1271 selector."
  claims: "a1e91fac5dfd9ae0ab57190ba1187ec20fcf640c15f2d2486a45e38d52656da2"
related: []
---

## What happens

ShangHaiQingNFT's mint checks the stored signer's ECDSA signature, and at the block mint is shut: the sale status is 0, neither sale. The owner can set a sale status; then a signer that takes real code breaks mint. The signer can be replaced first.

## Evidence

- [_verify](https://etherscan.io/address/0x831dfa477ec875912d1c98e698d689770241db81#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x831dfa477ec875912d1c98e698d689770241db81#code) changes the signer; only the owner can call it.
- At the block the sale status is 0, neither sale; the owner can set a sale status with [setStatus](https://etherscan.io/address/0x831dfa477ec875912d1c98e698d689770241db81#code).

## Reviewer notes

### Mechanism

_verify (contracts/ShangHaiQingNFT.sol, line 45) recovers a signer on line 47 and tests it on line 47 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/ShangHaiQingNFT.sol, line 87) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: status() is 0, so mint reverts at line 64 and preSaleMint at line 76. The owner, an account without code that has sent transactions, can set a sale status with setStatus (line 83); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
