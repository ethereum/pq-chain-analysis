---
id: vanscollection-e64a3314-rotate-signer-before-migrating
format: 2
title: 'VansCollection: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The sale has ended. If the owner sets it live again, a signer with real code stops mints; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe64a3314d1dc2fee6f446b70aae08cca1cb8e5e8'
  name: VansCollection
  code: verified
  code_url: https://etherscan.io/address/0xe64a3314d1dc2fee6f446b70aae08cca1cb8e5e8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1d10703cf5f189d6f57b1e80d50c69a13a48997c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 229
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe64a3314d1dc2fee6f446b70aae08cca1cb8e5e8'
  file: contracts/DippiesVans.sol
  line: 56
  has: 'require(ECDSA.recover(keccak256(abi.encodePacked(msg.sender, quantity, nonce)), signature) == _signer, "Vans: '
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe64a3314d1dc2fee6f446b70aae08cca1cb8e5e8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe64a3314d1dc2fee6f446b70aae08cca1cb8e5e8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe64a3314d1dc2fee6f446b70aae08cca1cb8e5e8'
  file: contracts/DippiesVans.sol
  line: 113
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x9c68eb5a83af5c3e483ed9d2f928c8c77e60b8ae'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard
  source: '0xe64a3314d1dc2fee6f446b70aae08cca1cb8e5e8'
  file: 'contracts/DippiesVans.sol'
  line: 54
  has: 'require(state == Status.LIVE || state == Status.PRESALE, "Vans: Mint Not Active");'
  says: 'mint needs the state LIVE or PRESALE before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: state-1
  call: '0xe64a3314d1dc2fee6f446b70aae08cca1cb8e5e8'
  fn: 'state()(uint8)'
  is: '4'
  says: 'state is 4, ENDED, at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: reopen-setter
  source: '0xe64a3314d1dc2fee6f446b70aae08cca1cb8e5e8'
  file: 'contracts/DippiesVans.sol'
  line: 117
  has: 'function setState(Status _state) external onlyOwner {'
  says: 'The owner can set any state'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: party
  call: '0xe64a3314d1dc2fee6f446b70aae08cca1cb8e5e8'
  fn: 'owner()(address)'
  is: '0x1d10703cf5f189d6f57b1e80d50c69a13a48997c'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: party-code
  code: '0x1d10703cf5f189d6f57b1e80d50c69a13a48997c'
  is: empty
  says: 'The account has no code'
  for:
  - evidence-3
  - notes
- id: party-nonce
  nonce: '0x1d10703cf5f189d6f57b1e80d50c69a13a48997c'
  min: 1
  says: 'The account''s transaction count at the block'
  for:
  - notes
- id: enum
  source: '0xe64a3314d1dc2fee6f446b70aae08cca1cb8e5e8'
  file: 'contracts/DippiesVans.sol'
  line: 32
  has: 'ENDED'
  says: 'Status 4 is ENDED (NOT_LIVE, PRESALE, LIVE, CLAIM, ENDED)'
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
  note: "tools/verify_card.py, another model, from --prepare: All checks hold: mint needs LIVE/PRESALE, state ENDED; owner without code can setState and setSigner (DippiesVans.sol:113)"
  claims: "e611c6925503d696cb22b9df332e54aed7fccb1ab7ca4b4526be2725b863f8d2"
related: []
---

## What happens

VansCollection's mint is dormant: the sale state is ENDED. The owner can set it to PRESALE or LIVE; then mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mint](https://etherscan.io/address/0xe64a3314d1dc2fee6f446b70aae08cca1cb8e5e8#code) needs the state LIVE or PRESALE, then checks an ECDSA signature against the stored signer.
- [setState and setSigner](https://etherscan.io/address/0xe64a3314d1dc2fee6f446b70aae08cca1cb8e5e8#code) reopen the sale and replace the signer; only the owner can call them.
- The state is ENDED; the owner is [0x1d10…997c](https://etherscan.io/address/0x1d10703cf5f189d6f57b1e80d50c69a13a48997c), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/DippiesVans.sol, line 53) recovers a signer on line 56 and tests it on line 56 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/DippiesVans.sol, line 113) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: state is 4 (ENDED) and mint (line 54) needs LIVE or PRESALE. The owner, an account without code that has sent a transaction, can set it with setState (line 117); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the ENDED sale state and the owner's setState that reopens it; migration notice and rating stand.
