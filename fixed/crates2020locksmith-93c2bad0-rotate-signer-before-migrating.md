---
id: crates2020locksmith-93c2bad0-rotate-signer-before-migrating
format: 2
title: 'Crates2020Locksmith: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x93c2bad041fa79b4026654667dcb61e9fee04250'
  name: Crates2020Locksmith
  code: verified
  code_url: https://etherscan.io/address/0x93c2bad041fa79b4026654667dcb61e9fee04250#code
  copies: 1
  upgradeable: 'no'
  admin: '0x80b12bd0f1793bf6cea767fa83eb2068eaa17dc8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerKey before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x93c2bad041fa79b4026654667dcb61e9fee04250'
  file: Crates2020Locksmith.sol
  line: 1084
  has: 'require(hash_.toEthSignedMessageHash().recover(sig) == signerKey_, "Locksmith: invalid signature");'
  says: insertKeys recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x93c2bad041fa79b4026654667dcb61e9fee04250'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x93c2bad041fa79b4026654667dcb61e9fee04250'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x93c2bad041fa79b4026654667dcb61e9fee04250'
  file: Crates2020Locksmith.sol
  line: 1053
  has: function setSignerKey
  says: setSignerKey changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x93c2bad041fa79b4026654667dcb61e9fee04250'
  fn: signerKey()(address)
  is: '0x8d2e666b27aa03d7f51d6657e814e5330a6a6fde'
  says: The signer it keeps in storage is 0x8d2e666b27aa03d7f51d6657e814e5330a6a6fde at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x8d2e666b27aa03d7f51d6657e814e5330a6a6fde'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: insertKeys (line 1084) accepts only an ECDSA recovery equal to stored signerKey, with no 1271 path; owner-only setSignerKey (1053) replaces it; signer and owner have no code at the block."
  claims: "7c99c980d3eb2d1fefa2854f482eaa0b1b0f62bc8b1ce235a1156d398503b911"
related: []
---

## What happens

Crates2020Locksmith accepts a call to insertKeys only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerKey changes the signer.

## Evidence

- [insertKeys](https://etherscan.io/address/0x93c2bad041fa79b4026654667dcb61e9fee04250#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerKey](https://etherscan.io/address/0x93c2bad041fa79b4026654667dcb61e9fee04250#code) changes the signer; only the owner can call it.
- The signer at the block is [0x8d2e…6fde](https://etherscan.io/address/0x8d2e666b27aa03d7f51d6657e814e5330a6a6fde), an account without code.

## Reviewer notes

### Mechanism

insertKeys (Crates2020Locksmith.sol, line 1074) recovers a signer on line 1084 and tests it on line 1084 against the signer it keeps in storage (signerKey() returns 0x8d2e666b27aa03d7f51d6657e814e5330a6a6fde). Neither isValidSignature selector is in the code, so that account is never asked. setSignerKey (Crates2020Locksmith.sol, line 1053) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
