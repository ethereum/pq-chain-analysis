---
id: subscription-1c1a038b-rotate-signer-before-migrating
format: 2
title: Subscription's payment operator must be replaced before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the payment operator moves its account to real code, and an admin can replace
  the operator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c1a038b8563ab56caa261518681d0db3edfda06'
  name: Subscription
  code: verified
  code_url: https://etherscan.io/address/0x1c1a038b8563ab56caa261518681d0db3edfda06#code
  copies: 6
  family: 1191d1ed7fd14aeb7d7350c63b6f4260
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the payment operator with updatePaymentOperator before moving the operator's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1c1a038b8563ab56caa261518681d0db3edfda06'
  file: contracts/Subscription.sol
  line: 748
  has: address signer = hash.recover(signature);
  says: the payment approval is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x1c1a038b8563ab56caa261518681d0db3edfda06'
  file: contracts/Subscription.sol
  lines:
  - 750
  - 752
  has: if (signer != paymentOperator) {
  says: the recovered address must equal the stored payment operator, else the payment reverts
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x1c1a038b8563ab56caa261518681d0db3edfda06'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 141
  has: if (signer == address(0)) {
  says: a zero recovery is turned into an InvalidSignature error
  for:
  - evidence-1
  - what
- id: throw
  source: '0x1c1a038b8563ab56caa261518681d0db3edfda06'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts on an InvalidSignature error
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x1c1a038b8563ab56caa261518681d0db3edfda06'
  file: contracts/Subscription.sol
  lines:
  - 642
  - 653
  has: paymentOperator = newOperator;
  says: updatePaymentOperator, callable by DEFAULT_ADMIN_ROLE, replaces the stored payment operator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: op
  call: '0x1c1a038b8563ab56caa261518681d0db3edfda06'
  fn: paymentOperator()(address)
  is: '0x033A1b8c9c36097a5819453812f6341118a94986'
  says: the stored payment operator
  for:
  - what
- id: opcode
  code: '0x033a1b8c9c36097a5819453812f6341118a94986'
  is: empty
  says: the payment operator's account has no code
  for:
  - notes
- id: paused
  call: '0x1c1a038b8563ab56caa261518681d0db3edfda06'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: oprole
  call: '0x1c1a038b8563ab56caa261518681d0db3edfda06'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x13598b09680b3f4eed2c949bfaf87416b54347f92976ed5924092b25ee273732'
  - '0x033A1b8c9c36097a5819453812f6341118a94986'
  is: true
  says: the payment operator holds PAYMENT_OPERATOR_ROLE (keccak256 of "PAYMENT_OPERATOR_ROLE")
  for:
  - notes
- id: opadmin
  call: '0x1c1a038b8563ab56caa261518681d0db3edfda06'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x033A1b8c9c36097a5819453812f6341118a94986'
  is: false
  says: the payment operator does not hold DEFAULT_ADMIN_ROLE
  for:
  - justification
- id: admin1
  call: '0x1c1a038b8563ab56caa261518681d0db3edfda06'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x215D27a786D04E3e0D73a82E06Ff45ce8E9aEBb0'
  is: true
  says: 0x215d27a7 holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin2
  call: '0x1c1a038b8563ab56caa261518681d0db3edfda06'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x9c3D860F561991aBcF6981B86BC838483F81Bb0f'
  is: true
  says: 0x9c3d860f holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin1code
  code: '0x215d27a786d04e3e0d73a82e06ff45ce8e9aebb0'
  is: empty
  says: the first admin is an account without code
  for:
  - evidence-2
- id: admin2code
  code: '0x9c3d860f561991abcf6981b86bc838483f81bb0f'
  is: empty
  says: the second admin is an account without code
  for:
  - evidence-2
- id: paytx
  tx: '0xbfce9173f903189d83b30d1275251d6f96df98c600da7328d6e4c99c0496463b'
  to: '0x1c1a038b8563ab56caa261518681d0db3edfda06'
  ok: true
  says: a successful call to this contract
  for:
  - evidence-3
- id: paylog
  logs: '0x1c1a038b8563ab56caa261518681d0db3edfda06'
  topic: '0x77569b0282731664fd952e111faeb1f42e0e9b7c7fbd6d17697b562c6682605a'
  from: 24298976
  to: 24298976
  count: 1
  says: SubscriptionPaymentProcessed, emitted only by the signed payment function, was logged in that block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-1c1a038b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Subscription at 0x1c1a038b: processSubscriptionPaymentWithSignature recovers an EIP-712 payment
    approval with OZ 4.9 ECDSA.recover (line 748). The recovery must equal the stored paymentOperator 0x033a1b8c,
    which has no code (line 750). ECDSA turns a zero recovery into a revert, so an operator with real code under
    EIP-8151 blocks every payment. updatePaymentOperator (lines 642-653) lets a DEFAULT_ADMIN_ROLE holder replace
    the operator. Two accounts without code hold that role at block 26438999: 0x215d27a7 and 0x9c3d860f. The contract
    is not paused and is live. A patient payment went through tx 0xbfce9173 at block 24298976. There is no ERC-1271
    path and no direct path. The contract holds 0 ETH and 0 priced tokens, so whose=null. Rated INFORMATIONAL with
    liveness impact, as the rotate-before-migrating notice PQ-17. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned checks establish operator-only ECDSA payments, an unpaused path and live admins able to rotate the operator; no equivalent payment path or duplicate was found."
  claims: "95266f810f0593522f8836065cac23c10591157dfa745f6bec5c577a82cac34f"
related: []
---

## What happens

Subscription charges a patient only on a payment approval signed with ECDSA by its stored payment operator; it is not paused. If the operator's account takes real code, payments revert until an admin sets a new operator; an EIP-7702 delegation keeps working.

## Evidence

- [processSubscriptionPaymentWithSignature](https://etherscan.io/address/0x1c1a038b8563ab56caa261518681d0db3edfda06#code) recovers the signer with ECDSA, rejects a zero result and requires paymentOperator.
- [updatePaymentOperator](https://etherscan.io/address/0x1c1a038b8563ab56caa261518681d0db3edfda06#code) lets a DEFAULT_ADMIN_ROLE holder replace the operator; two accounts without code hold that role.
- A patient paid through the signed path in [this transaction](https://etherscan.io/tx/0xbfce9173f903189d83b30d1275251d6f96df98c600da7328d6e4c99c0496463b).

## Reviewer notes

### Mechanism

processSubscriptionPaymentWithSignature (Subscription.sol, lines 705-816) builds an EIP-712 hash of the subscription id, patient, amount, nonce and deadline, recovers the signer with OpenZeppelin 4.9 ECDSA.recover (line 748) and reverts with InvalidSignature unless it equals the stored paymentOperator (line 750). It then pulls the subscription amount from the patient (ERC-20 transferFrom) or takes the ETH sent, and pays the platform fee and the practice. ECDSA.tryRecover turns a zero recovery into InvalidSignature (line 140) and recover reverts on it, so under EIP-8151 an operator whose account has real code can no longer approve any payment. updatePaymentOperator (lines 642-653, DEFAULT_ADMIN_ROLE) replaces the stored operator. At the block the operator 0x033a1b8c is an account without code, holds PAYMENT_OPERATOR_ROLE and not DEFAULT_ADMIN_ROLE; 0x215d27a7 and 0x9c3d860f, both without code, hold DEFAULT_ADMIN_ROLE; the contract is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for an operator with code: the payment function compares only the ECDSA recovery with paymentOperator (lines 748-752).
- Ruled out: a direct path: no other function moves a subscription payment, and PAYMENT_OPERATOR_ROLE is not checked by the payment function, so the operator cannot charge by calling directly.
- Ruled out: a dead admin: two accounts without code hold DEFAULT_ADMIN_ROLE at the block, so the operator can be replaced.
- Ruled out: a gas finding: the recovery goes through the Solidity ecrecover call with all gas forwarded, no fixed amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
