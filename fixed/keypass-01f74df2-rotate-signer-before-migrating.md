---
id: keypass-01f74df2-rotate-signer-before-migrating
format: 2
title: 'KeyPass: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Token 1 is sold out (mintableSupply 0); other ids have no cap set. If raised, a real-code signer breaks claim.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01f74df24e81c8ae5eb1ff6642283c10e022fb56'
  name: KeyPass
  code: verified
  code_url: https://etherscan.io/address/0xe3f0939374e642c05b021378f4eca0b946cfb58f#code
  proxy_of: '0xe3f0939374e642c05b021378f4eca0b946cfb58f'
  copies: 2
  family: 8af23851c1ebd63a24bed1f8bb2812fe
  upgradeable: 'yes'
  admin: '0x9213ccca8cba95d90134f28391caf1453e12c5d2'
value:
  usd: 262
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe3f0939374e642c05b021378f4eca0b946cfb58f'
  file: contracts/KeyPass.sol
  line: 90
  has: require(signer == _verify(_ticket), "Invalid ticket");
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe3f0939374e642c05b021378f4eca0b946cfb58f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe3f0939374e642c05b021378f4eca0b946cfb58f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe3f0939374e642c05b021378f4eca0b946cfb58f'
  file: contracts/KeyPass.sol
  line: 117
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x01f74df24e81c8ae5eb1ff6642283c10e022fb56'
  fn: signer()(address)
  is: '0xdb07c408c47da4cc73a105f87b4d665931a3ebfb'
  says: The signer it keeps in storage is 0xdb07c408c47da4cc73a105f87b4d665931a3ebfb at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xdb07c408c47da4cc73a105f87b4d665931a3ebfb'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: d-cap-cond
  source: '0xe3f0939374e642c05b021378f4eca0b946cfb58f'
  file: contracts/KeyPass.sol
  line: 99
  has: 'require(mintableSupply(_ticket.tokenId) > 0, "Out of tokens");'
  says: claim needs the token's mintableSupply above zero
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: d-mintable
  call: '0x01f74df24e81c8ae5eb1ff6642283c10e022fb56'
  fn: mintableSupply(uint256)(uint256)
  args:
  - 1
  is: '0'
  says: Token 1's mintableSupply is 0
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: d-total1
  call: '0x01f74df24e81c8ae5eb1ff6642283c10e022fb56'
  fn: totalSupply(uint256)(uint256)
  args:
  - 1
  is: '1111'
  says: Token 1's totalSupply is 1111
  for:
  - what
  - notes
- id: d-max1
  call: '0x01f74df24e81c8ae5eb1ff6642283c10e022fb56'
  fn: maxSupply(uint256)(uint256)
  args:
  - 1
  is: '1111'
  says: Token 1's maxSupply is 1111
  for:
  - what
  - notes
- id: d-max0
  call: '0x01f74df24e81c8ae5eb1ff6642283c10e022fb56'
  fn: maxSupply(uint256)(uint256)
  args:
  - 0
  is: '0'
  says: Token 0's maxSupply is 0
  for:
  - what
  - notes
- id: d-setter
  source: '0xe3f0939374e642c05b021378f4eca0b946cfb58f'
  file: contracts/KeyPass.sol
  line: 109
  has: 'function setMaxSupply(uint256 _tokenId, uint256 _max) external onlyOwner {'
  says: The owner can raise a token's cap
  for:
  - what
  - evidence-2
  - notes
- id: d-owner
  call: '0x01f74df24e81c8ae5eb1ff6642283c10e022fb56'
  fn: owner()(address)
  is: '0x9213ccca8cba95d90134f28391caf1453e12c5d2'
  says: The owner
  for:
  - what
  - evidence-3
  - notes
- id: d-owner-code
  code: '0x9213ccca8cba95d90134f28391caf1453e12c5d2'
  is: empty
  says: The owner's code at the block
  for:
  - evidence-3
  - notes
- id: d-owner-nonce
  nonce: '0x9213ccca8cba95d90134f28391caf1453e12c5d2'
  min: 134
  says: The owner has sent transactions
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: claim (KeyPass.sol:90/131) is the only recovery; token 1 mintableSupply is 0 (1111/1111), token 0 has cap 0; setMaxSupply and setSigner are onlyOwner"
  claims: "01236f749084860abcf5f4408eebcfd601fda5736327f53cbf329fba4833b85c"
related: []
---

## What happens

KeyPass's claim, its only signed function, is dormant: token 1 is sold out (totalSupply equals maxSupply, 1111) and no other checked id has a cap. The owner can raise a cap with setMaxSupply; claim then needs the stored signer's ECDSA signature and fails if that signer has real code.

## Evidence

- [claim](https://etherscan.io/address/0xe3f0939374e642c05b021378f4eca0b946cfb58f#code) needs mintableSupply(tokenId) > 0, then checks an ECDSA signature against the stored signer.
- [setMaxSupply and setSigner](https://etherscan.io/address/0xe3f0939374e642c05b021378f4eca0b946cfb58f#code) raise a token's cap and replace the signer; only the owner can call them.
- Token 1's mintableSupply is 0 (1111 of 1111 minted); the owner is [0x9213…c5d2](https://etherscan.io/address/0x9213ccca8cba95d90134f28391caf1453e12c5d2), an account without code.

## Reviewer notes

### Mechanism

claim (contracts/KeyPass.sol, line 85) recovers a signer on line 90 and tests it on line 90 against the signer it keeps in storage (signer() returns 0xdb07c408c47da4cc73a105f87b4d665931a3ebfb). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/KeyPass.sol, line 117) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: claim (line 99) needs mintableSupply(_ticket.tokenId) > 0; token 1 has totalSupply 1111 = maxSupply 1111, so mintableSupply is 0, and every other checked id (0, 2-20) has maxSupply 0. The owner, an account without code that has sent transactions, can raise a cap with setMaxSupply (line 109); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states token 1's exhausted cap (and every other checked id's unset cap), and the owner's setMaxSupply that reopens it; migration notice and rating stand.
