---
id: alphiewhales-417737d4-rotate-signer-before-migrating
format: 2
title: 'AlphieWhales: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The pre-mint is off. If the owner turns it on, a signer with real code breaks pre-mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x417737d49a175d62625154262d8569d3890425ae'
  name: AlphieWhales
  code: verified
  code_url: https://etherscan.io/address/0x417737d49a175d62625154262d8569d3890425ae#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7303bd4da70a2dbd6d5e99e1ea86ca6b21e5bc4e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 110
impact: liveness
action: Replace the signer with setValidator before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x417737d49a175d62625154262d8569d3890425ae'
  file: contracts/NFT.sol
  line: 252
  has: return validator == ECDSA.recover(digest, signature);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x417737d49a175d62625154262d8569d3890425ae'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x417737d49a175d62625154262d8569d3890425ae'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x417737d49a175d62625154262d8569d3890425ae'
  file: contracts/NFT.sol
  line: 89
  has: function setValidator
  says: setValidator changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x417737d49a175d62625154262d8569d3890425ae'
  fn: validator()(address)
  is: '0x7303bd4da70a2dbd6d5e99e1ea86ca6b21e5bc4e'
  says: The signer it keeps in storage is 0x7303bd4da70a2dbd6d5e99e1ea86ca6b21e5bc4e at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x7303bd4da70a2dbd6d5e99e1ea86ca6b21e5bc4e'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x417737d49a175d62625154262d8569d3890425ae'
  file: 'contracts/NFT.sol'
  line: 260
  has: 'require(preMintActive, "Must be active to mint");'
  says: mintPre, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x417737d49a175d62625154262d8569d3890425ae'
  fn: 'preMintActive()(bool)'
  is: false
  says: At the block preMintActive() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x417737d49a175d62625154262d8569d3890425ae'
  file: 'contracts/NFT.sol'
  lines:
  - 200
  - 201
  has: 'function togglePreMintActive() public onlyOwner {'
  says: The owner can turn it on with togglePreMintActive
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x417737d49a175d62625154262d8569d3890425ae'
  fn: 'owner()(address)'
  is: '0x7303bd4da70a2dbd6d5e99e1ea86ca6b21e5bc4e'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(preMintActive, \"Must be active to mint\");') that fails at the block ( fn: 'preMintActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function togglePreMintActive() public onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "30635111b099fb4ad0cacfae8f3532ece661eee53342c34b280383ac8b3c1773"
related: []
---

## What happens

AlphieWhales checks the signer's ECDSA signature for pre-mints, but the pre-mint is off. The owner can turn it on; then a signer that takes real code breaks pre-mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verify](https://etherscan.io/address/0x417737d49a175d62625154262d8569d3890425ae#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setValidator and togglePreMintActive](https://etherscan.io/address/0x417737d49a175d62625154262d8569d3890425ae#code) change the signer and turn the pre-mint on, which is off; only the owner can call them.
- The signer at the block is [0x7303…bc4e](https://etherscan.io/address/0x7303bd4da70a2dbd6d5e99e1ea86ca6b21e5bc4e), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/NFT.sol, line 249) recovers a signer on line 252 and tests it on line 252 against the signer it keeps in storage (validator() returns 0x7303bd4da70a2dbd6d5e99e1ea86ca6b21e5bc4e). Neither isValidSignature selector is in the code, so that account is never asked. setValidator (contracts/NFT.sol, line 89) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: preMintActive() is false, so mintPre, the signed entry, reverts at line 260. The owner, an account without code that has sent transactions, can turn it on with togglePreMintActive (line 200); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
