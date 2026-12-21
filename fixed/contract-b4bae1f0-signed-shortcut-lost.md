---
id: contract-b4bae1f0-signed-shortcut-lost
format: 2
title: Signed token subscriptions stop for subscribers whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a subscriber moving to real code loses the signed pull; paying directly still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb4bae1f0edeea19772d37912888f90a8e7425885'
  code: bytecode
  code_url: https://etherscan.io/address/0xb4bae1f0edeea19772d37912888f90a8e7425885#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: exec
  selector: '0xb4bae1f0edeea19772d37912888f90a8e7425885'
  fn: executeSubscription(address,address,address,uint256,uint256,uint256,bytes)
  says: the contract has executeSubscription
  for:
  - what
- id: pull
  bytecode: '0xb4bae1f0edeea19772d37912888f90a8e7425885'
  has: 23b872dd
  says: the code pulls tokens with transferFrom
  for:
  - justification
  - what
  - whose
- id: signer
  call: '0xb4bae1f0edeea19772d37912888f90a8e7425885'
  fn: getSubscriptionSigner(bytes32,bytes)(address)
  args:
  - '0xaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa'
  - '0xf335de81fa20d62f410689f0e2e8533ed77b830bc30768eb4ddf32dfca6aef3a19db1d1d89040cd1cbf013d43ef2de2f3720785f44fc86a56935ddd1ed9621561c'
  is: '0xFCAd0B19bB29D4674531d6f115237E16AfCE377c'
  says: the signer is recovered with ECDSA over the eth-signed-message hash
  for:
  - what
- id: cancel-ok
  call: '0xb4bae1f0edeea19772d37912888f90a8e7425885'
  fn: cancelSubscription(address,address,address,uint256,uint256,uint256,bytes)(bool)
  args:
  - '0xFCAd0B19bB29D4674531d6f115237E16AfCE377c'
  - '0x000000000000000000000000000000000000dEaD'
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  - '1'
  - '1'
  - '0'
  - '0x69d0ba3380df03d1b745aef5ca3aaf45ffd868370b0748216fc77770153c9de6447786338177863972468107fd9d2aac751db42827a0b8576c14b904e5e5ac721b'
  is: 'true'
  says: a signature by the subscriber named in the call is accepted
  for:
  - evidence-1
  - justification
  - what
- id: cancel-bad
  call: '0xb4bae1f0edeea19772d37912888f90a8e7425885'
  fn: cancelSubscription(address,address,address,uint256,uint256,uint256,bytes)(bool)
  args:
  - '0xFCAd0B19bB29D4674531d6f115237E16AfCE377c'
  - '0x000000000000000000000000000000000000dEaD'
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  - '1'
  - '1'
  - '0'
  - '0x2a13ddd56e23695d12c729b23a54214d4bfa8b300e67ee59289262405f483a0c40643a8abf3e7a22a17a1e9172fabea14575e3565d328714ec99358ad3dc40fb1c'
  reverts_with: Invalid Signature for subscription cancellation
  says: a signature by any other key is refused
  for:
  - evidence-1
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb4bae1f0edeea19772d37912888f90a8e7425885'
  is: '0'
  says: the contract holds no ETH; tokens stay in the subscriber's wallet
  for:
  - what
  - whose
- id: no1271
  selector: '0xb4bae1f0edeea19772d37912888f90a8e7425885'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-15
reviews:
- who: r-b4bae1f0, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified EIP-1337 token subscription: the merchant''s pull checks the subscriber''s own signature
    (recovered with all gas, no ERC-1271), and at the block the subscriber can take back what the merchant relies
    on without migrating (allowance to zero, or its own signed cancel), so not PQ-15: moved from signature-rechecked
    MEDIUM to signed-shortcut-lost, INFORMATIONAL PQ-19 (the subscriber can still pay directly). Unused (nonce 1,
    no calls in 90 days, 0 ETH). Stays a candidate (bytecode only). The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle it: getSubscriptionSigner recovers ECDSA, cancelSubscription accepts only the named subscriber's signature, transferFrom pull present, no 1271, holds 0 ETH"
  claims: "876baa1b83f63d8f47fae4b2f7c2cdd85e767f4d0ce1c6d30b100da65d3d80c0"
related: []
---

## What happens

This token-subscription contract lets anyone pull a subscriber's tokens to a payee each period, on the subscriber's one signature, recovered with ECDSA on every pull and cancel. A subscriber whose account takes real code can no longer sign; an EIP-7702 delegation keeps working. It holds nothing.

## Evidence

- [Bytecode](https://etherscan.io/address/0xb4bae1f0edeea19772d37912888f90a8e7425885#code): cancelSubscription accepts the subscriber's own ECDSA signature and rejects any other key's.

## Reviewer notes

### Mechanism

Unverified code of an EIP-1337 token subscription (older version with required* parameters, all unset: any token, payee, amount, period). getSubscriptionSigner recovers the eth-signed-message hash with ECDSA. cancelSubscription returns true for a signature by the 'from' address over getSubscriptionHash and reverts 'Invalid Signature for subscription cancellation' otherwise. executeSubscription re-checks the same signature, then calls transferFrom on the token from the subscriber (selector 23b872dd in the code). All CALLs in the code forward GAS (no fixed gas amount). No owner or admin; not a proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signature-rechecked: the payee relies on a recurring pull the subscriber can already stop without migrating (cancel by signature, or revoking the token allowance), so migrating takes back nothing the subscriber could not take back today.
- Ruled out: fixed gas: every CALL in the bytecode is preceded by GAS; the one 0x0bb8 push is a jump target.
- Ruled out: an ERC-1271 path: none seen; isValidSignature selector 1626ba7e absent.

### Questions

- Has any subscription ever been executed through this address? Nonce is 1 and the 90-day transaction count is 0; only logs would show older use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
