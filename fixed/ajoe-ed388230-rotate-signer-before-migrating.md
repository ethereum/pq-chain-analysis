---
id: ajoe-ed388230-rotate-signer-before-migrating
format: 2
title: 'ajoe: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sale is finished. If the owner reopens the whitelist sale, a signer with real code breaks whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed3882307454569395ebfa5d96c579f64a2f0b88'
  name: ajoe
  code: verified
  code_url: https://etherscan.io/address/0xed3882307454569395ebfa5d96c579f64a2f0b88#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfd082ab802849980e4a07297ad7ef0e2a94a0a53'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xed3882307454569395ebfa5d96c579f64a2f0b88'
  file: ajoe.sol
  line: 2277
  has: return (_recover(hash, signature) == signer);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xed3882307454569395ebfa5d96c579f64a2f0b88'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xed3882307454569395ebfa5d96c579f64a2f0b88'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xed3882307454569395ebfa5d96c579f64a2f0b88'
  file: ajoe.sol
  line: 2385
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xed3882307454569395ebfa5d96c579f64a2f0b88'
  fn: signer()(address)
  is: '0x85c08833984550477ca85045556d74a3d82c4484'
  says: The signer it keeps in storage is 0x85c08833984550477ca85045556d74a3d82c4484 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x85c08833984550477ca85045556d74a3d82c4484'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: sale-condition
  source: '0xed3882307454569395ebfa5d96c579f64a2f0b88'
  file: 'ajoe.sol'
  line: 2312
  has: 'require(status == Status.WhitelistSale, "WhitelistSale is not active.");'
  says: whitelistMint, the only caller of _verify, runs only in the whitelist sale stage
  for:
  - what
  - justification
  - notes
- id: sale-flag
  call: '0xed3882307454569395ebfa5d96c579f64a2f0b88'
  fn: 'status()(uint8)'
  is: 3
  says: The sale stage is Finished at the block, so signed whitelist mints revert
  for:
  - what
  - evidence-2
  - notes
- id: sale-setter
  source: '0xed3882307454569395ebfa5d96c579f64a2f0b88'
  file: 'ajoe.sol'
  lines:
  - 2376
  - 2377
  has: 'function setStatus(Status _status) external onlyOwner {'
  says: The owner can set the sale stage back to the whitelist sale
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xed3882307454569395ebfa5d96c579f64a2f0b88'
  fn: 'owner()(address)'
  is: '0xfd082ab802849980e4a07297ad7ef0e2a94a0a53'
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
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint, the only caller of _verify, recovers with ECDSA against the stored signer and requires the WhitelistSale stage (line 2312); status() is 3, Finished; the owner can set it back with setStatus (line 2376). Every claim is backed."
  claims: "f8b7bfc7eb9704cad0b67eafce69a99a2946654932ba250808c3797d1d1008aa"
related: []
---

## What happens

ajoe checks the stored signer's ECDSA signature for whitelist mints, but the sale is finished. The owner can reopen the whitelist sale; then a signer that takes real code breaks those mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verify](https://etherscan.io/address/0xed3882307454569395ebfa5d96c579f64a2f0b88#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setStatus](https://etherscan.io/address/0xed3882307454569395ebfa5d96c579f64a2f0b88#code) change the signer and reopen the whitelist sale, which is finished; only the owner can call them.
- The signer at the block is [0x85c0…4484](https://etherscan.io/address/0x85c08833984550477ca85045556d74a3d82c4484), an account without code.

## Reviewer notes

### Mechanism

_verify (ajoe.sol, line 2272) recovers a signer on line 2277 and tests it on line 2277 against the signer it keeps in storage (signer() returns 0x85c08833984550477ca85045556d74a3d82c4484). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (ajoe.sol, line 2385) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: status() is 3 (Finished), so whitelistMint, the only caller of _verify (line 2314), reverts at line 2312. The owner, an account without code that has sent transactions, can set the stage back with setStatus (line 2376); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
