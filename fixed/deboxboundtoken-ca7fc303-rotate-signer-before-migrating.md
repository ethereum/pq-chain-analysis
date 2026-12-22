---
id: deboxboundtoken-ca7fc303-rotate-signer-before-migrating
format: 2
title: 'DeBoxBoundToken: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xca7fc30383176cb1815bdd3b8e5710c7d834d08d'
  name: DeBoxBoundToken
  code: verified
  code_url: https://etherscan.io/address/0xca7fc30383176cb1815bdd3b8e5710c7d834d08d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdf49493bfc9f6038556057f86dfba5ca83ee233e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignOwner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xca7fc30383176cb1815bdd3b8e5710c7d834d08d'
  file: guardians/debox_bound_token_v2.sol
  line: 68
  has: require(ECDSA.recover(message, signature) == _signOwner, "The signature is invalid");
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xca7fc30383176cb1815bdd3b8e5710c7d834d08d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xca7fc30383176cb1815bdd3b8e5710c7d834d08d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xca7fc30383176cb1815bdd3b8e5710c7d834d08d'
  file: guardians/debox_bound_token_v2.sol
  line: 42
  has: function setSignOwner
  says: setSignOwner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xca7fc30383176cb1815bdd3b8e5710c7d834d08d'
  fn: _signOwner()(address)
  is: '0xa6146598e4d58a1ca49f98591f3a528fd4c695f9'
  says: The signer it keeps in storage is 0xa6146598e4d58a1ca49f98591f3a528fd4c695f9 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa6146598e4d58a1ca49f98591f3a528fd4c695f9'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint (line 68) checks ECDSA.recover against the stored _signOwner with no 1271 path; setSignOwner (line 42) is onlyOwner; the signer 0xa614\u202695f9 has no code and the owner is a live EOA."
  claims: "8617468ec92f70d14b50f0d40566b3d95cb6c6b3f405fc5c69927de2fcea24df"
related: []
---

## What happens

DeBoxBoundToken accepts a call to mint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignOwner changes the signer.

## Evidence

- [mint](https://etherscan.io/address/0xca7fc30383176cb1815bdd3b8e5710c7d834d08d#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignOwner](https://etherscan.io/address/0xca7fc30383176cb1815bdd3b8e5710c7d834d08d#code) changes the signer; only the owner can call it.
- The signer at the block is [0xa614…95f9](https://etherscan.io/address/0xa6146598e4d58a1ca49f98591f3a528fd4c695f9), an account without code.

## Reviewer notes

### Mechanism

mint (guardians/debox_bound_token_v2.sol, line 66) recovers a signer on line 68 and tests it on line 68 against the signer it keeps in storage (_signOwner() returns 0xa6146598e4d58a1ca49f98591f3a528fd4c695f9). Neither isValidSignature selector is in the code, so that account is never asked. setSignOwner (guardians/debox_bound_token_v2.sol, line 42) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
