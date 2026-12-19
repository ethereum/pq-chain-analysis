---
id: eraheronft-f8d5b226-rotate-signer-before-migrating
format: 2
title: 'EraHeroNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The supply cap is reached at the block. If the admin reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf8d5b226457f5f6ad51035f75511a0624c091078'
  name: EraHeroNFT
  code: verified
  code_url: https://etherscan.io/address/0xf8d5b226457f5f6ad51035f75511a0624c091078#code
  copies: 1
  upgradeable: 'no'
  admin: '0x115e233c785a2012ab8f34dcdf1dbdabfe2ae0ec'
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
  source: '0xf8d5b226457f5f6ad51035f75511a0624c091078'
  file: bridge.sol
  line: 101
  has: address signerInput = ecrecover(hash, v, r, s);
  says: _verifyInput recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf8d5b226457f5f6ad51035f75511a0624c091078'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf8d5b226457f5f6ad51035f75511a0624c091078'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xf8d5b226457f5f6ad51035f75511a0624c091078'
  file: bridge.sol
  line: 102
  has: require(signer == signerInput, "Verify address error");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf8d5b226457f5f6ad51035f75511a0624c091078'
  file: bridge.sol
  line: 36
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xf8d5b226457f5f6ad51035f75511a0624c091078'
  fn: signer()(address)
  is: '0x480d88f2e6bfddf4b06a5410576b2c6d6e5e3640'
  says: The signer it keeps in storage is 0x480d88f2e6bfddf4b06a5410576b2c6d6e5e3640 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x480d88f2e6bfddf4b06a5410576b2c6d6e5e3640'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xf8d5b226457f5f6ad51035f75511a0624c091078'
  file: 'heroNFT.sol'
  line: 53
  has: 'require(totalSupply() < maxSupply, "Total supply reached");'
  says: 'BridgeClaim reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xf8d5b226457f5f6ad51035f75511a0624c091078'
  fn: 'maxSupply()(uint256)'
  is: 1000
  says: 'maxSupply at the block: BridgeClaim is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xf8d5b226457f5f6ad51035f75511a0624c091078'
  file: 'heroNFT.sol'
  lines: [79, 83]
  has: 'function setMaxSupply(uint256 _maxSupply) external onlyRole(DEFAULT_ADMIN_ROLE) { maxSupply = _maxSupply;'
  says: 'the admin can raise the supply with setMaxSupply'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xf8d5b226457f5f6ad51035f75511a0624c091078'
  fn: 'owner()(address)'
  is: '0x115e233c785a2012ab8f34dcdf1dbdabfe2ae0ec'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-supply
  call: '0xf8d5b226457f5f6ad51035f75511a0624c091078'
  fn: 'totalSupply()(uint256)'
  is: 1000
  says: '1,000 tokens exist'
  for: [what, notes]
- id: shut-admin
  call: '0xf8d5b226457f5f6ad51035f75511a0624c091078'
  fn: 'hasRole(bytes32,address)(bool)'
  args: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0x115e233c785a2012ab8f34dcdf1dbdabfe2ae0ec']
  is: true
  says: 'the owner holds the admin role'
  for: [what, notes]
- id: shut-burn
  source: '0xf8d5b226457f5f6ad51035f75511a0624c091078'
  file: 'heroNFT.sol'
  line: 64
  has: '_burn(tokenId);'
  says: 'BridgeAcross burns the holder''s token, lowering the supply'
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: bridge.sol:101-102 recovers and checks against stored signer (0x480d\u20263640, no code), no 1271 selectors; setSigner (line 36) is onlyOwner and the owner is a live EOA."
  claims: "ddb296a40c687ae56cf51a511c23d0f39b82a946618794010541fa57aa2cebc1"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BridgeClaim is shut at the block (maxSupply() read; heroNFT.sol:53); the admin can reopen it with setMaxSupply (line 79); recovery against the signer, no 1271 selector."
  claims: "0ae967525753ec3743b833358e29d6044fe084af39f4388627e332809f929b04"
related: []
---

## What happens

EraHeroNFT's BridgeClaim checks the stored signer's ECDSA signature, and at the block BridgeClaim is shut: all 1,000 tokens exist. The admin can raise the supply; then a signer that takes real code breaks BridgeClaim. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verifyInput](https://etherscan.io/address/0xf8d5b226457f5f6ad51035f75511a0624c091078#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setMaxSupply](https://etherscan.io/address/0xf8d5b226457f5f6ad51035f75511a0624c091078#code) change the signer and reopen BridgeClaim, which is shut at the block.
- The signer at the block is [0x480d…3640](https://etherscan.io/address/0x480d88f2e6bfddf4b06a5410576b2c6d6e5e3640), an account without code.

## Reviewer notes

### Mechanism

_verifyInput (bridge.sol, line 81) recovers a signer on line 101 and tests it on line 102 against the signer it keeps in storage (signer() returns 0x480d88f2e6bfddf4b06a5410576b2c6d6e5e3640). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (bridge.sol, line 36) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalSupply() equals maxSupply(), 1,000, so BridgeClaim reverts at line 53. The owner, an account without code that has sent transactions, holds the admin role and can raise the cap with setMaxSupply (line 79), and a holder who bridges a token out with BridgeAcross burns it (line 64); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
