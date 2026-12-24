---
id: contract-66b27e12-7702-own-key-only
format: 2
title: Delegated trading account's signed setup fails once it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the account moves to real code; a separate owner key still moves its funds.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x66b27e128ad70c71c81a1163981a31debe298f5d'
  code: decompiled
  code_url: code/0xac49ea953b8249ba69a752b4d4e61edcf51b1d0157b5ceca473e3757a5d6f569.sol
  copies: 1
  admin: '0x9ed59587af8d7e156707539b9a4a22e7b3cac1a0'
value:
  usd: 4727
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep the EIP-7702 delegation, or set the owner and executors you need before moving the account to real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x66b27e128ad70c71c81a1163981a31debe298f5d'
  is: delegation
  target: '0x65d364a9e2e053385c4db7c8e7ccc05a256dac79'
  says: the account delegates to the trading logic
  for:
  - what
- id: self
  bytecode: '0x65d364a9e2e053385c4db7c8e7ccc05a256dac79'
  has: 015afa156104f3575f516001600160a01b03168015611791573003611791
  says: ecrecover is called with all gas and the result must be non-zero and equal ADDRESS
  for:
  - action
  - evidence-1
  - justification
  - what
- id: eip712
  bytecode: '0x65d364a9e2e053385c4db7c8e7ccc05a256dac79'
  has: 61190160f01b
  says: the signed digest is an EIP-712 hash
  for:
  - what
- id: setup
  bytecode: '0x65d364a9e2e053385c4db7c8e7ccc05a256dac79'
  has: 5f6117c7565b6117b890610eea56
  says: after the signature check the routine stores the owner (argument or caller)
  for:
  - action
- id: owner
  call: '0x66b27e128ad70c71c81a1163981a31debe298f5d'
  fn: owner()(address)
  args: []
  is: '0x9eD59587af8D7E156707539B9A4a22e7B3Cac1a0'
  says: the owner is a separate address
  for:
  - justification
  - what
  - whose
- id: owner-eoa
  nonce: '0x9ed59587af8d7e156707539b9a4a22e7b3cac1a0'
  min: 479
  says: the owner is a live key that sends transactions
  for:
  - justification
  - what
- id: sweep-guard
  call: '0x66b27e128ad70c71c81a1163981a31debe298f5d'
  fn: sweepEth(address,uint256)()
  args:
  - '0x9ed59587af8d7e156707539b9a4a22e7b3cac1a0'
  - '0'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x30cd7471'
  says: sweepEth refuses anyone but the owner
  for:
  - justification
  - what
  - whose
- id: sweep-sel
  selector: '0x65d364a9e2e053385c4db7c8e7ccc05a256dac79'
  fn: sweepEth(address,uint256)
  says: the logic has an ETH sweep
  for:
  - what
- id: ew-sel
  selector: '0x65d364a9e2e053385c4db7c8e7ccc05a256dac79'
  fn: emergencyWithdraw(address,address,uint256)
  says: the logic has a token withdrawal
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-66b27e12, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account (delegate 0x65d364a9, unverified): its signed setup accepts only a signature
    by the account''s own key (all gas); a separate stored owner key (0x9ed5...a1a0, live) can sweepEth and emergencyWithdraw,
    which still works with real code, so nothing is locked: INFORMATIONAL PQ-20 with impact liveness (re-rated from
    LOW). Stays a candidate (bytecode only). The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks show own-key-only setup on an EIP-7702 delegate (PQ-20, INFORMATIONAL), and a separate live owner EOA that can sweep ETH and tokens, so impact liveness and whose operator hold."
  claims: "ee508d8864074889e3a379b9de2ab1bab3f53b62b12a5e95cac4bf11a12414e8"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: Delegate bytecode recovers the signer with all gas and reverts unless it is the account itself. All 9 checks re-ran ok on the node at block 26,438,999."
  claims: "3aca08060aa5139ddc18fb6790107e0097485f3039172c13ec9fc901ccf6c3c4"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "da5b1d4c7db173267b72c21cc1a94e83ea899bee574da85823af4141f971c9dd"
related: []
---

## What happens

This EIP-7702 account runs trading logic whose setup accepts only a signature by the account's own key. If the account takes this logic as real code, that setup stops working; the delegation keeps working, and its owner key can still sweep its ETH and tokens.

## Evidence

- [Delegate bytecode](https://etherscan.io/address/0x65d364a9e2e053385c4db7c8e7ccc05a256dac79#code) recovers the signer with all gas and reverts unless it is the account itself.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to 0x65d3...ac79 (unverified). A setup routine builds an EIP-712 digest (0x1901 prefix), requires a 65-byte signature, calls the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL at 0x1774), and reverts with BadSignature() unless the recovered address is non-zero and equals ADDRESS. On success it stores the owner (an argument, or the caller when zero) and marks the listed executors. The owner (slot ...cb00) is 0x9ed5...a1a0, an EOA with 479 transactions; sweepEth and emergencyWithdraw are owner-only (non-owner reverts 0x30cd7471) and move the account's ETH and tokens without the account's signature.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: fixed gas: the recovery forwards GAS, not a constant.
- Ruled out: ERC-1271: no isValidSignature selector or code-size branch on the recovery path; the recovered address is compared with ADDRESS only.
- Ruled out: locked funds: the owner is a separate live EOA that can sweep ETH and tokens by direct call, so migrating locks nothing; impact is liveness.
- Ruled out: the 3-argument initialize(address,address,address[]) always reverts with 0xd53c310b, so it is not a direct setup path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 3 -> 1, every account on the delegate at block 26,438,999 (#3670).
