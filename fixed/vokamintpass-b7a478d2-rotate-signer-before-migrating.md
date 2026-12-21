---
id: vokamintpass-b7a478d2-rotate-signer-before-migrating
format: 2
title: 'VokaMintPass: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The sale is inactive. If the owner opens the presale, a signer with real code stops it; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7a478d27f83438f1537f7fcb8785e6d5c77d68b'
  name: VokaMintPass
  code: verified
  code_url: https://etherscan.io/address/0xc7b8ecc72c4b68a62d5295e9ed9bd603579c6d90#code
  proxy_of: '0xc7b8ecc72c4b68a62d5295e9ed9bd603579c6d90'
  copies: 2
  family: fc8149b4dc246d337cd30409ac948851
  upgradeable: 'yes'
  admin: '0x69ec576257fa7bb7207cfa509f5146a860828171'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 42
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc7b8ecc72c4b68a62d5295e9ed9bd603579c6d90'
  file: contracts/VokaMintPass.sol
  line: 142
  has: if (hash.toEthSignedMessageHash().recover(signature) != signer)
  says: whitelistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc7b8ecc72c4b68a62d5295e9ed9bd603579c6d90'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc7b8ecc72c4b68a62d5295e9ed9bd603579c6d90'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc7b8ecc72c4b68a62d5295e9ed9bd603579c6d90'
  file: contracts/VokaMintPass.sol
  line: 272
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x53f8e4f7cce272b82d361b907bd8a4f1cb7d2c31'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard
  source: '0xc7b8ecc72c4b68a62d5295e9ed9bd603579c6d90'
  file: 'contracts/VokaMintPass.sol'
  line: 129
  has: 'if (saleStatus != SaleStatus.PRESALE) revert SaleNotStarted();'
  says: 'whitelistMint needs saleStatus PRESALE before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: state-1
  call: '0xb7a478d27f83438f1537f7fcb8785e6d5c77d68b'
  fn: 'saleStatus()(uint8)'
  is: '0'
  says: 'saleStatus is 0, INACTIVE, at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: reopen-setter
  source: '0xc7b8ecc72c4b68a62d5295e9ed9bd603579c6d90'
  file: 'contracts/VokaMintPass.sol'
  line: 288
  has: 'function setSaleStatus(SaleStatus status) external onlyOwner {'
  says: 'The owner can set the sale status'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: party
  call: '0xb7a478d27f83438f1537f7fcb8785e6d5c77d68b'
  fn: 'owner()(address)'
  is: '0x73f2fb43ab84bb04831fe62545d954fd654a5d66'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: party-code
  code: '0x73f2fb43ab84bb04831fe62545d954fd654a5d66'
  is: empty
  says: 'The account has no code'
  for:
  - evidence-3
  - notes
- id: party-nonce
  nonce: '0x73f2fb43ab84bb04831fe62545d954fd654a5d66'
  min: 282
  says: 'The account''s transaction count at the block'
  for:
  - notes
- id: enum
  source: '0xc7b8ecc72c4b68a62d5295e9ed9bd603579c6d90'
  file: 'contracts/VokaMintPass.sol'
  line: 50
  has: 'INACTIVE'
  says: 'SaleStatus 0 is INACTIVE (INACTIVE, PRESALE, PUBLIC)'
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: All checks hold: whitelistMint needs PRESALE (VokaMintPass.sol:129), status INACTIVE; owner without code can setSaleStatus and replace the signer"
  claims: "d716bff0900301e90248d12a22a6a774b89933e8c23e8fe1f20b0f2a4d436c69"
related: []
---

## What happens

VokaMintPass's whitelistMint is dormant: the sale status is INACTIVE. The owner can set it to PRESALE; then mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [whitelistMint](https://etherscan.io/address/0xc7b8ecc72c4b68a62d5295e9ed9bd603579c6d90#code) needs the sale status PRESALE, then checks an ECDSA signature against the stored signer.
- [setSaleStatus and setSigner](https://etherscan.io/address/0xc7b8ecc72c4b68a62d5295e9ed9bd603579c6d90#code) reopen the presale and replace the signer; only the owner can call them.
- The sale status is INACTIVE; the owner is [0x73f2…5d66](https://etherscan.io/address/0x73f2fb43ab84bb04831fe62545d954fd654a5d66), an account without code.

## Reviewer notes

### Mechanism

whitelistMint (contracts/VokaMintPass.sol, line 124) recovers a signer on line 142 and tests it on line 142 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/VokaMintPass.sol, line 272) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleStatus is 0 (INACTIVE) and whitelistMint (line 129) needs PRESALE. The owner, an account without code that has sent transactions, can set it with setSaleStatus (line 288); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the INACTIVE sale status and the owner's setSaleStatus that reopens the presale; migration notice and rating stand.
