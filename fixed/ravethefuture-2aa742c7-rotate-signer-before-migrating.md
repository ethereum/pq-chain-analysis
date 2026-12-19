---
id: ravethefuture-2aa742c7-rotate-signer-before-migrating
format: 2
title: 'RaveTheFuture: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'MintPresale is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2aa742c7f49614214605f2b83e033e695e8b524d'
  name: RaveTheFuture
  code: verified
  code_url: https://etherscan.io/address/0x2aa742c7f49614214605f2b83e033e695e8b524d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe92534f7363bc060f279b52d37c766f4b8467f5f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignatureVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2aa742c7f49614214605f2b83e033e695e8b524d'
  file: RaveTheFuture.sol
  line: 1608
  has: return messageHash.recover(_signature) == _signatureVerifier;
  says: isUserWhitelisted recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2aa742c7f49614214605f2b83e033e695e8b524d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2aa742c7f49614214605f2b83e033e695e8b524d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x2aa742c7f49614214605f2b83e033e695e8b524d'
  file: RaveTheFuture.sol
  line: 1650
  has: function setSignatureVerifier
  says: setSignatureVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x2aa742c7f49614214605f2b83e033e695e8b524d'
  file: 'RaveTheFuture.sol'
  line: 1579
  has: 'require(isPresale, "Pre Sale Inactive");'
  says: 'mintPresale reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x2aa742c7f49614214605f2b83e033e695e8b524d'
  fn: 'isPresale()(bool)'
  is: false
  says: 'isPresale at the block: mintPresale is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x2aa742c7f49614214605f2b83e033e695e8b524d'
  file: 'RaveTheFuture.sol'
  lines: [1638, 1639]
  has: 'function togglePreSale() external onlyOwner { isPresale = !isPresale;'
  says: 'the owner can turn it on with togglePreSale'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x2aa742c7f49614214605f2b83e033e695e8b524d'
  fn: 'owner()(address)'
  is: '0xe92534f7363bc060f279b52d37c766f4b8467f5f'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isUserWhitelisted (RaveTheFuture.sol:1608) compares the recovered signer to the stored _signatureVerifier with no 1271 path; the onlyOwner setSignatureVerifier (1650) replaces it."
  claims: "053f5cfa1e3364787591c0978bd7a21cac6adc120e4f6944c50ba81f34748b3c"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintPresale is shut at the block (isPresale() read; RaveTheFuture.sol:1579); the owner can reopen it with togglePreSale (line 1638); recovery against the signer, no 1271 selector."
  claims: "c4f1b60f653b5f2e1187c518470735fb2affb419c7b344121e4b9c7cf610b3a1"
related: []
---

## What happens

RaveTheFuture's mintPresale checks the stored signer's ECDSA signature, and at the block mintPresale is shut: isPresale is off. The owner can turn it on; then a signer that takes real code breaks mintPresale. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [isUserWhitelisted](https://etherscan.io/address/0x2aa742c7f49614214605f2b83e033e695e8b524d#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignatureVerifier](https://etherscan.io/address/0x2aa742c7f49614214605f2b83e033e695e8b524d#code) changes the signer; only the owner can call it.
- At the block isPresale is off; the owner can turn it on with [togglePreSale](https://etherscan.io/address/0x2aa742c7f49614214605f2b83e033e695e8b524d#code).

## Reviewer notes

### Mechanism

isUserWhitelisted (RaveTheFuture.sol, line 1606) recovers a signer on line 1608 and tests it on line 1608 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignatureVerifier (RaveTheFuture.sol, line 1650) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isPresale() is false at the block, so mintPresale reverts (line 1579). The owner, an account without code that has sent transactions, can turn it on with togglePreSale (line 1638); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
