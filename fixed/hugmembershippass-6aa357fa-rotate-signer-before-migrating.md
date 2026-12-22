---
id: hugmembershippass-6aa357fa-rotate-signer-before-migrating
format: 2
title: 'HUGMembershipPass: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Minting is disabled; the owner can enable it with setMintEnabled before a signer takes code.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6aa357fa6b59bfd8c31576f2c92031d575a6bca7'
  name: HUGMembershipPass
  code: verified
  code_url: https://etherscan.io/address/0x6aa357fa6b59bfd8c31576f2c92031d575a6bca7#code
  copies: 2
  family: 20fe3ebb18dff97c32c3dd9fad1a51d2
  upgradeable: 'no'
  admin: '0x22ff7c8da8bbe6f7729ae7b608c712521f967b13'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setHugApprovalSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6aa357fa6b59bfd8c31576f2c92031d575a6bca7'
  file: contracts/HUGMembershipPass.sol
  line: 164
  has: address recovered = ECDSA.recover(messageDigest, signature);
  says: verifySenderApproved recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6aa357fa6b59bfd8c31576f2c92031d575a6bca7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6aa357fa6b59bfd8c31576f2c92031d575a6bca7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x6aa357fa6b59bfd8c31576f2c92031d575a6bca7'
  file: contracts/HUGMembershipPass.sol
  line: 165
  has: if (recovered != hugApprovalSigner) revert InvalidApproval();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x6aa357fa6b59bfd8c31576f2c92031d575a6bca7'
  file: contracts/HUGMembershipPass.sol
  line: 205
  has: function setHugApprovalSigner
  says: setHugApprovalSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: enabled-condition
  source: '0x6aa357fa6b59bfd8c31576f2c92031d575a6bca7'
  file: 'contracts/HUGMembershipPass.sol'
  line: 68
  has: 'if (!mintEnabled) revert MintNotEnabled();'
  says: 'mintHUG, the signed entry, requires minting enabled'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: enabled-closed
  storage: '0x6aa357fa6b59bfd8c31576f2c92031d575a6bca7'
  slot: 8
  is: '0x00000000000000000000000022ff7c8da8bbe6f7729ae7b608c712521f967b13'
  says: 'the byte that holds mintEnabled is 0 (disabled) at the block'
  for:
  - what
  - evidence-3
  - notes
- id: enabled-setter
  source: '0x6aa357fa6b59bfd8c31576f2c92031d575a6bca7'
  file: 'contracts/HUGMembershipPass.sol'
  lines:
  - 201
  - 202
  has: 'function setMintEnabled(bool _mintEnabled) public onlyOwner {'
  says: 'The owner can enable minting'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x6aa357fa6b59bfd8c31576f2c92031d575a6bca7'
  fn: 'owner()(address)'
  is: '0x22ff7c8da8bbe6f7729ae7b608c712521f967b13'
  says: 'Its owner is 0x22ff7c8d…21f967b13 at the block'
  for:
  - action
  - evidence-2
  - evidence-3
  - notes
  - what
- id: owner-code
  code: '0x22ff7c8da8bbe6f7729ae7b608c712521f967b13'
  is: 'empty'
  says: 'the owner''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-2
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: brief checks hold: mintEnabled byte in slot 8 (packed after Ownable owner) is 0; owner (no code, nonce 195 on node) can setMintEnabled and setHugApprovalSigner"
  claims: "7f98c627341e81b0a8805a412f6fc8a4939cc74103896bc2da92756cc727c5a0"
related: []
---

## What happens

HUGMembershipPass checks an ECDSA signature in verifySenderApproved and accepts only the signer it keeps in storage. mintHUG, the only mint entry, is disabled. The owner can enable it and replace the signer first; an EIP-7702 delegation would still recover.

## Evidence

- [verifySenderApproved](https://etherscan.io/address/0x6aa357fa6b59bfd8c31576f2c92031d575a6bca7#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setMintEnabled and setHugApprovalSigner](https://etherscan.io/address/0x6aa357fa6b59bfd8c31576f2c92031d575a6bca7#code) enable mintHUG and replace the signer; only the owner can call them.
- Minting is disabled; the owner is [0x22ff…7b13](https://etherscan.io/address/0x22ff7c8da8bbe6f7729ae7b608c712521f967b13), an account without code.

## Reviewer notes

### Mechanism

verifySenderApproved (contracts/HUGMembershipPass.sol, line 150) recovers a signer on line 164 and tests it on line 165 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setHugApprovalSigner (contracts/HUGMembershipPass.sol, line 205) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintEnabled (storage slot 8) is false and mintHUG (line 68) reverts when it is. The owner, an account without code, can enable it with setMintEnabled (line 201); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states mintHUG disabled and owner can enable and how it reopens; migration notice and rating stand.
