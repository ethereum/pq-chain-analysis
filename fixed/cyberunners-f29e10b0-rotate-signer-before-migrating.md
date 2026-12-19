---
id: cyberunners-f29e10b0-rotate-signer-before-migrating
format: 2
title: 'CYBERUNNERS: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The supply cap is reached at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf29e10b0a331d649acac6c919e6c0634318cccd7'
  name: CYBERUNNERS
  code: verified
  code_url: https://etherscan.io/address/0xf29e10b0a331d649acac6c919e6c0634318cccd7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5834dab667d032ccd8cee2f1150077278e10fbf2'
value:
  usd: 253
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setVerifiedSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf29e10b0a331d649acac6c919e6c0634318cccd7'
  file: contracts/CyberRunners.sol
  line: 128
  has: return verifiedSigner == ECDSA.recover(hash, signature);
  says: matchSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf29e10b0a331d649acac6c919e6c0634318cccd7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf29e10b0a331d649acac6c919e6c0634318cccd7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xf29e10b0a331d649acac6c919e6c0634318cccd7'
  file: contracts/CyberRunners.sol
  line: 168
  has: function setVerifiedSigner
  says: setVerifiedSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xf29e10b0a331d649acac6c919e6c0634318cccd7'
  fn: verifiedSigner()(address)
  is: '0xfa9500c2f2d397e95de8e67a0d78eeac98340921'
  says: The signer it keeps in storage is 0xfa9500c2f2d397e95de8e67a0d78eeac98340921 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xfa9500c2f2d397e95de8e67a0d78eeac98340921'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xf29e10b0a331d649acac6c919e6c0634318cccd7'
  file: 'CyberRunners.sol'
  line: 61
  has: 'require(totalSupply < NFT_MAX, "OUT_OF_STOCK");'
  says: 'mintGift reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xf29e10b0a331d649acac6c919e6c0634318cccd7'
  fn: 'NFT_MAX()(uint256)'
  is: 555
  says: 'NFT_MAX at the block: mintGift is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xf29e10b0a331d649acac6c919e6c0634318cccd7'
  file: 'CyberRunners.sol'
  lines: [181, 182]
  has: 'function setNFTMax(uint256 max) external onlyOwner { NFT_MAX = max;'
  says: 'the owner can raise the cap with setNFTMax'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xf29e10b0a331d649acac6c919e6c0634318cccd7'
  fn: 'owner()(address)'
  is: '0x5834dab667d032ccd8cee2f1150077278e10fbf2'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-supply
  call: '0xf29e10b0a331d649acac6c919e6c0634318cccd7'
  fn: 'totalSupply()(uint256)'
  is: 557
  says: '557 tokens are minted'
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
  note: "tools/verify_card.py, another model, from --prepare: mintGift is shut at the block (NFT_MAX() read; CyberRunners.sol:61); the owner can reopen it with setNFTMax (line 181); recovery against the signer, no 1271 selector."
  claims: "295b1ec783f4f1febc305ccdce3c1d9abd99df040f9447379670c82828c75130"
related: []
---

## What happens

CYBERUNNERS's mintGift checks the stored signer's ECDSA signature, and at the block mintGift is shut: the supply cap is reached. The owner can raise the cap; then a signer that takes real code breaks mintGift. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [matchSigner](https://etherscan.io/address/0xf29e10b0a331d649acac6c919e6c0634318cccd7#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setVerifiedSigner and setNFTMax](https://etherscan.io/address/0xf29e10b0a331d649acac6c919e6c0634318cccd7#code) change the signer and reopen mintGift, which is shut at the block.
- The signer at the block is [0xfa95…0921](https://etherscan.io/address/0xfa9500c2f2d397e95de8e67a0d78eeac98340921), an account without code.

## Reviewer notes

### Mechanism

matchSigner (contracts/CyberRunners.sol, line 123) recovers a signer on line 128 and tests it on line 128 against the signer it keeps in storage (verifiedSigner() returns 0xfa9500c2f2d397e95de8e67a0d78eeac98340921). Neither isValidSignature selector is in the code, so that account is never asked. setVerifiedSigner (contracts/CyberRunners.sol, line 168) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalSupply() is 557, above NFT_MAX() of 555, so mintGift reverts at line 61. The owner, an account without code that has sent transactions, can raise the cap with setNFTMax (line 181); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
