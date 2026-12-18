---
id: alphahq-d803b435-rotate-signer-before-migrating
format: 2
title: 'AlphaHQ: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The whitelist sale is off. If the owner turns it on, a signer with real code breaks whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd803b4357b3749b2fccdcdf427bbbe18112a4a71'
  name: AlphaHQ
  code: verified
  code_url: https://etherscan.io/address/0xd803b4357b3749b2fccdcdf427bbbe18112a4a71#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfa6e4e9acdabce2a33af76654e6a0fb3656f20d8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Replace the signer with setAlphaHQSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd803b4357b3749b2fccdcdf427bbbe18112a4a71'
  file: contracts/AlphaHQ.sol
  line: 132
  has: return ALPHA_SIGNER != address(0) && ALPHA_SIGNER == _recoverSigner(_hash, _signature);
  says: _isSignedByAlphaSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd803b4357b3749b2fccdcdf427bbbe18112a4a71'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd803b4357b3749b2fccdcdf427bbbe18112a4a71'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xd803b4357b3749b2fccdcdf427bbbe18112a4a71'
  file: contracts/AlphaHQ.sol
  line: 77
  has: function setAlphaHQSigner
  says: setAlphaHQSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd803b4357b3749b2fccdcdf427bbbe18112a4a71'
  fn: ALPHA_SIGNER()(address)
  is: '0xe3d168493a3701ddf5c7190527e312b190578cec'
  says: The signer it keeps in storage is 0xe3d168493a3701ddf5c7190527e312b190578cec at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xe3d168493a3701ddf5c7190527e312b190578cec'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xd803b4357b3749b2fccdcdf427bbbe18112a4a71'
  file: '/contracts/AlphaHQ.sol'
  line: 112
  has: 'require(WHITELIST_SALE_ACTIVE, "Whitelist sale is not active.");'
  says: whitelistMintToken, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xd803b4357b3749b2fccdcdf427bbbe18112a4a71'
  fn: 'WHITELIST_SALE_ACTIVE()(bool)'
  is: false
  says: At the block WHITELIST_SALE_ACTIVE() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xd803b4357b3749b2fccdcdf427bbbe18112a4a71'
  file: '/contracts/AlphaHQ.sol'
  lines:
  - 171
  - 172
  has: 'function toggleWhitelistSale() public onlyOwner {'
  says: The owner can turn it on with toggleWhitelistSale
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xd803b4357b3749b2fccdcdf427bbbe18112a4a71'
  fn: 'owner()(address)'
  is: '0xfa6e4e9acdabce2a33af76654e6a0fb3656f20d8'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(WHITELIST_SALE_ACTIVE, \"Whitelist sale is not active.\");') that fails at the block ( fn: 'WHITELIST_SALE_ACTIVE()(bool)'  is: false ); the owner, an account without code, can reopen it ('function toggleWhitelistSale() public onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "dcbca76bd1c27afe35b2298758daa2c7fd06a4b516bd810f9d1ea284a65a4939"
related: []
---

## What happens

AlphaHQ checks the signer's ECDSA signature for whitelist mints, but the whitelist sale is off. The owner can turn it on; then a signer that takes real code breaks whitelist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_isSignedByAlphaSigner](https://etherscan.io/address/0xd803b4357b3749b2fccdcdf427bbbe18112a4a71#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAlphaHQSigner and toggleWhitelistSale](https://etherscan.io/address/0xd803b4357b3749b2fccdcdf427bbbe18112a4a71#code) change the signer and turn the whitelist sale on, which is off; only the owner can call them.
- The signer at the block is [0xe3d1…8cec](https://etherscan.io/address/0xe3d168493a3701ddf5c7190527e312b190578cec), an account without code.

## Reviewer notes

### Mechanism

_isSignedByAlphaSigner (contracts/AlphaHQ.sol, line 131) recovers a signer on line 132 and tests it on line 132 against the signer it keeps in storage (ALPHA_SIGNER() returns 0xe3d168493a3701ddf5c7190527e312b190578cec). Neither isValidSignature selector is in the code, so that account is never asked. setAlphaHQSigner (contracts/AlphaHQ.sol, line 77) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: WHITELIST_SALE_ACTIVE() is false, so whitelistMintToken, the signed entry, reverts at line 112. The owner, an account without code that has sent transactions, can turn it on with toggleWhitelistSale (line 171); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
