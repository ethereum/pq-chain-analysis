---
id: prestelegrampool-3b81019b-rotate-signer-before-migrating
format: 2
title: 'PRESTelegramPool: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b81019b7fba49ceef6ad6232f360e2b5c2b987b'
  name: PRESTelegramPool
  code: verified
  code_url: https://etherscan.io/address/0x3b81019b7fba49ceef6ad6232f360e2b5c2b987b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x13f35a3247215d546fe076bd4139df0f637364fb'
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
  source: '0x3b81019b7fba49ceef6ad6232f360e2b5c2b987b'
  file: PRESTelegramPool.sol
  line: 289
  has: address signer = getSigner(user, amount, expiryTime, orderNo, signature);
  says: transfer recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3b81019b7fba49ceef6ad6232f360e2b5c2b987b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3b81019b7fba49ceef6ad6232f360e2b5c2b987b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x3b81019b7fba49ceef6ad6232f360e2b5c2b987b'
  file: PRESTelegramPool.sol
  line: 290
  has: require(signer == signAdmin, "Invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x3b81019b7fba49ceef6ad6232f360e2b5c2b987b'
  file: PRESTelegramPool.sol
  line: 215
  has: function setSignAdmin
  says: setSignAdmin changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3b81019b7fba49ceef6ad6232f360e2b5c2b987b'
  fn: signAdmin()(address)
  is: '0x863d0ff875d9e06d0991ad5aca8e9bdefbe2b21e'
  says: The signer it keeps in storage is 0x863d0ff875d9e06d0991ad5aca8e9bdefbe2b21e at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x863d0ff875d9e06d0991ad5aca8e9bdefbe2b21e'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: transfer (line 289-290) checks the ecrecover result against the stored signAdmin, with no 1271 path; the owner-only setSignAdmin (line 215) replaces it; the signer 0x863d\u2026b21e has no code"
  claims: "6fda0ff521c6e22a0dc1a7d83a1c1bbd6034c2b74a278e0d27976581865760ed"
related: []
---

## What happens

PRESTelegramPool accepts a call to transfer only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignAdmin changes the signer.

## Evidence

- [transfer](https://etherscan.io/address/0x3b81019b7fba49ceef6ad6232f360e2b5c2b987b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignAdmin](https://etherscan.io/address/0x3b81019b7fba49ceef6ad6232f360e2b5c2b987b#code) changes the signer; only the owner can call it.
- The signer at the block is [0x863d…b21e](https://etherscan.io/address/0x863d0ff875d9e06d0991ad5aca8e9bdefbe2b21e), an account without code.

## Reviewer notes

### Mechanism

transfer (PRESTelegramPool.sol, line 282) recovers a signer on line 289 and tests it on line 290 against the signer it keeps in storage (signAdmin() returns 0x863d0ff875d9e06d0991ad5aca8e9bdefbe2b21e). Neither isValidSignature selector is in the code, so that account is never asked. setSignAdmin (PRESTelegramPool.sol, line 215) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
