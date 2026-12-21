---
id: gameboywithdraw-94a93c1c-rotate-signer-before-migrating
format: 2
title: 'GameBoyWithdraw: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x94a93c1cf3cc4dacc83146cea9e5715000863371'
  name: GameBoyWithdraw
  code: verified
  code_url: https://etherscan.io/address/0x94a93c1cf3cc4dacc83146cea9e5715000863371#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb43be597598202cf30b7b2555c833dd5a6d147e6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setEyewitness before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x94a93c1cf3cc4dacc83146cea9e5715000863371'
  file: contracts/GameBoyWithdraw.sol
  line: 25
  has: require(ecrecover(keccak256(abi.encodePacked(id, amount, msg.sender, deadline)), v, r, s) == eyewitness,
    'INVA
  says: withdraw recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x94a93c1cf3cc4dacc83146cea9e5715000863371'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x94a93c1cf3cc4dacc83146cea9e5715000863371'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x94a93c1cf3cc4dacc83146cea9e5715000863371'
  file: contracts/GameBoyWithdraw.sol
  line: 35
  has: function setEyewitness
  says: setEyewitness changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x94a93c1cf3cc4dacc83146cea9e5715000863371'
  fn: eyewitness()(address)
  is: '0xf1b025679e530a6484b3c00aaf1006fd47eafa7a'
  says: The signer it keeps in storage is 0xf1b025679e530a6484b3c00aaf1006fd47eafa7a at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf1b025679e530a6484b3c00aaf1006fd47eafa7a'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: withdraw (line 25) compares ecrecover with the stored eyewitness 0xf1b0\u2026fa7a, a key with no code; the code has no 1271 selector; onlyOwner setEyewitness (line 35) replaces it; the owner is a live EOA."
  claims: "288a503e32698f4db0fdc9e32a66c664be9cbbaad0eb98c1593becf0633bf9cd"
related: []
---

## What happens

GameBoyWithdraw accepts a call to withdraw only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setEyewitness changes the signer.

## Evidence

- [withdraw](https://etherscan.io/address/0x94a93c1cf3cc4dacc83146cea9e5715000863371#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setEyewitness](https://etherscan.io/address/0x94a93c1cf3cc4dacc83146cea9e5715000863371#code) changes the signer; only the owner can call it.
- The signer at the block is [0xf1b0…fa7a](https://etherscan.io/address/0xf1b025679e530a6484b3c00aaf1006fd47eafa7a), an account without code.

## Reviewer notes

### Mechanism

withdraw (contracts/GameBoyWithdraw.sol, line 23) recovers a signer on line 25 and tests it on line 25 against the signer it keeps in storage (eyewitness() returns 0xf1b025679e530a6484b3c00aaf1006fd47eafa7a). Neither isValidSignature selector is in the code, so that account is never asked. setEyewitness (contracts/GameBoyWithdraw.sol, line 35) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
