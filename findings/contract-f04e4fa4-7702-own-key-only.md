---
id: contract-f04e4fa4-7702-own-key-only
format: 2
title: Accounts using this 7702 logic lose signed calls if they take real code
status: confirmed
severity: INFORMATIONAL
justification: Keeps working under the change; it breaks only if an account moves to real code, so it is a notice.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf04e4fa4a7d6cf552f69d40186979aaec8c6d853'
  code: bytecode
  code_url: https://etherscan.io/address/0xf04e4fa4a7d6cf552f69d40186979aaec8c6d853#code
  copies: 605
  family: '0x117578264b0310837fd764212d60de881a9a869e6354a61c0e9723b6bf37c5de'
value:
  usd: 10980
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the funds out, before giving an account this logic as real code.
evidence_level: executed
checks:
- id: deleg
  code: '0xf04e4fa4a7d6cf552f69d40186979aaec8c6d853'
  is: delegation
  bytes: 23
  target: '0xfb1b8fb55d1aabeb96bc1c36a9754b28e46a8b6a'
  says: the account is an externally owned account delegating to this logic
  for:
  - evidence-3
  - whose
- id: entry
  bytecode: '0xfb1b8fb55d1aabeb96bc1c36a9754b28e46a8b6a'
  has: 63143ca9b0
  says: the logic dispatches selector 0x143ca9b0, the signed batch
  for:
  - what
- id: recover
  bytecode: '0xfb1b8fb55d1aabeb96bc1c36a9754b28e46a8b6a'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered with a STATICCALL to the ecrecover precompile (address 1) with all remaining
    gas
  for:
  - evidence-1
  - what
- id: self-sig
  bytecode: '0xfb1b8fb55d1aabeb96bc1c36a9754b28e46a8b6a'
  has: 6001600160a01b03811630146102465760405162461bcd60e51b8152602060048201526011602482015270496e76616c6964207369676e6174757265
  says: the recovered address must equal the account's own address, else it reverts with Invalid signature
  for:
  - action
  - evidence-1
  - what
- id: self-only
  bytecode: '0xfb1b8fb55d1aabeb96bc1c36a9754b28e46a8b6a'
  has: '3330146103'
  says: the unsigned functions require the caller to be the account itself
  for:
  - action
  - what
- id: no1271
  bytecode: '0xfb1b8fb55d1aabeb96bc1c36a9754b28e46a8b6a'
  has: 631626ba7e
  absent: true
  says: the logic never calls isValidSignature
  for:
  - what
- id: signed-nonce
  call: '0xf04e4fa4a7d6cf552f69d40186979aaec8c6d853'
  fn: nonces(address)(uint256)
  args:
  - '0xf04e4fa4a7d6cf552f69d40186979aaec8c6d853'
  is: 1
  says: this account has run one signed batch
  for:
  - evidence-3
- id: acct-nonce
  nonce: '0xf04e4fa4a7d6cf552f69d40186979aaec8c6d853'
  is: 3
  says: the account's key has sent transactions
  for:
  - evidence-3
- id: replay-today
  replay: '0xbeab8ab39459fd9ea3c02141f20e0891b554e7c99d08fd90b4c00435cb0d028e'
  run: today
  ok: true
  says: the relayed signed batch to an account delegating to this logic succeeds as recorded
  for:
  - evidence-2
  - justification
- id: replay-8151
  replay: '0xbeab8ab39459fd9ea3c02141f20e0891b554e7c99d08fd90b4c00435cb0d028e'
  run: eip8151
  ok: true
  says: under EIP-8151 with the delegation in place it still succeeds
  for:
  - evidence-2
  - justification
  - what
