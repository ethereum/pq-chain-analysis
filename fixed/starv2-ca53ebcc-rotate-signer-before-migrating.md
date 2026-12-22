---
id: starv2-ca53ebcc-rotate-signer-before-migrating
format: 2
title: 'STARv2: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'No signer is set at the block, so claim is shut. If the owner sets one, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xca53ebcc85e18527172d0bb0d059cddc69ea7251'
  name: STARv2
  code: verified
  code_url: https://etherscan.io/address/0xca53ebcc85e18527172d0bb0d059cddc69ea7251#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf2274da17bbdd72bf9619354c5eb7c8b30543d14'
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
  source: '0xca53ebcc85e18527172d0bb0d059cddc69ea7251'
  file: contracts/Blimpie/Signed.sol
  line: 27
  has: return _signer == _recoverSigner( _createHash( data ), signature );
  says: _isAuthorizedSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xca53ebcc85e18527172d0bb0d059cddc69ea7251'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xca53ebcc85e18527172d0bb0d059cddc69ea7251'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xca53ebcc85e18527172d0bb0d059cddc69ea7251'
  file: contracts/Blimpie/Signed.sol
  line: 18
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xca53ebcc85e18527172d0bb0d059cddc69ea7251'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines: [169, 171]
  has: 'address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);'
  says: 'recovery never returns the zero address (recover reverts instead), so a zero signer matches no signature'
  for: [what, justification, notes]
- id: shut-claim
  source: '0xca53ebcc85e18527172d0bb0d059cddc69ea7251'
  file: 'contracts/Asteria/STAR/STARv2.sol'
  line: 47
  has: 'require(_isAuthorizedSigner( claimData, signature ), "ERC20Permit: invalid signature");'
  says: 'claim reverts unless the signature recovers to the stored signer'
  for: [what, justification, notes]
- id: shut-layout
  storage: '0xca53ebcc85e18527172d0bb0d059cddc69ea7251'
  slot: 6
  is: '0x5354415200000000000000000000000000000000000000000000000000000008'
  says: 'slot 6 holds the ERC20 symbol "STAR", so _signer, declared next in Signed, is slot 7'
  for: [evidence-3, notes]
- id: shut-flag
  storage: '0xca53ebcc85e18527172d0bb0d059cddc69ea7251'
  slot: 7
  is: 0
  says: 'the stored signer (_signer, slot 7) is the zero address at the block: claim is shut'
  for: [what, justification, evidence-3, notes]
- id: shut-setter
  source: '0xca53ebcc85e18527172d0bb0d059cddc69ea7251'
  file: 'contracts/Blimpie/Signed.sol'
  lines: [18, 19]
  has: 'function setSigner( address signer ) public onlyOwner{ _signer = signer;'
  says: 'the owner can set a signer with setSigner'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0xca53ebcc85e18527172d0bb0d059cddc69ea7251'
  fn: 'owner()(address)'
  is: '0xf2274da17bbdd72bf9619354c5eb7c8b30543d14'
  says: 'the owner at the block'
  for: [what, evidence-3, notes]
- id: shut-owner-code
  code: '0xf2274da17bbdd72bf9619354c5eb7c8b30543d14'
  is: empty
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
- id: shut-owner-nonce
  nonce: '0xf2274da17bbdd72bf9619354c5eb7c8b30543d14'
  min: 1
  says: 'the owner has sent transactions'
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _isAuthorizedSigner (Signed.sol:27) compares an ECDSA recovery with stored _signer, no 1271 selector is in the code, and setSigner (line 18) can be called by the owner, an account with no code"
  claims: "abebd9077782040306e75dea71abef8ebb4c381c6dc1b6f9a518e0ed4d6bed51"
- who: "fradamt-agent:01a25ac4-782a"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim compares ECDSA recovery with _signer (Signed.sol:27), slot 7 is zero, and setSigner is onlyOwner with owner 0xf227\u20263d14 a codeless account with nonce 16, so the path can reopen"
  claims: "1dcbba0324c87887023ed4f0168ec0f22b2c1985e7b5d74a955c9678dff0807d"
related: []
---

## What happens

STARv2's claim checks an ECDSA signature against the signer it keeps in storage, and at the block claim is shut: no signer is set. The owner can set one with setSigner; then a signer that takes real code breaks claim. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_isAuthorizedSigner](https://etherscan.io/address/0xca53ebcc85e18527172d0bb0d059cddc69ea7251#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xca53ebcc85e18527172d0bb0d059cddc69ea7251#code) changes the signer; only the owner can call it.
- At the block the stored signer is zero, so no signature passes; the owner can set one with [setSigner](https://etherscan.io/address/0xca53ebcc85e18527172d0bb0d059cddc69ea7251#code).

## Reviewer notes

### Mechanism

_isAuthorizedSigner (contracts/Blimpie/Signed.sol, line 26) recovers a signer on line 27 and tests it on line 27 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Blimpie/Signed.sol, line 18) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: _signer (storage slot 7, after the ERC20 name and symbol in slots 5 and 6) is zero at the block, and recover reverts rather than return zero (ECDSA.sol line 170), so claim reverts (STARv2.sol line 47). The owner, an account without code that has sent transactions, can set a signer with setSigner (Signed.sol line 18). No pause or stop flag exists; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#515) states the shut signed path and how it reopens; migration notice and rating stand.
