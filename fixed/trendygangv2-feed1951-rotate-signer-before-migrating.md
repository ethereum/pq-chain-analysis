---
id: trendygangv2-feed1951-rotate-signer-before-migrating
format: 2
title: 'TrendyGangV2: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract is paused. If the owner unpauses it, a signer with real code breaks claimBySig; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfeed1951972b52ee7a72dc7efa4ee3394abdb4ee'
  name: TrendyGangV2
  code: verified
  code_url: https://etherscan.io/address/0xfeed1951972b52ee7a72dc7efa4ee3394abdb4ee#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf41179f42bf9da35bca7f73439b0da950e26c33a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace the signer with setAuthSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfeed1951972b52ee7a72dc7efa4ee3394abdb4ee'
  file: contracts/TrendyGangV2.sol
  line: 179
  has: require(recoverSigner(hashes, sig) == authSigner, "Invalid sig");
  says: claimBySig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfeed1951972b52ee7a72dc7efa4ee3394abdb4ee'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfeed1951972b52ee7a72dc7efa4ee3394abdb4ee'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xfeed1951972b52ee7a72dc7efa4ee3394abdb4ee'
  file: contracts/TrendyGangV2.sol
  line: 75
  has: function setAuthSigner
  says: setAuthSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xfeed1951972b52ee7a72dc7efa4ee3394abdb4ee'
  fn: authSigner()(address)
  is: '0x6aa95a84e7a45ec09893a6f985b30b832cd1e9f5'
  says: The signer it keeps in storage is 0x6aa95a84e7a45ec09893a6f985b30b832cd1e9f5 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x6aa95a84e7a45ec09893a6f985b30b832cd1e9f5'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: dormant-condition
  source: '0xfeed1951972b52ee7a72dc7efa4ee3394abdb4ee'
  file: contracts/TrendyGangV2.sol
  line: 167
  has: 'require(!paused, "Contract is paused");'
  says: 'claimBySig requires the contract unpaused, before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: dormant-state-1
  call: '0xfeed1951972b52ee7a72dc7efa4ee3394abdb4ee'
  fn: 'paused()(bool)'
  is: true
  says: 'The contract is paused at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-setter
  source: '0xfeed1951972b52ee7a72dc7efa4ee3394abdb4ee'
  file: contracts/TrendyGangV2.sol
  line: 252
  has: 'function setPaused(bool _state) public onlyOwner {'
  says: 'setPaused reopens it; only the owner can call it'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: dormant-owner
  call: '0xfeed1951972b52ee7a72dc7efa4ee3394abdb4ee'
  fn: 'owner()(address)'
  is: '0xf41179f42bf9da35bca7f73439b0da950e26c33a'
  says: 'The owner can call setPaused and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: dormant-owner-code
  code: '0xf41179f42bf9da35bca7f73439b0da950e26c33a'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: dormant-owner-nonce
  nonce: '0xf41179f42bf9da35bca7f73439b0da950e26c33a'
  min: 1
  says: 'The owner has sent transactions, so its key can still call setPaused'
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
  note: "tools/verify_card.py, another model, from --prepare: claimBySig needs !paused (paused true); owner's setPaused reopens, setAuthSigner rotates; signer has no code; no 1271"
  claims: "f5c7f7efd0ef7ddc7179d91a2d9d0e0bc917aa72080e523e02d2bc1566d90a22"
related: []
---

## What happens

TrendyGangV2's claimBySig is dormant: the contract is paused. The owner can unpause it with setPaused; then claims need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [claimBySig](https://etherscan.io/address/0xfeed1951972b52ee7a72dc7efa4ee3394abdb4ee#code) requires the contract unpaused, then checks an ECDSA signature against the stored signer.
- [setPaused](https://etherscan.io/address/0xfeed1951972b52ee7a72dc7efa4ee3394abdb4ee#code) unpauses it; only the owner can call it.
- The contract is paused at the block; the owner is [0xf411…c33a](https://etherscan.io/address/0xf41179f42bf9da35bca7f73439b0da950e26c33a), an account without code that has sent transactions.

## Reviewer notes

### Mechanism

claimBySig (contracts/TrendyGangV2.sol, line 162) recovers a signer on line 179 and tests it on line 179 against the signer it keeps in storage (authSigner() returns 0x6aa95a84e7a45ec09893a6f985b30b832cd1e9f5). Neither isValidSignature selector is in the code, so that account is never asked. setAuthSigner (contracts/TrendyGangV2.sol, line 75) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused is true at the block and claimBySig (line 167) requires it false. The owner, an account without code that has sent transactions, can unpause with setPaused (line 252); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the pause and how it reopens; migration notice and rating stand.
