---
id: jalb-6a00a098-rotate-signer-before-migrating
format: 2
title: 'JALB: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Minting is not active at the block. If the owner, a pauser, reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a00a098ad210801138a640fab9c8f6b8721c42d'
  name: JALB
  code: verified
  code_url: https://etherscan.io/address/0x6a00a098ad210801138a640fab9c8f6b8721c42d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd43e6164092f1fcc6953bcc2684847cdda8bb3ce'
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
  source: '0x6a00a098ad210801138a640fab9c8f6b8721c42d'
  file: contracts/ERC721JM.sol
  line: 209
  has: address ecdsa_rec = ECDSA.recover(
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6a00a098ad210801138a640fab9c8f6b8721c42d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6a00a098ad210801138a640fab9c8f6b8721c42d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x6a00a098ad210801138a640fab9c8f6b8721c42d'
  file: contracts/ERC721JM.sol
  line: 213
  has: 'return (ecdsa_rec == _signer) ? true : false;'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x6a00a098ad210801138a640fab9c8f6b8721c42d'
  file: contracts/ERC721JM.sol
  line: 254
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x6a00a098ad210801138a640fab9c8f6b8721c42d'
  file: 'ERC721JM.sol'
  line: 163
  has: 'if(!isActive) revert MintingNotStarted();'
  says: 'mintToken reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x6a00a098ad210801138a640fab9c8f6b8721c42d'
  fn: 'isActive()(bool)'
  is: false
  says: 'isActive at the block: mintToken is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x6a00a098ad210801138a640fab9c8f6b8721c42d'
  file: 'ERC721JM.sol'
  lines: [260, 261]
  has: 'function setActive(bool _isActive) external onlyRole(PAUSER_ROLE) { isActive = _isActive;'
  says: 'the owner, a pauser, can turn it on with setActive'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x6a00a098ad210801138a640fab9c8f6b8721c42d'
  fn: 'owner()(address)'
  is: '0xd43e6164092f1fcc6953bcc2684847cdda8bb3ce'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
- id: shut-active-sim
  call: '0x6a00a098ad210801138a640fab9c8f6b8721c42d'
  data: '0xacec338a0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xd43e6164092f1fcc6953bcc2684847cdda8bb3ce'
  is: '0x'
  says: 'setActive(true) succeeds from the owner'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifySignature (ERC721JM.sol:209-213) checks ECDSA against stored _signer (slot 0xf = live EOA 0xd43e\u2026), no 1271; setSigner is callable by that same EOA, sole DEFAULT_ADMIN_ROLE holder."
  claims: "5c84c5e6ddd895bb884f63f42227b78d5658e87b54e0b404a20fac046fd53ef8"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintToken is shut at the block (isActive() read; ERC721JM.sol:163); the owner, a pauser, can reopen it with setActive (line 260); recovery against the signer, no 1271 selector."
  claims: "2841ce74d0bcaeed6a1ceaaeee2973a14c9f17dc2f937dfbe06c2b81e8fb0bc5"
related: []
---

## What happens

JALB's mintToken checks the stored signer's ECDSA signature, and at the block mintToken is shut: minting is not active. The owner, a pauser, can turn it on; then a signer that takes real code breaks mintToken. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x6a00a098ad210801138a640fab9c8f6b8721c42d#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x6a00a098ad210801138a640fab9c8f6b8721c42d#code) changes the signer; only a role holder can call it.
- At the block minting is not active; the owner, a pauser, can turn it on with [setActive](https://etherscan.io/address/0x6a00a098ad210801138a640fab9c8f6b8721c42d#code).

## Reviewer notes

### Mechanism

_verifySignature (contracts/ERC721JM.sol, line 202) recovers a signer on line 209 and tests it on line 213 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/ERC721JM.sol, line 254) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isActive() is false, so the _requireMint modifier reverts at line 163. The owner, an account without code that has sent transactions and holds the pauser role, can turn it on with setActive (line 260): an eth_call from it succeeds. The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
