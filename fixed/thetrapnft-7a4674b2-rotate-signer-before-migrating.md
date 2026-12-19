---
id: thetrapnft-7a4674b2-rotate-signer-before-migrating
format: 2
title: 'TheTrapNFT: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Both mint switches are off. If an admin turns one on, a signer with real code breaks mint; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a4674b24a649e85e4d031034c33169185f9d3cb'
  name: TheTrapNFT
  code: verified
  code_url: https://etherscan.io/address/0x81cca9eda3e52ca6a4cdb90ee1292abbefdd8f2a#code
  proxy_of: '0x81cca9eda3e52ca6a4cdb90ee1292abbefdd8f2a'
  copies: 2
  family: 2ca19efa524b90a06495e723b7bbdbc8
  upgradeable: 'yes'
  admin: '0x026a2db8214ca74ea8e3b535a31315dca6cc03c9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x81cca9eda3e52ca6a4cdb90ee1292abbefdd8f2a'
  file: contracts/TheTrapNFT.sol
  line: 196
  has: address signer = _verify(lzdatas);
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x81cca9eda3e52ca6a4cdb90ee1292abbefdd8f2a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x81cca9eda3e52ca6a4cdb90ee1292abbefdd8f2a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x81cca9eda3e52ca6a4cdb90ee1292abbefdd8f2a'
  file: contracts/TheTrapNFT.sol
  line: 199
  has: hasRole(MINTER_ROLE, signer),
  says: the recovered address must be a holder of its signing role
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x81cca9eda3e52ca6a4cdb90ee1292abbefdd8f2a'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x42e7f0bca0bf3e0742bb44949b762b2d8a19e947'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: dormant-condition
  source: '0x81cca9eda3e52ca6a4cdb90ee1292abbefdd8f2a'
  file: contracts/TheTrapNFT.sol
  line: 209
  has: 'publicMintEnable || whiteListMintEnable,'
  says: 'mint requires publicMintEnable or whiteListMintEnable'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: dormant-state-1
  call: '0x7a4674b24a649e85e4d031034c33169185f9d3cb'
  fn: 'publicMintEnable()(bool)'
  is: false
  says: 'publicMintEnable is off at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-state-2
  call: '0x7a4674b24a649e85e4d031034c33169185f9d3cb'
  fn: 'whiteListMintEnable()(bool)'
  is: false
  says: 'whiteListMintEnable is off at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-setter
  source: '0x81cca9eda3e52ca6a4cdb90ee1292abbefdd8f2a'
  file: contracts/TheTrapNFT.sol
  line: 106
  has: 'function setPublicMintEnable(bool _isEnable)'
  says: 'setPublicMintEnable reopens it; only a DEFAULT_ADMIN_ROLE holder can call it'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: dormant-admin
  call: '0x7a4674b24a649e85e4d031034c33169185f9d3cb'
  fn: 'hasRole(bytes32,address)(bool)'
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x42e7f0bca0bf3e0742bb44949b762b2d8a19e947'
  is: true
  says: '0x42e7…e947 holds DEFAULT_ADMIN_ROLE, so it can turn either switch on'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: dormant-owner-code
  code: '0x42e7f0bca0bf3e0742bb44949b762b2d8a19e947'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: dormant-owner-nonce
  nonce: '0x42e7f0bca0bf3e0742bb44949b762b2d8a19e947'
  min: 1
  says: 'The owner has sent transactions, so its key can still call setPublicMintEnable'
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
  note: "tools/verify_card.py, another model, from --prepare: mint needs publicMintEnable or whiteListMintEnable (both false); admin 0x42e7 can enable them and grantRole MINTER_ROLE; no 1271"
  claims: "dc7fff1f68c213a00390f007e83e890bdb1a18c0c81f577d6f4fb017280a0e29"
related: []
---

## What happens

TheTrapNFT's mint is dormant: both its public and whitelist switches are off. An admin can turn one on; then mints need an ECDSA signature from a signing-role holder, and fail if that signer takes real code. EIP-7702 delegations still work. An admin can grant the role to a new signer first.

## Evidence

- [mint](https://etherscan.io/address/0x81cca9eda3e52ca6a4cdb90ee1292abbefdd8f2a#code) requires publicMintEnable or whiteListMintEnable, and an ECDSA signature from a signing-role holder.
- [setPublicMintEnable](https://etherscan.io/address/0x81cca9eda3e52ca6a4cdb90ee1292abbefdd8f2a#code) and setWhiteListMintEnable turn the switches on; only a DEFAULT_ADMIN_ROLE holder can call them.
- Both switches are off at the block; [0x42e7…e947](https://etherscan.io/address/0x42e7f0bca0bf3e0742bb44949b762b2d8a19e947), an account without code that has sent transactions, holds DEFAULT_ADMIN_ROLE.

## Reviewer notes

### Mechanism

mint (contracts/TheTrapNFT.sol, line 191) recovers a signer on line 196 and tests it on line 199 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: publicMintEnable and whiteListMintEnable are both off and mint (line 209) needs one. 0x42e7…e947 holds DEFAULT_ADMIN_ROLE, has no code and has sent transactions; it can call setPublicMintEnable (line 106). Other role holders were not listed; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states both mint switches off and how it reopens; migration notice and rating stand.
