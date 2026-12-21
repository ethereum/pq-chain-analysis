---
id: ovr-9ea71b74-fixed-signer
format: 2
title: 'Ovr: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Public mint is off at the block. If the owner turns it on, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ea71b7481310ef9276a680978ea360d514aff1e'
  name: Ovr
  code: verified
  code_url: https://etherscan.io/address/0x9ea71b7481310ef9276a680978ea360d514aff1e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdc9d21267b02efb1343bba2eae7c49e54ecc48b7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 20
impact: liveness
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x9ea71b7481310ef9276a680978ea360d514aff1e'
  file: contracts/Ovr.sol
  line: 171
  has: return ECDSA.recover(digest, sig) == signer;
  says: isAuthorized recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9ea71b7481310ef9276a680978ea360d514aff1e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9ea71b7481310ef9276a680978ea360d514aff1e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x9ea71b7481310ef9276a680978ea360d514aff1e'
  file: contracts/Ovr.sol
  line: 47
  has: signer = _signer;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x49f8bbf2f2576f76f2bdd1a58dc26a4258492188'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x9ea71b7481310ef9276a680978ea360d514aff1e'
  file: 'contracts/Ovr.sol'
  lines: [64, 65]
  has: 'if(mintType == 2) { require(isPublicActive, "PUBLIC_MINT_IS_NOT_YET_ACTIVE");'
  says: 'publicMint reverts unless public mint is active'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x9ea71b7481310ef9276a680978ea360d514aff1e'
  fn: 'isPublicActive()(bool)'
  is: false
  says: 'public mint is off at the block: publicMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x9ea71b7481310ef9276a680978ea360d514aff1e'
  file: 'contracts/Ovr.sol'
  lines: [125, 126]
  has: 'function togglePublicMintStatus() external onlyOwner { isPublicActive = !isPublicActive;'
  says: 'the owner can turn public mint on with togglePublicMintStatus'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x9ea71b7481310ef9276a680978ea360d514aff1e'
  fn: 'owner()(address)'
  is: '0xdc9d21267b02efb1343bba2eae7c49e54ecc48b7'
  says: 'the owner who can call togglePublicMintStatus'
  for: [what, evidence-2, notes]
- id: shut-owner-code
  code: '0xdc9d21267b02efb1343bba2eae7c49e54ecc48b7'
  is: empty
  says: 'the owner is an account without code'
  for: [what, notes]
- id: shut-owner-nonce
  nonce: '0xdc9d21267b02efb1343bba2eae7c49e54ecc48b7'
  min: 24
  says: 'the owner has sent transactions'
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25ac4-782a"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isAuthorized (contracts/Ovr.sol:171) compares with signer, written only in the constructor (line 47) with no setter; isPublicActive is false and owner's togglePublicMintStatus (line 125) reopens it"
  claims: "2ffe5c5fb106f6fe91dc60d18d9a9b1fc496f102972775cde58010af2e402343"
related: []
---

## What happens

Ovr's publicMint checks an ECDSA signature against a signer fixed at deployment, and at the block publicMint is shut: public mint is off. The owner can turn it on; then a signer that takes real code breaks publicMint. EIP-7702 delegations still work. No function replaces the signer.

## Evidence

- [isAuthorized](https://etherscan.io/address/0x9ea71b7481310ef9276a680978ea360d514aff1e#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x9ea71b7481310ef9276a680978ea360d514aff1e#code) and never after. Public mint is off at the block; the owner can turn it on with [togglePublicMintStatus](https://etherscan.io/address/0x9ea71b7481310ef9276a680978ea360d514aff1e#code).
- The address recovered in its latest signature check on record is [0x49f8…2188](https://etherscan.io/address/0x49f8bbf2f2576f76f2bdd1a58dc26a4258492188), an account without code.

## Reviewer notes

### Mechanism

isAuthorized (contracts/Ovr.sol, line 170) recovers a signer on line 171 and tests it on line 171 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. signer is written on line 47 of contracts/Ovr.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isPublicActive() is false at the block, so publicMint reverts (line 65). The owner 0xdc9d…48b7, an account without code that has sent transactions, can turn it on with togglePublicMintStatus (line 125); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#510) states the shut signed path and how it reopens; migration notice and rating stand.
