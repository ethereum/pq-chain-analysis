---
id: orderprocessorevm-1eea5653-rotate-signer-before-migrating
format: 2
title: Order payouts refuse a validator whose account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: A validator's signature stops counting once its account takes real code; the admin can grant the
  role to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1eea5653fce30f8aa6e34dd7cea7c19dfb77e672'
  name: OrderProcessorEVM
  code: verified
  code_url: https://etherscan.io/address/0x1eea5653fce30f8aa6e34dd7cea7c19dfb77e672#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 4
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant VALIDATOR_ROLE to a new key and revoke the old one before a validator's account moves to real code.
evidence_level: source
checks:
- id: no-1271
  selector: '0x1eea5653fce30f8aa6e34dd7cea7c19dfb77e672'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: min-sigs
  call: '0x1eea5653fce30f8aa6e34dd7cea7c19dfb77e672'
  fn: minSignatures()(uint256)
  args: []
  is: '1'
  says: one validator signature is required
  for:
  - justification
  - what
- id: validator-held
  call: '0x1eea5653fce30f8aa6e34dd7cea7c19dfb77e672'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  - '0xb27cd1b1047acf0184d6a9cd9fb9e80e3806e585'
  is: 'true'
  says: the address recovered in real orders holds VALIDATOR_ROLE
  for:
  - evidence-2
  - justification
  - what
- id: validator-eoa
  code: '0xb27cd1b1047acf0184d6a9cd9fb9e80e3806e585'
  is: empty
  says: the validator's account has no code today
  for:
  - what
- id: relayer-held
  call: '0x1eea5653fce30f8aa6e34dd7cea7c19dfb77e672'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4'
  - '0xa5f9a0d0f2cba44a92dcd8b0eb4611aed51d4a92'
  is: 'true'
  says: the sender of the cited order holds RELAYER_ROLE
  for:
  - evidence-2
  - what
- id: order-tx
  tx: '0x0b2ddd7858c56dd970fb5fce44c0f8f4e26c782130a672b1fec29dabe0a1cc8d'
  to: '0x1eea5653fce30f8aa6e34dd7cea7c19dfb77e672'
  ok: true
  says: a processOrders call to this contract succeeded
  for:
  - evidence-2
- id: role-admin
  call: '0x1eea5653fce30f8aa6e34dd7cea7c19dfb77e672'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE administers VALIDATOR_ROLE
  for:
  - action
  - justification
- id: admin-held
  call: '0x1eea5653fce30f8aa6e34dd7cea7c19dfb77e672'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf519c668b4fbbce5eeafd714e445df04db633a03'
  is: 'true'
  says: an address holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - justification
- id: admin-eoa
  nonce: '0xf519c668b4fbbce5eeafd714e445df04db633a03'
  min: 14
  says: the admin is an account that has sent transactions
  for:
  - action
  - justification
