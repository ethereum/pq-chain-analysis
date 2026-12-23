---
id: cyberdad-3d29f705-rotate-signer-before-migrating
format: 2
title: 'Cyberdad: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The collection is sold out at the block. If the owner or its manager reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d29f705d5ac7e183aa186ec4ef982a39d45a9ef'
  name: Cyberdad
  code: verified
  code_url: https://etherscan.io/address/0x3d29f705d5ac7e183aa186ec4ef982a39d45a9ef#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8154ad71d7f398505598ceed3cd2f1f46b95e2b1'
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
  source: '0x3d29f705d5ac7e183aa186ec4ef982a39d45a9ef'
  file: contracts/cyberdad.sol
  line: 90
  has: return (_hash(msg.sender).recover(signature) == signerAddress);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3d29f705d5ac7e183aa186ec4ef982a39d45a9ef'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3d29f705d5ac7e183aa186ec4ef982a39d45a9ef'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x3d29f705d5ac7e183aa186ec4ef982a39d45a9ef'
  file: contracts/cyberdad.sol
  line: 65
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3d29f705d5ac7e183aa186ec4ef982a39d45a9ef'
  fn: signerAddress()(address)
  is: '0x7e4723a50108ac20cbe09cd9f656bd065f5b42c8'
  says: The signer it keeps in storage is 0x7e4723a50108ac20cbe09cd9f656bd065f5b42c8 at the block
  for:
  - action
  - evidence-3
  - justification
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
  source: '0x3d29f705d5ac7e183aa186ec4ef982a39d45a9ef'
  file: 'cyberdad.sol'
  line: 105
  has: 'require(totalSupply + 1 < maxSupply + 1, "sold out");'
  says: 'whitelistMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x3d29f705d5ac7e183aa186ec4ef982a39d45a9ef'
  fn: 'maxSupply()(uint256)'
  is: 50
  says: 'maxSupply at the block: whitelistMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x3d29f705d5ac7e183aa186ec4ef982a39d45a9ef'
  file: 'cyberdad.sol'
  lines: [69, 70]
  has: 'function setMaxSupply(uint256 newMaxSupply) external onlyOwnerOrManager { maxSupply = newMaxSupply;'
  says: 'the owner or its manager can raise the supply with setMaxSupply'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x3d29f705d5ac7e183aa186ec4ef982a39d45a9ef'
  fn: 'owner()(address)'
  is: '0x8154ad71d7f398505598ceed3cd2f1f46b95e2b1'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-supply
  call: '0x3d29f705d5ac7e183aa186ec4ef982a39d45a9ef'
  fn: 'totalSupply()(uint256)'
  is: 50
  says: 'all 50 tokens are minted'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (cyberdad.sol:90) compares the ECDSA recovery only with stored signerAddress, setSignerAddress (line 65) replaces it, no 1271 selector, signer 0x7e47\u202642c8 has no code."
  claims: "dace2e4c93d7be4af27493c954347874fb773d4debb0062f3b7bb9defd6edf22"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint is shut at the block (maxSupply() read; cyberdad.sol:105); the owner or its manager can reopen it with setMaxSupply (line 69); recovery against the signer, no 1271 selector."
  claims: "aafc3da0eb5aa28aa0e7afcec6bbd49da0d621fb59c56c8704912bb6482e54d7"
related: []
---

## What happens

Cyberdad's whitelistMint checks the stored signer's ECDSA signature and is shut at the block: all 50 tokens are minted. If the owner or its manager reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [_verify](https://etherscan.io/address/0x3d29f705d5ac7e183aa186ec4ef982a39d45a9ef#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setMaxSupply](https://etherscan.io/address/0x3d29f705d5ac7e183aa186ec4ef982a39d45a9ef#code) change the signer and reopen whitelistMint, which is shut at the block.
- The signer at the block is [0x7e47…42c8](https://etherscan.io/address/0x7e4723a50108ac20cbe09cd9f656bd065f5b42c8), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/cyberdad.sol, line 89) recovers a signer on line 90 and tests it on line 90 against the signer it keeps in storage (signerAddress() returns 0x7e4723a50108ac20cbe09cd9f656bd065f5b42c8). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/cyberdad.sol, line 65) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalSupply() equals maxSupply(), 50, so whitelistMint reverts at line 105. The owner, an account without code that has sent transactions, or its manager can raise the supply with setMaxSupply (line 69); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
