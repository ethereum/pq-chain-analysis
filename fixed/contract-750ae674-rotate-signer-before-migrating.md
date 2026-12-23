---
id: contract-750ae674-rotate-signer-before-migrating
format: 2
title: Referral payout approver keys must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Payouts stop if an approver's account takes real code; the owner can add a new approver first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x750ae674b0e9c8ca8ef1570df2052df332437248'
  code: bytecode
  code_url: https://etherscan.io/address/0x750ae674b0e9c8ca8ef1570df2052df332437248#code
  copies: 1
  upgradeable: 'no'
  admin: '0x44f8256bb0174f414b58f648c91a2464c3b69d20'
value:
  usd: 18
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace an approver key with addApprover and removeApprover before that approver's account takes real code.
evidence_level: bytecode
checks:
- id: verify
  call: '0x750ae674b0e9c8ca8ef1570df2052df332437248'
  data: '0xb1d5c1610000000000000000000000007d1afa7b718fb893db30a3abc0cfc608aacfebb00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041acb934df2c422d34e5800fe29241fb408082b62a04b27e4aaee60fe7e2111de11a4d8f80eed3ba7d0f8af0973eead70806f685b8bc0525f40648977b44bcbc821c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x25c04c99ad7441f4b9605b1e7bee2b85f412ee1a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the signature used in the real payout, presented by the referral clone, is accepted as an approver's
  for:
  - evidence-1
  - justification
  - what
- id: approver
  call: '0x750ae674b0e9c8ca8ef1570df2052df332437248'
  fn: isApprover(address)(bool)
  args:
  - '0x1189d51e521aacbf8068ac31742076ec4a45172a'
  is: true
  says: the key recovered in the payouts is in the approver set
  for:
  - what
- id: prefix
  bytecode: '0x750ae674b0e9c8ca8ef1570df2052df332437248'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code hashes the Ethereum signed-message prefix before recovering
  for:
  - what
- id: ecdsa-msg
  bytecode: '0x750ae674b0e9c8ca8ef1570df2052df332437248'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: the code uses OpenZeppelin ECDSA, which reverts when the precompile returns no address
  for:
  - justification
  - what
- id: no1271
  selector: '0x750ae674b0e9c8ca8ef1570df2052df332437248'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: there is no ERC-1271 call to ask a signer with code
  for:
  - justification
  - what
- id: payout-tx
  tx: '0x92d01150166cfb6fe2ccefa3359d33711c06843f7eb465ddb1488f37111c66e8'
  to: '0x25c04c99ad7441f4b9605b1e7bee2b85f412ee1a'
  ok: true
  says: a referrer's claim through its referral clone succeeded
  for:
  - evidence-1
  - what
- id: payout-log
  logs: '0x750ae674b0e9c8ca8ef1570df2052df332437248'
  topic: '0xbd202ce405f43a8ea16310b30e7159cebea8942df0f25c79fff603a5a8b12c49'
  from: 19276866
  to: 19276866
  has: 22e72b997586e5b1490a7125ff5ac0dab491fc90
  count: 1
  says: this contract logged the payout to the referrer in that block
  for:
  - evidence-1
  - what
- id: owner
  call: '0x750ae674b0e9c8ca8ef1570df2052df332437248'
  fn: owner()(address)
  is: '0x44f8256bb0174f414b58f648c91a2464c3b69d20'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x44f8256bb0174f414b58f648c91a2464c3b69d20'
  is: 11
  says: the owner is an account that has sent transactions
  for:
  - evidence-2
- id: add-owner
  call: '0x750ae674b0e9c8ca8ef1570df2052df332437248'
  data: '0xb646c194000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x44f8256bb0174f414b58f648c91a2464c3b69d20'
  is: 0x
  says: the owner can add an approver
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove-owner
  call: '0x750ae674b0e9c8ca8ef1570df2052df332437248'
  data: '0x6cf4c88f0000000000000000000000001189d51e521aacbf8068ac31742076ec4a45172a'
  from: '0x44f8256bb0174f414b58f648c91a2464c3b69d20'
  is: 0x
  says: the owner can remove an approver
  for:
  - action
  - evidence-2
  - what
- id: add-other
  call: '0x750ae674b0e9c8ca8ef1570df2052df332437248'
  data: '0xb646c194000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody but the owner can add an approver
  for:
  - action
  - evidence-2
  - justification
- id: withdraw-owner
  call: '0x750ae674b0e9c8ca8ef1570df2052df332437248'
  data: '0x896dcba800000000000000000000000044f8256bb0174f414b58f648c91a2464c3b69d20000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000002386f26fc10000'
  from: '0x44f8256bb0174f414b58f648c91a2464c3b69d20'
  is: 0x
  says: the owner can move the contract's 0.01 ETH out directly, without a signature
  for:
  - notes
- id: approver-code
  code: '0x1189d51e521aacbf8068ac31742076ec4a45172a'
  is: empty
  says: the approver key has no code at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-750ae674, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Referral payouts (unverified): claims need an ECDSA signature from one of two approvers; the
    live owner can swap approvers, pause or withdraw. PQ-17 migration notice, INFORMATIONAL from LOW; bytecode,
    candidate. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode payout verifies an ECDSA signature by a listed approver, no 1271; addApprover succeeds from the owner, reverts from others"
  claims: "f628f08db85624d97eef5121f495004eb53ddd9f96dd35cc93c1a3c2a9c9ee94"
related: []
---

## What happens

This contract pays referral rewards when a referral contract presents a payout signed with ECDSA by one of its approvers, whose keys sit in a list the owner edits. If an approver's account takes real code, its signatures are refused; an EIP-7702 delegation keeps working.

## Evidence

- [A payout](https://etherscan.io/tx/0x92d01150166cfb6fe2ccefa3359d33711c06843f7eb465ddb1488f37111c66e8) where this contract pays a referrer after checking an approver's signature.
- [Contract code](https://etherscan.io/address/0x750ae674b0e9c8ca8ef1570df2052df332437248#code): addApprover and removeApprover accept calls only from the owner, an account that has sent transactions.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly and by calls at the block. Selector 0xb1d5c161(address token, uint256 nonce, uint256 amount, bytes sig) hashes a constant tag with msg.sender, token, nonce and amount, applies the Ethereum signed-message prefix, recovers the signer with OpenZeppelin ECDSA.recover (which reverts with 'ECDSA: invalid signature' when the precompile returns nothing) and returns whether the signer is in the approver set (an EnumerableSet at slot 5, read by isApprover and getApprovers). The payout function (0x08c7750e) is called by referral clones (0x25c04c99..., an EIP-1167 clone of 0x96507185..., whose code holds this address) and transfers the token from this contract to the referrer when the check passes. addApprover and removeApprover edit the set and are owner-only. The owner is an EOA (nonce 11). Two approvers are set, both EOAs that never sent a transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for approvers with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a rated signature-rechecked finding: a referrer holding an unredeemed approver signature relies on the team, which can already void it without migrating: the owner can remove the approver and can withdraw this contract's ETH and tokens directly (selector 0x896dcba8, owner-only).
- Ruled out: a direct path for the approver: no function lets an approver key pay out by calling directly; only the owner can move funds without a signature.
- Ruled out: a gas finding: the recovery is a staticcall forwarding all remaining gas.
- Ruled out: the approver keys are live EOAs: 0x1189d51e... has no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