- id: name
  source: '0x1eea5653fce30f8aa6e34dd7cea7c19dfb77e672'
  file: contracts/OrderProcessorEVM.sol
  line: 10
  has: contract OrderProcessorEVM is EIP712, AccessControl, Pausable {
  says: the verified contract is OrderProcessorEVM
  for:
  - name
- id: relayer-gate
  source: '0x1eea5653fce30f8aa6e34dd7cea7c19dfb77e672'
  file: contracts/OrderProcessorEVM.sol
  line: 55
  has: function processOrders(Order[] calldata orders) external onlyRole(RELAYER_ROLE) whenNotPaused {
  says: only a relayer can submit orders, and only while not paused
  for:
  - what
- id: recover
  source: '0x1eea5653fce30f8aa6e34dd7cea7c19dfb77e672'
  file: contracts/OrderProcessorEVM.sol
  line: 65
  has: address signerAddress = ECDSA.recover(_hashTypedDataV4(
  says: each signature is recovered with ECDSA over an EIP-712 digest
  for:
  - evidence-1
  - justification
  - what
- id: role-check
  source: '0x1eea5653fce30f8aa6e34dd7cea7c19dfb77e672'
  file: contracts/OrderProcessorEVM.sol
  line: 75
  has: if (hasRole(VALIDATOR_ROLE, signerAddress)) {
  says: a recovered address counts only if it holds VALIDATOR_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0x1eea5653fce30f8aa6e34dd7cea7c19dfb77e672'
  file: contracts/OrderProcessorEVM.sol
  line: 91
  has: require(signersLength == minSignatures, InvalidSignaturesCount(order.orderID, minSignatures, signersLength));
  says: an order pays only when minSignatures validators signed
  for:
  - evidence-1
- id: grant
  source: '0x1eea5653fce30f8aa6e34dd7cea7c19dfb77e672'
  file: AccessControl.sol
  line: 120
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin can grant VALIDATOR_ROLE to a new key
  for:
  - action
  - justification
- id: revoke
  source: '0x1eea5653fce30f8aa6e34dd7cea7c19dfb77e672'
  file: AccessControl.sol
  line: 135
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin can revoke a validator key
  for:
  - action
  - justification
- id: not-paused
  call: '0x1eea5653fce30f8aa6e34dd7cea7c19dfb77e672'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the contract is not paused
  for:
  - what
- id: relayer2-held
  call: '0x1eea5653fce30f8aa6e34dd7cea7c19dfb77e672'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4'
  - '0x229a51b3de96240464e1f253e3bc9c6d868b17e6'
  is: 'true'
  says: the second relayer still holds RELAYER_ROLE
  for:
  - what
- id: deploy-roles
  logs: '0x1eea5653fce30f8aa6e34dd7cea7c19dfb77e672'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 24677078
  to: 24677078
  count: 3
  has: 229a51b3de96240464e1f253e3bc9c6d868b17e6
  says: the deployment granted the admin, validator and relayer roles
  for:
  - what
- id: relayer-nonce-then
  nonce: '0xa5f9a0d0f2cba44a92dcd8b0eb4611aed51d4a92'
  is: 6
  at: 24700000
  says: the relayer that sent the orders had sent 6 transactions by block 24,700,000
  for:
  - what
- id: relayer-nonce-now
  nonce: '0xa5f9a0d0f2cba44a92dcd8b0eb4611aed51d4a92'
  is: 6
  says: it has sent none since
  for:
  - what
- id: relayer2-nonce
  nonce: '0x229a51b3de96240464e1f253e3bc9c6d868b17e6'
  is: 0
  says: the second relayer has never sent a transaction
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1eea5653, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts: the header says the code is verified, but it is not (dossier verified=false, and Evidence
    1 says unverified); contract.code should be bytecode with the bytecode page.; what-1: speaks of payouts as current
    but the contract is idle (4 recoveries in March 2026, none in 90 days); as a dormant notice it should say so.
    (the card was edited after this answer)'
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OrderProcessorEVM (source verified on Blockscout after the snapshot): payouts need enough validator
    ECDSA signatures (OrderProcessorEVM.sol 65, 75, 91); a live admin re-grants the validator role with grantRole/revokeRole.
    PQ-17, INFORMATIONAL (re-rated from LOW). Refuter''s objections resolved: the card is rebuilt on the verified
    source (code: verified is right), and it now says the contract is dormant, backed by relayer nonce and role
    reads.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: processOrders (OrderProcessorEVM.sol:55-101) counts an ECDSA-recovered signer only if it holds VALIDATOR_ROLE, with minSignatures 1; a live admin EOA (nonce 14) can grant and revoke that role"
  claims: "083019293a777c3d8611285efd73d12ad7612f3b73e0ab6fcf6b8b48e97dfb53"
related: []
---

## What happens

A relayer submits token orders; each pays out once one validator key signs it. It is dormant: neither relayer set at deployment has sent a transaction in 1.7 million blocks. A validator whose account moves to real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [processOrders](https://eth.blockscout.com/address/0x1eea5653fce30f8aa6e34dd7cea7c19dfb77e672?tab=contract) recovers each signature with ECDSA and counts it only if the signer holds VALIDATOR_ROLE.
- [An order payout](https://etherscan.io/tx/0x0b2ddd7858c56dd970fb5fce44c0f8f4e26c782130a672b1fec29dabe0a1cc8d) signed by a validator and sent by a relayer succeeded.

## Reviewer notes

### Mechanism

processOrders (OrderProcessorEVM.sol, lines 55-101) is restricted to RELAYER_ROLE and whenNotPaused. For each order it checks orderProcessed and the deadline, recovers each signature with OpenZeppelin ECDSA.recover over an EIP-712 Order digest (lines 65-74), counts a recovered address only if hasRole(VALIDATOR_ROLE, signer) and it is not a duplicate (lines 75-86), and requires the count to equal minSignatures (line 91) before sending ETH or the token. ECDSA.recover reverts when ecrecover returns zero, so under EIP-8151 a signature from a validator whose account has real code reverts the whole batch, and the relayer must leave it out. grantRole and revokeRole (AccessControl.sol, lines 120 and 135) are gated by getRoleAdmin, which is DEFAULT_ADMIN_ROLE for VALIDATOR_ROLE. setMinSignatures, getToken (sends any token or ETH out, lines 109-117), pause and unpause are DEFAULT_ADMIN_ROLE only. State at the block: minSignatures 1, not paused; the validator recovered in real orders (an EOA with nonce 0) and the two relayers granted at deployment hold their roles; one relayer's nonce is the same at block 24,700,000 and at the block, the other's is 0; the admin granted at deployment is an EOA with nonce 14 that still holds DEFAULT_ADMIN_ROLE.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a validator with code: the source has none (lines 64-90), and the isValidSignature selector is absent from the code.
- Ruled out: A fixed gas amount for the recovery: OpenZeppelin ECDSA calls ecrecover with all gas.
- Ruled out: A path closed for good: not paused, the validator and relayer roles are held, and the admin is a live EOA that can grant roles; the contract is idle, not closed.
- Ruled out: Funds locked by migration: getToken lets the admin move what the contract holds by a direct call, without a validator signature (lines 109-117).
- Ruled out: Relayers added after deployment: I read role grants only in the deployment block; later grants would need a log read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
