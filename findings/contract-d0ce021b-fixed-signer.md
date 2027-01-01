---
id: contract-d0ce021b-fixed-signer
format: 2
title: Calls signed by the fixed signer stop if that key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Calls from others need a signature from one fixed key; if its account takes real code, they revert.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-20
block: 26671451
contract:
  address: '0xd0ce021bceff33ca74c7b26a108fbbef75bc060d'
  code: bytecode
  code_url: https://etherscan.io/address/0xd0ce021bceff33ca74c7b26a108fbbef75bc060d#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep signer 0x135e...6bfb free of real code while its signatures are needed; an EIP-7702 delegation still
  works.
evidence_level: bytecode
checks:
- id: delegation
  code: '0xd0ce021bceff33ca74c7b26a108fbbef75bc060d'
  is: delegation
  bytes: 23
  target: '0x2e13de8763a53a6af340930fadcad966ee79c845'
  says: the account's code is a 23-byte EIP-7702 delegation to 0x2e13de87
  for:
  - evidence-3
  - what
- id: delegate
  code: '0x2e13de8763a53a6af340930fadcad966ee79c845'
  is: contract
  bytes: 19276
  says: the delegate is a 19,276-byte contract
  for:
  - what
- id: self
  bytecode: '0x2e13de8763a53a6af340930fadcad966ee79c845'
  has: 5b3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff160315611e6a57
  says: the guard skips the signature when CALLER is the account
  for:
  - evidence-1
  - justification
  - what
- id: ec
  bytecode: '0x2e13de8763a53a6af340930fadcad966ee79c845'
  has: 6020604051602081039080840390855afa
  says: the delegate calls ecrecover with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x2e13de8763a53a6af340930fadcad966ee79c845'
  has: 73135e7a48d77953da1f973602e0af24108de56bfb73ffffffffffffffffffffffffffffffffffffffff16
  says: the recovered signer is compared with the constant 0x135e...6bfb
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-code
  code: '0x135e7a48d77953da1f973602e0af24108de56bfb'
  is: empty
  says: the signer has no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-nonce
  nonce: '0x135e7a48d77953da1f973602e0af24108de56bfb'
  is: 0
  says: the signer has never sent a transaction
  for:
  - evidence-2
  - what
- id: nonce
  nonce: '0xd0ce021bceff33ca74c7b26a108fbbef75bc060d'
  is: 14545
  says: the account's nonce is 14,545
  for:
  - evidence-3
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd0ce021bceff33ca74c7b26a108fbbef75bc060d'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
  - what
- id: router-const
  bytecode: '0x2e13de8763a53a6af340930fadcad966ee79c845'
  has: 7a250d5630b4cf539739df2c5dacb4c659f2488d
  says: the unguarded swap arm reaches only the router fixed in the code
  for:
  - notes
- id: allow-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: allowance(address,address)(uint256)
  args:
  - '0xd0ce021bceff33ca74c7b26a108fbbef75bc060d'
  - '0x7a250d5630b4cf539739df2c5dacb4c659f2488d'
  is: '0'
  says: the account's USDT allowance to that router is 0
  for:
  - notes
- id: allow-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: allowance(address,address)(uint256)
  args:
  - '0xd0ce021bceff33ca74c7b26a108fbbef75bc060d'
  - '0x7a250d5630b4cf539739df2c5dacb4c659f2488d'
  is: '0'
  says: the account's USDC allowance to that router is 0
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: under EIP-8151 ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d0ce021b, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-175, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: Unverified EIP-7702 delegate 0x2e13de87 (19,276 bytes): its guard compares CALLER with ADDRESS
    and, when they differ, recovers a signature with all gas via ecrecover and requires the recovered address to
    equal the fixed constant 0x135e...6bfb (no setter; replacing it needs a new delegate). The two unguarded arms
    cannot move the account''s funds (payable arm forwards attached value; swap arm reaches only router 0x7a250d56
    with zero wei and USDT/USDC allowances 0); the account holds no ETH and can still act by calling itself. PQ-17
    INFORMATIONAL migration notice, unfixed third-party, liveness, bytecode candidate. Filed at block 26,671,451
    per #3803 ruling (the pinned block had a different delegate without the check). Refuter agreed.'
- who: "reader-175"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds: the account's 23-byte delegation runs the 19,276-byte delegate whose guard skips self-calls, calls ecrecover with all gas and compares the recovered address with the fixed signer 0x135e...6bfb; the signer has no code and nonce 0, the account holds no ETH, and the unguarded arms reach only attached value or the router with zero allowances. PQ-17 INFORMATIONAL with unfixed third-party is supported; the evidence and mechanism match the checks."
  claims: "a47ff0b4153fb7aaa32586ef47c71d3342b29a9a52524fd7511c78b2ce167995"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the 7702 delegate skips the signature only when the account calls itself; the one other open path reaches a fixed router the account has no stablecoin allowance to; no ETH."
  claims: "6580fc50ff6651f4d15b3921d1349aecfb4d3d85e4f3d11f2bb104147e85be11"
related: []
---

## What happens

This EIP-7702 account runs unverified code that gates calls from others behind one fixed key's signature. If that key takes real code, those calls revert; the account can still act by calling itself. The account holds no ETH; the fixed signer has no code and nonce 0.

## Evidence

- [Delegate bytecode](https://etherscan.io/address/0x2e13de8763a53a6af340930fadcad966ee79c845#code) skips the check for self-calls and requires the fixed signer 0x135e…6bfb.
- [Signer](https://etherscan.io/address/0x135e7a48d77953da1f973602e0af24108de56bfb) has no code and nonce 0.
- [Account](https://etherscan.io/address/0xd0ce021bceff33ca74c7b26a108fbbef75bc060d) delegates to this code, nonce 14,545, holds no ETH.

## Reviewer notes

### Mechanism

The account's code is the 23-byte EIP-7702 designation to 0x2e13de8763a53a6af340930fadcad966ee79c845 (unverified, 19,276 bytes). Its guard compares CALLER with ADDRESS; when they differ it checks a deadline, recovers a signature through ecrecover with all remaining gas, and requires a non-zero signer equal to the constant 0x135e7a48d77953da1f973602e0af24108de56bfb, else reverts. Ten of the fourteen dispatcher arms jump to this guard and two are read-only; the two unguarded arms are a payable arm (0x96b4b82f) that forwards only attached value and a swap arm (0x6d865f9f) that swaps zero wei through the router fixed in the code 0x7a250d56. No function changes the constant; replacing it needs a new delegate.

### Checks

- Header facts: this address alone, at block 26,671,451.
- Ruled out: An own-key reading (PQ-20): the account's own key is never recovered; a self-call skips the check.
- Ruled out: The two unguarded arms cannot move the account's funds: the payable arm forwards only its caller's attached value, and the swap arm reaches only router 0x7a250d56 with zero wei; the account's USDT and USDC allowances to that router are 0 and it holds no ETH.
- Ruled out: The delegate is unverified; it was read from its runtime bytecode (code hash 0x531634b3f49fe1a9b7eb92c1fdb33d04abc4f47e0add8fbc671f84c12796b5f6).
- Ruled out: The census note describes the account at a later state; this card is at block 26,671,451 where the account's code is the 23-byte delegation to 0x2e13de87.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
