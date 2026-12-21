---
id: tokentransfer-d681e0bc-rotate-signer-before-migrating
format: 2
title: 'TokenTransfer: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd681e0bc0fef4ff2517ac7bd7a8d76b26b325ebb'
  name: TokenTransfer
  code: verified
  code_url: https://etherscan.io/address/0xd681e0bc0fef4ff2517ac7bd7a8d76b26b325ebb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6bdd0717003aadfc464f70c71f375c9c09665cc0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignAdmin before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd681e0bc0fef4ff2517ac7bd7a8d76b26b325ebb'
  file: TokenTransfer.sol
  line: 290
  has: address signer = getSigner(user, amount, expiryTime, orderNo, signature);
  says: transfer recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd681e0bc0fef4ff2517ac7bd7a8d76b26b325ebb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd681e0bc0fef4ff2517ac7bd7a8d76b26b325ebb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd681e0bc0fef4ff2517ac7bd7a8d76b26b325ebb'
  file: TokenTransfer.sol
  line: 291
  has: require(signer == signAdmin, "Invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd681e0bc0fef4ff2517ac7bd7a8d76b26b325ebb'
  file: TokenTransfer.sol
  line: 215
  has: function setSignAdmin
  says: setSignAdmin changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd681e0bc0fef4ff2517ac7bd7a8d76b26b325ebb'
  fn: signAdmin()(address)
  is: '0x1ace202bef1fb0c844fc7abbc2d5903cda43f212'
  says: The signer it keeps in storage is 0x1ace202bef1fb0c844fc7abbc2d5903cda43f212 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x1ace202bef1fb0c844fc7abbc2d5903cda43f212'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: transfer (line 291) accepts only ecrecover == signAdmin and has no 1271 path; setSignAdmin (line 215) is onlyOwner, the owner is a live EOA, and signAdmin 0x1ace\u2026f212 has no code."
  claims: "e26f99566a504d966c4acad7cf6ed1b1c6aa13c882ddcf803c5103277aa7c26d"
related: []
---

## What happens

TokenTransfer accepts a call to transfer only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignAdmin changes the signer.

## Evidence

- [transfer](https://etherscan.io/address/0xd681e0bc0fef4ff2517ac7bd7a8d76b26b325ebb#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignAdmin](https://etherscan.io/address/0xd681e0bc0fef4ff2517ac7bd7a8d76b26b325ebb#code) changes the signer; only the owner can call it.
- The signer at the block is [0x1ace…f212](https://etherscan.io/address/0x1ace202bef1fb0c844fc7abbc2d5903cda43f212), an account without code.

## Reviewer notes

### Mechanism

transfer (TokenTransfer.sol, line 282) recovers a signer on line 290 and tests it on line 291 against the signer it keeps in storage (signAdmin() returns 0x1ace202bef1fb0c844fc7abbc2d5903cda43f212). Neither isValidSignature selector is in the code, so that account is never asked. setSignAdmin (TokenTransfer.sol, line 215) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
