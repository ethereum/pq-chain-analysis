---
id: bridgeendpointwithswap-f28f3817-rotate-signer-before-migrating
format: 2
title: Dormant bridge endpoint stops if its validators move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a validator moves its account to real code; the registry's owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf28f38176def1aee144a7120659c09d214885028'
  name: BridgeEndpointWithSwap
  code: verified
  code_url: https://etherscan.io/address/0xf28f38176def1aee144a7120659c09d214885028#code
  copies: 2
  family: 81777c5b3099aeeaedace906411380f1
  upgradeable: 'no'
  admin: '0x65dfacfd08afdd1cc02caf3de411661603394090'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before approving this endpoint again, replace with grantValidators and revokeValidators any validator whose
  account will move to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf28f38176def1aee144a7120659c09d214885028'
  file: contracts/BridgeEndpoint.sol
  lines:
  - 441
  - 442
  has: ECDSA.recover(proofs[i].orderHash, proofs[i].signature),
  says: each proof's signer must equal the address ECDSA recovers from its signature
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xf28f38176def1aee144a7120659c09d214885028'
  file: contracts/BridgeEndpoint.sol
  line: 437
  has: registry.hasRole(registry.VALIDATOR_ROLE(), proofs[i].signer),
  says: each signer must hold the registry's validator role
  for:
  - evidence-1
  - what
- id: count
  source: '0xf28f38176def1aee144a7120659c09d214885028'
  file: contracts/BridgeEndpoint.sol
  line: 425
  has: proofs.length >= registry.requiredValidators(),
  says: an order needs at least the registry's required number of proofs
  for:
  - evidence-1
  - what
- id: paths
  source: '0xf28f38176def1aee144a7120659c09d214885028'
  file: contracts/BridgeEndpoint.sol
  line: 310
  has: _validateOrder(orderHash, proofs);
  says: transferToUnwrap releases tokens only after the validator check
  for:
  - notes
- id: swap
  source: '0xf28f38176def1aee144a7120659c09d214885028'
  file: contracts/BridgeEndpointWithSwap.sol
  line: 250
  has: _validateOrder(orderHash, proofs);
  says: transferToSwap runs the same validator check
  for:
  - notes
- id: registry
  call: '0xf28f38176def1aee144a7120659c09d214885028'
  fn: registry()(address)
  is: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  says: the registry this endpoint trusts
  for:
  - what
- id: required
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: requiredValidators()(uint256)
  is: 4
  says: 4 validator signatures are required
  for:
  - what
- id: nvals
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  is: 10
  says: 10 addresses hold the validator role
  for:
  - what
