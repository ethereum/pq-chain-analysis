---
id: contract-c44d035d-rotate-signer-before-migrating
format: 2
title: Call executor refuses its authorizer once that account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the authorizer's account takes real code; the admin can then replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc44d035dc3a11335e980b7c4e2b282738656564e'
  code: bytecode
  code_url: https://etherscan.io/address/0xc44d035dc3a11335e980b7c4e2b282738656564e#code
  copies: 3
  family: 82737da3e2b9ec3c88130b134c95493f
  upgradeable: 'no'
  admin: '0xa62f2adcb158e2e7ad990196d5698778a1743506'
value:
  usd: 210
  basis: held
activity:
  txs_90d: 38
impact: liveness
action: Replace the authorizer with setAuthorizer before its account moves to real code; an EIP-7702 delegation
  keeps working.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xc44d035dc3a11335e980b7c4e2b282738656564e'
  has: 60015afa156103ca575f5173ffffffffffffffffffffffffffffffffffffffff80600254169116036119b857
  says: ecrecover (address 1) gets all gas; its result is compared with slot 2 and a mismatch jumps to a revert
  for:
  - evidence-1
  - justification
  - what
- id: authsig
  bytecode: '0xc44d035dc3a11335e980b7c4e2b282738656564e'
  has: 415554485f5349474e4154555245
  says: the code holds the revert reason AUTH_SIGNATURE
  for:
  - evidence-1
  - what
- id: opcheck
  bytecode: '0xc44d035dc3a11335e980b7c4e2b282738656564e'
  has: 73ffffffffffffffffffffffffffffffffffffffff600154163303611bf157
  says: the signed function first requires the caller to be the operator stored in slot 1
  for:
  - what
- id: setauth
  bytecode: '0xc44d035dc3a11335e980b7c4e2b282738656564e'
  has: 5b73ffffffffffffffffffffffffffffffffffffffff80916125f3825f541633146127a5565b1690811515806126b5575b15612657577fffffffffffffffffffffffff000000000000000000000000000000000000000090826002549182167f662d2b49e91208da36bd4107560100ec490758ac0639152fae6a64fca5ef9aee5f80a31617600255
  says: setAuthorizer requires the caller to be the admin in slot 0, checks the new address and writes it to slot
    2
  for:
  - action
  - evidence-2
  - justification
  - what
- id: dispatch
  bytecode: '0xc44d035dc3a11335e980b7c4e2b282738656564e'
  has: 63058a628f1461259757
  says: selector 0x058a628f, setAuthorizer(address), dispatches to that body
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0xc44d035dc3a11335e980b7c4e2b282738656564e'
  has: 1626ba7e
  absent: true
  says: the code does not hold the ERC-1271 selector
  for:
  - notes
- id: no1271-legacy
  bytecode: '0xc44d035dc3a11335e980b7c4e2b282738656564e'
  has: 20c13b0b
  absent: true
  says: the code does not hold the legacy ERC-1271 selector
  for:
  - notes
- id: authorizer
  call: '0xc44d035dc3a11335e980b7c4e2b282738656564e'
  fn: authorizer()(address)
  is: '0x42a01f527d302e6b733547e381aa05c0acd1a4ee'
  says: the stored authorizer
  for:
  - evidence-1
  - what
- id: authorizer-slot
  storage: '0xc44d035dc3a11335e980b7c4e2b282738656564e'
  slot: '0x2'
  is: '0x00000000000000000000000042a01f527d302e6b733547e381aa05c0acd1a4ee'
  says: slot 2, which the recovery is compared with, holds the authorizer
  for:
  - notes
- id: authorizer-code
  code: '0x42a01f527d302e6b733547e381aa05c0acd1a4ee'
  is: empty
  says: the authorizer has no code at the block
  for:
  - notes
- id: authorizer-nonce
  nonce: '0x42a01f527d302e6b733547e381aa05c0acd1a4ee'
  is: 0
  says: the authorizer has never sent a transaction
  for:
  - notes
