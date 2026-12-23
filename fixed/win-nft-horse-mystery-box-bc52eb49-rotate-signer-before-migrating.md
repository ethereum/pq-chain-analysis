---
id: win-nft-horse-mystery-box-bc52eb49-rotate-signer-before-migrating
format: 2
title: 'This contract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc52eb492a644f2af201ff9271448f47adbac7e5'
  name: WIN_NFT_HORSE_MYSTERY_BOX
  code: verified
  code_url: https://etherscan.io/address/0xbc52eb492a644f2af201ff9271448f47adbac7e5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x948678d2af2c67cf35d96c685521b80e9c963d5c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSignaturer before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbc52eb492a644f2af201ff9271448f47adbac7e5'
  file: WIN_NFT_HORSE_MYSTERY_BOX.sol
  line: 1013
  has: return recoverSigner(ethSignedMessageHash, signature) == signaturer;
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbc52eb492a644f2af201ff9271448f47adbac7e5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbc52eb492a644f2af201ff9271448f47adbac7e5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xbc52eb492a644f2af201ff9271448f47adbac7e5'
  file: WIN_NFT_HORSE_MYSTERY_BOX.sol
  line: 989
  has: function changeSignaturer
  says: changeSignaturer changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xbc52eb492a644f2af201ff9271448f47adbac7e5'
  fn: signaturer()(address)
  is: '0x948678d2af2c67cf35d96c685521b80e9c963d5c'
  says: The signer it keeps in storage is 0x948678d2af2c67cf35d96c685521b80e9c963d5c at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x948678d2af2c67cf35d96c685521b80e9c963d5c'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verify/verify2 (lines 1013, 1020) accept only the stored signaturer with no 1271 path; onlyOwner changeSignaturer (line 989) replaces it; the signer 0x9486\u20263d5c has no code."
  claims: "232e10620e2f6fa6b90167df5bef20fd4be9d0c638dbd3a61fe3effc997e1817"
related: []
---

## What happens

This contract checks an ECDSA signature in verify and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. changeSignaturer changes the signer.

## Evidence

- [verify](https://etherscan.io/address/0xbc52eb492a644f2af201ff9271448f47adbac7e5#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeSignaturer](https://etherscan.io/address/0xbc52eb492a644f2af201ff9271448f47adbac7e5#code) changes the signer; only the owner can call it.
- The signer at the block is [0x9486…3d5c](https://etherscan.io/address/0x948678d2af2c67cf35d96c685521b80e9c963d5c), an account without code.

## Reviewer notes

### Mechanism

verify (WIN_NFT_HORSE_MYSTERY_BOX.sol, line 1009) recovers a signer on line 1013 and tests it on line 1013 against the signer it keeps in storage (signaturer() returns 0x948678d2af2c67cf35d96c685521b80e9c963d5c). Neither isValidSignature selector is in the code, so that account is never asked. changeSignaturer (WIN_NFT_HORSE_MYSTERY_BOX.sol, line 989) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