- id: replay-real
  replay: '0xbeab8ab39459fd9ea3c02141f20e0891b554e7c99d08fd90b4c00435cb0d028e'
  run: eip8151_self_real_code
  ok: false
  says: with this logic as real code at the account it reverts
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f04e4fa4, the row's refuter
  date: 2026-11-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: claude-main, the reader who settled the row (also its author)
  date: 2026-11-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Claude dropped one unbacked word (''signed'' batch: a nonce of 1 does not show a signed batch) through
    submit; a fresh refuter agrees on every part. 606 delegated accounts.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Recovered signer must equal ADDRESS (self-sig bytecode); replays succeed under EIP-8151 and fail with real code; 0xb61d27f6/0xb6e0b5ae revert 0x48f5c3ed for a stranger (node, run here)"
  claims: "d771c96da06dacd6c2dbb3f1b078b8e3f037c7cb450439f9e40730e7bd9f66b7"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 321 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "57eb24ed13711dfe79a35ccaa0729602f0cc92b0559ffbe820dd79269fc3ea55"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: copies is now every account on the delegate there, 605, each read on the node and in the list, the card's own included. Judgment unchanged."
  claims: "2b149c1a79ab2e338e814528a6846eb6ac4b42035a636fea22e7e50f3ca142cf"
related: []
---

## What happens

This EIP-7702 account logic runs a batch of calls when a signature recovers to the account itself. An EIP-7702 delegation keeps working under the change. An account that takes this logic as real code can no longer sign for itself, so what it holds is locked.

## Evidence

- [The logic](https://etherscan.io/address/0xfb1b8fb55d1aabeb96bc1c36a9754b28e46a8b6a#code) compares the recovered address with the account's own address and reverts with "Invalid signature" otherwise.
- [A relayed batch](https://etherscan.io/tx/0xbeab8ab39459fd9ea3c02141f20e0891b554e7c99d08fd90b4c00435cb0d028e) still succeeds when replayed under the change, and reverts once the account holds this logic as real code.
- [This account](https://etherscan.io/address/0xf04e4fa4a7d6cf552f69d40186979aaec8c6d853) delegates to this logic and has run one batch.

## Reviewer notes

### Mechanism

The address is an externally owned account whose code is an EIP-7702 delegation to 0xfb1b8fb5 (unverified, 3,189 bytes, read from the disassembly). Selector 0x143ca9b0 takes a list of calls, a deadline and a 65-byte signature, checks the deadline, recovers the signer with one STATICCALL to the ecrecover precompile that passes all remaining gas, and requires the recovered address to equal ADDRESS (the account itself), else reverts with "Invalid signature". It then increments nonces(address(this)) and runs the calls. The two other state-changing functions (0xb61d27f6, 0xb6e0b5ae) require CALLER == ADDRESS: a direct call from the account itself. The only SSTOREs write the nonce mapping keyed by ADDRESS; there is no stored key and no isValidSignature call. With real code at the account, ecrecover returns nothing for its key, and EIP-3607 stops the account from sending transactions, so neither path runs and funds sent to it stay put. As a delegation, EIP-8151 still recovers the account, which the replay confirms.

### Checks

- Header facts: this address alone, at block 26,438,999; 606 addresses run this code.
- Ruled out: an ERC-1271 or second-key path: the code pushes no isValidSignature selector, has one STATICCALL (the precompile) and stores only the nonce.
- Ruled out: a direct path that survives: 0xb61d27f6 and 0xb6e0b5ae accept only the account itself as caller, and an account with real code cannot send transactions.
- Ruled out: a gas finding: the recovery passes all remaining gas, and the replay under EIP-8151 alone succeeds (65,477 gas of a 200,000 limit), so no rated issue sits beside this notice.
- Ruled out: a bundled replay: the replayed transaction carries one call, a USDT transfer, which checks no signature; only this logic's own check fails when the account holds real code.
- Ruled out: an unused or dead account: this address has sent 3 transactions and run one signed batch (nonces = 1); the logic is delegated to by 606 accounts.
- Copies (#3670): 605 accounts delegate to this code at the card's block; the copies list names them all.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: copies 606 -> 321, in use (#3670).
- 2026-12-23: `family` and the list renamed to the delegate's key, the hash of the delegation code its accounts hold (the owner's ruling on PQ-20, #4933; #3670).
- 2026-12-24: copies 321 -> 605, every account on the delegate at the block (#4188).
