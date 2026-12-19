---
id: ragerscity-c32a8a85-rotate-signer-before-migrating
format: 2
title: 'RagersCity: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'MintFree is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc32a8a85c9004c8966821977d1e0ef459e02e5a3'
  name: RagersCity
  code: verified
  code_url: https://etherscan.io/address/0xc32a8a85c9004c8966821977d1e0ef459e02e5a3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1856e74649017ee8f2cba4217a8a6e8adcd901e4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setWhitelistSigningAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc32a8a85c9004c8966821977d1e0ef459e02e5a3'
  file: ragers-contracts/contracts/extensions/SignatureMint.sol
  line: 90
  has: address recoveredAddress = digest.recover(signature);
  says: isFree recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc32a8a85c9004c8966821977d1e0ef459e02e5a3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc32a8a85c9004c8966821977d1e0ef459e02e5a3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xc32a8a85c9004c8966821977d1e0ef459e02e5a3'
  file: ragers-contracts/contracts/extensions/SignatureMint.sol
  line: 91
  has: return recoveredAddress == whitelistSigningKey;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc32a8a85c9004c8966821977d1e0ef459e02e5a3'
  file: ragers-contracts/contracts/extensions/SignatureMint.sol
  line: 48
  has: function setWhitelistSigningAddress
  says: setWhitelistSigningAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xc32a8a85c9004c8966821977d1e0ef459e02e5a3'
  file: 'RagersCity.sol'
  line: 116
  has: 'require(!whitelistOnly, "The sale is reserved for the whitelist!");'
  says: 'mintFree reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xc32a8a85c9004c8966821977d1e0ef459e02e5a3'
  fn: 'whitelistOnly()(bool)'
  is: true
  says: 'whitelistOnly at the block: mintFree is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0xc32a8a85c9004c8966821977d1e0ef459e02e5a3'
  file: 'RagersCity.sol'
  lines: [204, 205]
  has: 'function setWhitelistOnly(bool _whitelistOnly) external override onlyOwner { whitelistOnly = _whitelistOnly;'
  says: 'the owner can turn it off with setWhitelistOnly'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0xc32a8a85c9004c8966821977d1e0ef459e02e5a3'
  fn: 'owner()(address)'
  is: '0x1856e74649017ee8f2cba4217a8a6e8adcd901e4'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isFree recovers with ECDSA (SignatureMint.sol:90), compares to the stored whitelistSigningKey (:91), has no 1271 selector; owner-only setWhitelistSigningAddress (:48) replaces the key"
  claims: "d0ab0b9eeceb16ffb189782e7a8961ddf525beaea3e9740bb059723454710df8"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintFree is shut at the block (whitelistOnly() read; RagersCity.sol:116); the owner can reopen it with setWhitelistOnly (line 204); recovery against the signer, no 1271 selector."
  claims: "1ec73a812fb94cc539418907468a11f35eb5cf03bd82373d80b8995fb592bc60"
related: []
---

## What happens

RagersCity's mintFree checks the stored signer's ECDSA signature, and at the block mintFree is shut: whitelistOnly is on. The owner can turn it off; then a signer that takes real code breaks mintFree. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [isFree](https://etherscan.io/address/0xc32a8a85c9004c8966821977d1e0ef459e02e5a3#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setWhitelistSigningAddress](https://etherscan.io/address/0xc32a8a85c9004c8966821977d1e0ef459e02e5a3#code) changes the signer; only the owner can call it.
- At the block whitelistOnly is on; the owner can turn it off with [setWhitelistOnly](https://etherscan.io/address/0xc32a8a85c9004c8966821977d1e0ef459e02e5a3#code).

## Reviewer notes

### Mechanism

isFree (ragers-contracts/contracts/extensions/SignatureMint.sol, line 74) recovers a signer on line 90 and tests it on line 91 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setWhitelistSigningAddress (ragers-contracts/contracts/extensions/SignatureMint.sol, line 48) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: whitelistOnly() is true at the block, so mintFree reverts (line 116). The owner, an account without code that has sent transactions, can turn it off with setWhitelistOnly (line 204); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
