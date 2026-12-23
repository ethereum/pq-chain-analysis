---
id: proofofethereum-d3e3912c-rotate-signer-before-migrating
format: 2
title: 'ProofOfEthereum: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract is paused at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd3e3912cb7df9482d0e4eabdbafe843a35d9fee0'
  name: ProofOfEthereum
  code: verified
  code_url: https://etherscan.io/address/0xd3e3912cb7df9482d0e4eabdbafe843a35d9fee0#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb73578ab7c6516bdd021f2b03b8407fe1cd03265'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 86
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd3e3912cb7df9482d0e4eabdbafe843a35d9fee0'
  file: contracts/ProofOfEthereum.sol
  line: 136
  has: signer == ECDSA.recover(digest, voucher.signature),
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd3e3912cb7df9482d0e4eabdbafe843a35d9fee0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd3e3912cb7df9482d0e4eabdbafe843a35d9fee0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xd3e3912cb7df9482d0e4eabdbafe843a35d9fee0'
  file: contracts/ProofOfEthereum.sol
  line: 125
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd3e3912cb7df9482d0e4eabdbafe843a35d9fee0'
  fn: signer()(address)
  is: '0xf7bbff6839913758b769dab742a68ebcff49c393'
  says: The signer it keeps in storage is 0xf7bbff6839913758b769dab742a68ebcff49c393 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xf7bbff6839913758b769dab742a68ebcff49c393'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xd3e3912cb7df9482d0e4eabdbafe843a35d9fee0'
  file: 'ProofOfEthereum.sol'
  line: 115
  has: 'require(!paused, "The mint has been paused!");'
  says: 'publicMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xd3e3912cb7df9482d0e4eabdbafe843a35d9fee0'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: publicMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xd3e3912cb7df9482d0e4eabdbafe843a35d9fee0'
  file: 'ProofOfEthereum.sol'
  lines: [223, 224]
  has: 'function setPaused(bool _state) public onlyOwner { paused = _state;'
  says: 'the owner can unpause it with setPaused'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xd3e3912cb7df9482d0e4eabdbafe843a35d9fee0'
  fn: 'owner()(address)'
  is: '0xb73578ab7c6516bdd021f2b03b8407fe1cd03265'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: publicMint is shut at the block (paused() read; ProofOfEthereum.sol:115); the owner can reopen it with setPaused (line 223); recovery against the signer, no 1271 selector."
  claims: "5227bac83d34017f57b699033319f394379da89c3e26c0c79773130de87b2c30"
related: []
---

## What happens

ProofOfEthereum's publicMint checks the stored signer's ECDSA signature, and at the block publicMint is shut: the contract is paused. The owner can unpause it; then a signer that takes real code breaks publicMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xd3e3912cb7df9482d0e4eabdbafe843a35d9fee0#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setPaused](https://etherscan.io/address/0xd3e3912cb7df9482d0e4eabdbafe843a35d9fee0#code) change the signer and reopen publicMint, which is shut at the block.
- The signer at the block is [0xf7bb…c393](https://etherscan.io/address/0xf7bbff6839913758b769dab742a68ebcff49c393), an account without code.

## Reviewer notes

### Mechanism

_verifySignature (contracts/ProofOfEthereum.sol, line 129) recovers a signer on line 136 and tests it on line 136 against the signer it keeps in storage (signer() returns 0xf7bbff6839913758b769dab742a68ebcff49c393). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/ProofOfEthereum.sol, line 125) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true at the block, so publicMint reverts (line 115). The owner, an account without code that has sent transactions, can unpause it with setPaused (line 223); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