- id: rotate
  source: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  file: contracts/BridgeRegistry.sol
  lines:
  - 154
  - 164
  has: function revokeValidators(address[] calldata removed) external onlyOwner {
  says: the registry's owner grants and revokes the validator role
  for:
  - action
  - evidence-2
  - justification
- id: regowner
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: owner()(address)
  is: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  says: the registry's owner is the multisig wallet
  for:
  - evidence-2
  - justification
- id: signers
  call: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: 6
  says: the multisig has 6 signers
  for:
  - evidence-2
- id: threshold
  call: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  fn: numConfirmationsRequired()(uint8)
  is: 3
  says: the multisig executes with 3 confirmations
  for:
  - evidence-2
- id: msused
  call: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  fn: getTransactionCount()(uint256)
  is: 40
  says: the multisig has 40 submitted transactions, so it is in use
  for:
  - justification
- id: gate
  source: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  file: contracts/BridgeRegistry.sol
  lines:
  - 54
  - 60
  has: MultisigWallet(payable(owner())).isApproved(msg.sender),
  says: the registry accepts order writes only from callers the multisig approves
  for:
  - what
- id: write
  source: '0xf28f38176def1aee144a7120659c09d214885028'
  file: contracts/BridgeEndpoint.sol
  line: 446
  has: registry.setOrderValidatedBy(orderHash, proofs[i].signer, true);
  says: every validated proof is written to the registry
  for:
  - notes
- id: notapproved
  call: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  fn: isApproved(address)(bool)
  args:
  - '0xf28f38176def1aee144a7120659c09d214885028'
  is: false
  says: the multisig does not approve this endpoint
  for:
  - action
  - evidence-3
  - what
- id: onlyone
  call: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x4a0c3698e72495f6d49f6ef074f2b34cac5b153c817a7cc37789cccbb873cf5d'
  is: 1
  says: the multisig approves one address
  for:
  - evidence-3
  - what
- id: other
  call: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x4a0c3698e72495f6d49f6ef074f2b34cac5b153c817a7cc37789cccbb873cf5d'
  - 0
  is: '0xb1c34a9f630edb880f289683cfac2f923b31c94d'
  says: the approved address is another endpoint
  for:
  - evidence-3
  - what
- id: otherreg
  call: '0xb1c34a9f630edb880f289683cfac2f923b31c94d'
  fn: registry()(address)
  is: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  says: that endpoint uses the same registry
  for:
  - notes
- id: refused
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: setOrderSent(bytes32,bool)()
  args:
  - '0xabababababababababababababababababababababababababababababababab'
  - true
  from: '0xf28f38176def1aee144a7120659c09d214885028'
  reverts: true
  says: the registry refuses an order write from this endpoint
  for:
  - evidence-3
  - what
- id: accepted
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  from: '0xb1c34a9f630edb880f289683cfac2f923b31c94d'
  says: the same write from the approved endpoint goes through
  data: '0x40e7f132abababababababababababababababababababababababababababababababab0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  for:
  - evidence-3
  - what
- id: reapprove
  source: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  file: contracts/MultisigWallet.sol
  lines:
  - 96
  - 105
  has: ) public override(AccessControl, IAccessControl) onlySelf {
  says: the multisig grants roles, including approval, by its own executed transaction
  for:
  - action
  - what
- id: unpaused
  call: '0xf28f38176def1aee144a7120659c09d214885028'
  fn: paused()(bool)
  is: false
  says: the endpoint is not paused
  for:
  - notes
- id: pays
  source: '0xf28f38176def1aee144a7120659c09d214885028'
  file: contracts/BridgeEndpoint.sol
  line: 324
  has: ERC20(token).transferFixed(recipient, amount);
  says: a validated transfer pays the bridge user named as recipient
  for:
  - notes
- id: v0
  code: '0x2adee869d14c6b0a4a6e847df4a8c384ad746df4'
  is: empty
  says: validator 0 is an account without code
  for:
  - notes
- id: v1
  code: '0xe7f2550bb6da068a32fc745fac39fd1a1cc75aac'
  is: empty
  says: validator 1 is an account without code
  for:
  - notes
- id: v2
  code: '0x105ad79a0233757fca9a413da55d121101cd1d2e'
  is: empty
  says: validator 2 is an account without code
  for:
  - notes
- id: v3
  code: '0x24944c0977009f05499c6c2d238a37ea5d222c38'
  is: empty
  says: validator 3 is an account without code
  for:
  - notes
- id: v4
  code: '0x8c3596fcd0be66dfbf36d5c4a3c032aa5443a5ae'
  is: empty
  says: validator 4 is an account without code
  for:
  - notes
- id: v5
  code: '0x41b1c8f57b54940fe15b28a27f6d79b76f000001'
  is: empty
  says: validator 5 is an account without code
  for:
  - notes
- id: v6
  code: '0x2fae8f8c04f1d988795be9b34b924763b4b8d54a'
  is: empty
  says: validator 6 is an account without code
  for:
  - notes
- id: v7
  code: '0x20960d0dc501f7d28c0bf5d48a2de9af0b0ec986'
  is: empty
  says: validator 7 is an account without code
  for:
  - notes
- id: v8
  code: '0xc1225cc480a6db357ab856563a8569febcdf80d9'
  is: empty
  says: validator 8 is an account without code
  for:
  - notes
- id: v9
  code: '0x86ad1839301f6ccfe61bae7e593a0a28280851a3'
  is: empty
  says: validator 9 is an account without code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f28f3817, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-149, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BridgeEndpointWithSwap: pays out only on ECDSA signatures from the required count (4) of its registry''s
    10 validators, all accounts without code; the registry''s owner, a 3-of-6 multisig, grants and revokes validators,
    so a validator rotates before moving to real code: PQ-17, INFORMATIONAL, liveness. Dormant: the registry approves
    only endpoint 0xb1c34a9f (different code, same validators, a lead for its own row), and the multisig can approve
    this one again. Refuter agreed on all 13 attempts. Reader corrections: whose left empty (the address holds $0),
    title says dormant, not retired.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateOrder (BridgeEndpoint.sol:424-448) needs 4 ECDSA proofs from VALIDATOR_ROLE; node: 10 codeless validators, only 0xb1c3 approved, so the path is dormant and the 3-of-6 multisig can reopen it"
  claims: "f1d658db82236caab25582684d440df2b0eac5ab94c1ab595f5cdc941ec93217"
related: []
---

## What happens

This bridge endpoint pays out only with ECDSA signatures from 4 of its registry's 10 validators. A validator whose account takes real code stops counting; an EIP-7702 delegation still counts. It is dormant: its registry's owner approves another endpoint, not this one, and can approve it again.

## Evidence

- The [verified source](https://etherscan.io/address/0xf28f38176def1aee144a7120659c09d214885028#code) recovers each validator signature with ECDSA and needs the registry's required count.
- The registry's [owner](https://etherscan.io/address/0x65dfacfd08afdd1cc02caf3de411661603394090#code), a 3-of-6 multisig, grants and revokes validators.
- That owner approves only [another endpoint](https://etherscan.io/address/0xb1c34a9f630edb880f289683cfac2f923b31c94d); the registry refuses order writes from this one.

## Reviewer notes

### Mechanism

transferToUnwrap and transferToSwap (relayer only) hash the order with EIP-712 and call _validateOrder: at least requiredValidators proofs (4 at the block), each signer holding VALIDATOR_ROLE in the registry 0x13b7...6673 and equal to ECDSA.recover of its signature; then registry.setOrderValidatedBy and setOrderSent. Those registry writes are onlyApproved: the caller must be approved by the registry owner, the MultisigWallet 0x65df...4090 (6 signers, 3 confirmations, 40 transactions). At the block the multisig approves only 0xb1c3...c94d, another endpoint (different code) on the same registry, so every signed path here reverts at the registry write: the endpoint is dormant, not closed, since the multisig can grant APPROVED_ROLE again by an executed transaction. The registry owner replaces validators with grantValidators and revokeValidators. The 10 validators are accounts without code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for validators: _validateOrder only compares the ECDSA recovery (lines 430-447).
- Ruled out: a signature another party relied on earlier: the validators' signatures are checked in the same call that pays out, and any 4 of the 10 validators suffice, so it is a notice, not a rated finding.
- Ruled out: a failure with nobody migrating: recovery goes through OpenZeppelin ECDSA with all gas forwarded; no fixed gas amount.
- Ruled out: closed for good: the multisig is in use and can approve this endpoint again (grantRole by its own transaction), so the card says dormant.
- Ruled out: the approved endpoint 0xb1c34a9f630edb880f289683cfac2f923b31c94d trusts the same validators through the same registry; it runs other code and is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