- id: operator
  call: '0xc44d035dc3a11335e980b7c4e2b282738656564e'
  fn: operator()(address)
  is: '0xbb18537e037cdbfc147d358596ba42cd734ffedb'
  says: the stored operator
  for:
  - what
- id: paused
  call: '0xc44d035dc3a11335e980b7c4e2b282738656564e'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: admin
  call: '0xc44d035dc3a11335e980b7c4e2b282738656564e'
  fn: admin()(address)
  is: '0xa62f2adcb158e2e7ad990196d5698778a1743506'
  says: the stored admin
  for:
  - evidence-2
- id: admin-code
  code: '0xa62f2adcb158e2e7ad990196d5698778a1743506'
  is: empty
  says: the admin is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: admin-nonce
  nonce: '0xa62f2adcb158e2e7ad990196d5698778a1743506'
  is: 136
  says: the admin has sent 136 transactions, so it is live
  for:
  - action
  - evidence-2
- id: unpause
  tx: '0x136f28f721581dff3eb78aea449f5cdbad54be9667b9f686de1d82c85e7d6c1c'
  to: '0xc44d035dc3a11335e980b7c4e2b282738656564e'
  ok: true
  says: the admin's latest call in the 90 days, setPaused(false), succeeded
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c44d035d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Batches run only on an ECDSA match with the authorizer in slot 2; the admin, a live account,
    can replace it with setAuthorizer even while paused. INFORMATIONAL PQ-17 migration notice; candidate because
    judged from bytecode alone.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: brief.md node checks all ok: ecrecover result compared with slot 2 authorizer (AUTH_SIGNATURE), setAuthorizer admin-only, admin EOA nonce 136, not paused, no ERC-1271 selector"
  claims: "70697182caa840d42b94519895cc2d22a4e78eef22ab8bfac52e988baea8dd4d"
related: []
---

## What happens

The contract runs batches of calls sent by its operator only with an ECDSA signature of one stored authorizer key; it is not paused. If the authorizer's account takes real code, every batch is refused until the admin sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0xc44d035dc3a11335e980b7c4e2b282738656564e#code) recovers the batch signature and reverts with AUTH_SIGNATURE unless it equals the stored authorizer.
- Only the admin can replace the authorizer ([code](https://etherscan.io/address/0xc44d035dc3a11335e980b7c4e2b282738656564e#code)); the admin is an account without code with 136 transactions sent.

## Reviewer notes

### Mechanism

The function with selector 0xc7a4870c (a list of calls, a deadline, an authorization id and a 65-byte signature) first requires the caller to be the stored operator (storage slot 1, revert OPERATOR), takes a reentrancy lock, and requires an unused non-zero authorization id. It hashes the chain id, its own address, the id and the calls, applies the Ethereum signed-message prefix, recovers the signer with the ecrecover precompile (all remaining gas forwarded) and reverts AUTH_SIGNATURE unless the result equals the address in storage slot 2, which authorizer() returns. It then marks the id used, requires not paused and the deadline not passed, and runs each call against stored allowlists of targets, selectors, tokens and recipients. setAuthorizer (0x058a628f) requires the caller to be the admin in slot 0 (revert ADMIN), rejects zero and the operator's address (BAD_AUTHORIZER), emits an event and writes the new address to slot 2. At the block the authorizer is an account without code that never sent a transaction, the admin is an account without code with nonce 136, and paused() is false; the admin's last call in the 90 days unpaused it.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for an authorizer with code: neither ERC-1271 selector appears in the code.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile forwards all remaining gas (GAS before STATICCALL).
- Ruled out: a closed path: paused() is false at the block, the admin's latest call (setPaused(false)) succeeded, and the authorizer is set to an account without code.
- Ruled out: a direct path for the same act: the admin can pause and move tokens out with its own call (selector 0xe5711e8b, only while paused), but no function runs a batch of calls without the authorizer's signature.
- Ruled out: two other addresses run the same code; their state is not covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
