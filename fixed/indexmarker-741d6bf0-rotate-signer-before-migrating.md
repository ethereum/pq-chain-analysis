---
id: indexmarker-741d6bf0-rotate-signer-before-migrating
format: 2
title: 'IndexMarker: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Minting is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x741d6bf0997a313720b5884f749685f7e9a994d6'
  name: IndexMarker
  code: verified
  code_url: https://etherscan.io/address/0x741d6bf0997a313720b5884f749685f7e9a994d6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfb843f8c4992efdb6b42349c35f025ca55742d33'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x741d6bf0997a313720b5884f749685f7e9a994d6'
  file: src/IndexMarker.sol
  line: 111
  has: (address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x741d6bf0997a313720b5884f749685f7e9a994d6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x741d6bf0997a313720b5884f749685f7e9a994d6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x741d6bf0997a313720b5884f749685f7e9a994d6'
  file: src/IndexMarker.sol
  line: 116
  has: error == ECDSA.RecoverError.NoError && recovered == signer,
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x741d6bf0997a313720b5884f749685f7e9a994d6'
  file: src/IndexMarker.sol
  line: 134
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x741d6bf0997a313720b5884f749685f7e9a994d6'
  fn: signer()(address)
  is: '0x78fb908cadd3058ae7a538fc71526ebdb9419ba4'
  says: The signer it keeps in storage is 0x78fb908cadd3058ae7a538fc71526ebdb9419ba4 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x78fb908cadd3058ae7a538fc71526ebdb9419ba4'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x741d6bf0997a313720b5884f749685f7e9a994d6'
  file: 'IndexMarker.sol'
  line: 99
  has: 'require(canMint(), "Public minting is not active");'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x741d6bf0997a313720b5884f749685f7e9a994d6'
  fn: 'canMint()(bool)'
  is: false
  says: 'canMint at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x741d6bf0997a313720b5884f749685f7e9a994d6'
  file: 'IndexMarker.sol'
  lines: [153, 158]
  has: 'function setMintInformation(bool _isMintingAllowed, uint256 _mintExpiry) public onlyOwner { isMintingAllowed = _isMintingAllowed; mintExpiry = _mintExpiry;'
  says: 'the owner can set new mint terms with setMintInformation'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x741d6bf0997a313720b5884f749685f7e9a994d6'
  fn: 'owner()(address)'
  is: '0xfb843f8c4992efdb6b42349c35f025ca55742d33'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint accepts only tryRecover == stored signer (IndexMarker.sol:111,116), no 1271 selectors; owner-only updateSigner (line 134) rotates it; signer 0x78fb\u20269ba4 has no code."
  claims: "193ef827fd7e8a8d6c88e25bb6327636239b99d8331d91b9f00248836d15e6e4"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (canMint() read; IndexMarker.sol:99); the owner can reopen it with setMintInformation (line 153); recovery against the signer, no 1271 selector."
  claims: "3f46c00f6820ed85fbca5856b3ff4ec8f5533b409af1d6c9e72773bcbf0211a0"
related: []
---

## What happens

IndexMarker's mint checks the stored signer's ECDSA signature, and at the block mint is shut: minting is not allowed or has expired. The owner can set new mint terms; then a signer that takes real code breaks mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0x741d6bf0997a313720b5884f749685f7e9a994d6#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSigner and setMintInformation](https://etherscan.io/address/0x741d6bf0997a313720b5884f749685f7e9a994d6#code) change the signer and reopen mint, which is shut at the block.
- The signer at the block is [0x78fb…9ba4](https://etherscan.io/address/0x78fb908cadd3058ae7a538fc71526ebdb9419ba4), an account without code.

## Reviewer notes

### Mechanism

mint (src/IndexMarker.sol, line 98) recovers a signer on line 111 and tests it on line 116 against the signer it keeps in storage (signer() returns 0x78fb908cadd3058ae7a538fc71526ebdb9419ba4). Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (src/IndexMarker.sol, line 134) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: canMint() is false at the block, so mint reverts (line 99). The owner, an account without code that has sent transactions, can set new mint terms with setMintInformation (line 153); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
