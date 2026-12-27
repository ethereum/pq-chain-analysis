---
id: contract-d6329f86-7702-own-key-only
format: 2
title: Signed-swap account stops working if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd6329f869e4a992a516207c683cece00c0e6a199'
  code: bytecode
  code_url: https://etherscan.io/address/0xd6329f869e4a992a516207c683cece00c0e6a199#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xd6329f869e4a992a516207c683cece00c0e6a199'
  is: delegation
  target: '0x1405aaeb22fb0d68d14c47dc1a275a126cd84e26'
  says: the account's code is an EIP-7702 delegation to the logic at 0x1405aaeb
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xd6329f869e4a992a516207c683cece00c0e6a199'
  is: 37
  says: 'the account''s nonce is 37: its key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd6329f869e4a992a516207c683cece00c0e6a199'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: entry
  bytecode: '0x1405aaeb22fb0d68d14c47dc1a275a126cd84e26'
  has: 80633c48dcfd1461009457
  says: the dispatch of the logic's signed entry 0x3c48dcfd
  for:
  - evidence-1
  - what
- id: self
  bytecode: '0x1405aaeb22fb0d68d14c47dc1a275a126cd84e26'
  has: 61079357303303610d5e57
  says: ADDRESS and CALLER subtracted, then a branch to 0x0d5e when they differ
  for:
  - action
  - evidence-2
  - what
- id: selferr
  bytecode: '0x1405aaeb22fb0d68d14c47dc1a275a126cd84e26'
  has: 5b7f16cece48000000000000000000000000000000000000000000000000000000005f52336004523060245260445ffd
  says: at 0x0d5e, a revert with error 0x16cece48 carrying CALLER and ADDRESS
  for:
  - evidence-2
- id: pre
  bytecode: '0x1405aaeb22fb0d68d14c47dc1a275a126cd84e26'
  has: 60015afa
  says: a STATICCALL to the ecrecover precompile (address 1) forwarding the remaining gas
  for:
  - evidence-1
- id: own
  bytecode: '0x1405aaeb22fb0d68d14c47dc1a275a126cd84e26'
  has: 5b90612ed1565b90929192612f0b565b16308103610c9d57
  says: the result of routines 0x2ed1 and 0x2f0b masked and subtracted from ADDRESS, then a branch to 0x0c9d on
    a difference
  for:
  - action
  - evidence-1
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-d6329f86, the row's refuter
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The delegate''s one entry that acts needs the account''s own signature and a self-call; the only
    account on it. Refuter agreed.'
- who: "reader-140"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The delegate's only acting entry compares CALLER and the recovered signer with ADDRESS, one precompile call, no ERC-1271 path; the account delegates to it at the block: PQ-20."
  claims: "a8c21423a4686abba2b15baeb0d5456478716b7beea2932473135d51967035c5"
related: []
---

## What happens

This account runs unverified swap logic through an EIP-7702 delegation, which keeps working. Its swap runs only when the account calls itself with a signature recovering the account itself. As real code its key would recover nothing and it could not send, so the account could no longer act.

## Evidence

- The [logic's code](https://etherscan.io/address/0x1405aaeb22fb0d68d14c47dc1a275a126cd84e26#code) runs its swap only when the signature recovers the account itself.
- The [same entry](https://etherscan.io/address/0x1405aaeb22fb0d68d14c47dc1a275a126cd84e26#code) also reverts unless the caller is the account itself.
- The [account](https://etherscan.io/address/0xd6329f869e4a992a516207c683cece00c0e6a199) delegates to this logic, has nonce 37 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0x1405aaeb22fb0d68d14c47dc1a275a126cd84e26, a swap and flash-loan executor whose runtime code is byte for byte the same as the delegate 0xb6ebf69e3639069122d161625583f24cfe581608 of an already confirmed card. It dispatches three selectors. The signed entry 0x3c48dcfd reverts unless CALLER equals ADDRESS (error 0x16cece48), then recovers a signer through the ecrecover precompile (one STATICCALL to address 1) and requires it to equal ADDRESS (else error 0xa9a62ec7). onMorphoFlashLoan (0x31f57072) runs only for the Morpho contract during a flash loan the signed entry started (a transient flag); usedNonce (0x9723fb6d) is a view. The fallback only accepts empty calldata. There is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: another key, owner or module: the logic's only persistent storage is the usedNonce mapping, the rest is transient (same code as the confirmed card's delegate, compared byte for byte at the block).
- Ruled out: a rated issue that breaks by itself: the account itself must send through its own self-call gate, so a warm signer and its own vouch are in its hands; no fixed gas amount is given to the precompile (the call forwards gas).
- Ruled out: copies: this is the only account delegating to 0x1405aaeb at the block, per the reader's code diffs; the other delegate with the same code has its own card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.
