---
id: cryptodocs-e1f739ab-rotate-signer-before-migrating
format: 2
title: 'CryptoDocs: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Premint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe1f739ab3243289b0c66b99f630e3f2dd99e3d5a'
  name: CryptoDocs
  code: verified
  code_url: https://etherscan.io/address/0xe1f739ab3243289b0c66b99f630e3f2dd99e3d5a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9345f160466a5a9d0b5d87c7c59a33149f2ce381'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe1f739ab3243289b0c66b99f630e3f2dd99e3d5a'
  file: CryptoDocs.sol
  line: 1457
  has: return (_hash(msg.sender).recover(signature) == signerAddress);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe1f739ab3243289b0c66b99f630e3f2dd99e3d5a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe1f739ab3243289b0c66b99f630e3f2dd99e3d5a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe1f739ab3243289b0c66b99f630e3f2dd99e3d5a'
  file: CryptoDocs.sol
  line: 1519
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xe1f739ab3243289b0c66b99f630e3f2dd99e3d5a'
  fn: signerAddress()(address)
  is: '0x7e4723a50108ac20cbe09cd9f656bd065f5b42c8'
  says: The signer it keeps in storage is 0x7e4723a50108ac20cbe09cd9f656bd065f5b42c8 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x7e4723a50108ac20cbe09cd9f656bd065f5b42c8'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xe1f739ab3243289b0c66b99f630e3f2dd99e3d5a'
  file: 'CryptoDocs.sol'
  line: 1434
  has: 'require(presaleActive, "Presale is not Active!");'
  says: 'premint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xe1f739ab3243289b0c66b99f630e3f2dd99e3d5a'
  fn: 'presaleActive()(bool)'
  is: false
  says: 'presaleActive at the block: premint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xe1f739ab3243289b0c66b99f630e3f2dd99e3d5a'
  file: 'CryptoDocs.sol'
  lines: [1551, 1552]
  has: 'function setpreSale(bool _state) public onlyOwner { presaleActive = _state;'
  says: 'the owner can turn it on with setpreSale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xe1f739ab3243289b0c66b99f630e3f2dd99e3d5a'
  fn: 'owner()(address)'
  is: '0x9345f160466a5a9d0b5d87c7c59a33149f2ce381'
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
  note: "tools/verify_card.py, another model, from --prepare: premint is shut at the block (presaleActive() read; CryptoDocs.sol:1434); the owner can reopen it with setpreSale (line 1551); recovery against the signer, no 1271 selector."
  claims: "379e9d988c6eaa6bb484fe41a1fb0519f2caa3ae0917cd2b51698b549216aca2"
related: []
---

## What happens

CryptoDocs's premint checks the stored signer's ECDSA signature, and at the block premint is shut: presaleActive is off. The owner can turn it on; then a signer that takes real code breaks premint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verify](https://etherscan.io/address/0xe1f739ab3243289b0c66b99f630e3f2dd99e3d5a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setpreSale](https://etherscan.io/address/0xe1f739ab3243289b0c66b99f630e3f2dd99e3d5a#code) change the signer and reopen premint, which is shut at the block.
- The signer at the block is [0x7e47…42c8](https://etherscan.io/address/0x7e4723a50108ac20cbe09cd9f656bd065f5b42c8), an account without code.

## Reviewer notes

### Mechanism

_verify (CryptoDocs.sol, line 1456) recovers a signer on line 1457 and tests it on line 1457 against the signer it keeps in storage (signerAddress() returns 0x7e4723a50108ac20cbe09cd9f656bd065f5b42c8). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (CryptoDocs.sol, line 1519) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleActive() is false at the block, so premint reverts (line 1434). The owner, an account without code that has sent transactions, can turn it on with setpreSale (line 1551); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
