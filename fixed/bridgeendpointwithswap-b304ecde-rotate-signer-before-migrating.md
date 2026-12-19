---
id: bridgeendpointwithswap-b304ecde-rotate-signer-before-migrating
format: 2
title: Bridge validators must rotate keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: A validator whose account takes real code stops counting; the registry owner can replace the validator's
  address first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638'
  name: BridgeEndpointWithSwap
  code: verified
  code_url: https://etherscan.io/address/0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638#code
  copies: 1
  upgradeable: 'no'
  admin: '0x65dfacfd08afdd1cc02caf3de411661603394090'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace any validator address with revokeValidators and grantValidators before that validator's account
  takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638'
  file: contracts/BridgeEndpoint.sol
  lines:
  - 440
  - 444
  has: proofs[i].signer == ECDSA.recover(proofs[i].orderHash, proofs[i].signature)
  says: each proof must recover to the signer it names
  for:
  - evidence-1
  - justification
  - what
- id: validator-role
  source: '0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638'
  file: contracts/BridgeEndpoint.sol
  lines:
  - 436
  - 439
  has: registry.hasRole(registry.VALIDATOR_ROLE(), proofs[i].signer)
  says: each proof signer must hold the registry validator role
  for:
  - action
  - evidence-1
  - justification
  - what
- id: distinct
  source: '0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638'
  file: contracts/BridgeEndpoint.sol
  lines:
  - 430
  - 434
  has: '!registry.orderValidatedBy(orderHash, proofs[i].signer)'
  says: the same signer cannot count twice for one order
  for:
  - what
- id: threshold-src
  source: '0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638'
  file: contracts/BridgeEndpoint.sol
  lines:
  - 420
  - 428
  has: proofs.length >= registry.requiredValidators()
  says: _validateOrder requires at least the registry's required proofs
  for:
  - what
- id: record-validated
  source: '0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638'
  file: contracts/BridgeEndpoint.sol
  line: 446
  has: registry.setOrderValidatedBy(orderHash, proofs[i].signer, true);
  says: _validateOrder records each validated proof in the registry
  for:
  - evidence-3
  - what
- id: record-sent
  source: '0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638'
  file: contracts/BridgeEndpoint.sol
  line: 448
  has: registry.setOrderSent(orderHash, true);
  says: _validateOrder marks the order sent in the registry
  for:
  - evidence-3
  - what
- id: threshold
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: requiredValidators()(uint256)
  is: 4
  says: the registry requires four proofs per order
  for:
  - evidence-2
  - what
- id: validators
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  is: 10
  says: ten addresses hold the validator role
  for:
  - evidence-2
  - what
- id: paused
  call: '0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638'
  fn: paused()(bool)
  is: false
  says: the endpoint is not paused
  for:
  - notes
- id: registry
  call: '0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638'
  fn: registry()(address)
  is: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  says: the endpoint reads validators from this registry
  for:
  - notes
- id: ep-owner
  call: '0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638'
  fn: owner()(address)
  is: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  says: the endpoint owner is this multisig
  for:
  - evidence-3
  - what
- id: reg-owner
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: owner()(address)
  is: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  says: the registry owner is the same multisig
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grant
  source: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  file: contracts/BridgeRegistry.sol
  line: 154
  has: function grantValidators(address[] calldata added) external onlyOwner
  says: the registry owner can add validator addresses
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  source: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  file: contracts/BridgeRegistry.sol
  line: 160
  has: function revokeValidators(address[] calldata removed) external onlyOwner
  says: the registry owner can remove validator addresses
  for:
  - action
  - evidence-2
  - justification
- id: only-approved
  source: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  file: contracts/BridgeRegistry.sol
  lines:
  - 53
  - 59
  has: MultisigWallet(payable(owner())).isApproved(msg.sender)
  says: the registry accepts order writes only from an approved sender
  for:
  - evidence-3
  - what
- id: approved
  call: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  fn: isApproved(address)(bool)
  args:
  - '0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638'
  is: false
  says: the owner multisig has not approved the endpoint
  for:
  - evidence-3
  - what
- id: guard
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: setOrderValidatedBy(bytes32,address,bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x2AdeE869D14C6B0a4a6e847Df4a8C384aD746Df4'
  - true
  from: '0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638'
  reverts_with: ALX#400
  says: the registry rejects the endpoint recording a validated proof
  for:
  - evidence-3
  - what
- id: guard-sent
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: setOrderSent(bytes32,bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - true
  from: '0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638'
  reverts_with: ALX#400
  says: the registry rejects the endpoint marking an order sent
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  is: contract
  bytes: 8030
  says: the owner multisig is a contract with code
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: owner-signers
  call: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: 6
  says: six addresses hold the multisig signer role
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: owner-threshold
  call: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  fn: numConfirmationsRequired()(uint8)
  is: 3
  says: the multisig requires three confirmations
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: owner-txs
  call: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  fn: getTransactionCount()(uint256)
  is: 40
  says: the multisig has recorded 40 transactions
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: owner-exec
  selector: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  fn: executeTransaction(uint256)
  says: the multisig runtime code has executeTransaction
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: owner-grant
  selector: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  fn: grantRole(bytes32,address)
  says: the multisig runtime code has grantRole
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: owner-submit
  selector: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  fn: submitTransaction(address[],uint256[],bytes[])
  says: the multisig runtime code has submitTransaction
  for:
  - what
- id: owner-confirm
  selector: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  fn: confirmTransaction(uint256)
  says: the multisig runtime code has confirmTransaction
  for:
  - what
- id: owner-isapproved
  source: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  file: contracts/MultisigWallet.sol
  lines:
  - 92
  - 94
  has: return target == address(this) || hasRole(APPROVED_ROLE, target);
  says: isApproved accepts the wallet itself or an approved role holder
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: owner-grant-src
  source: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  file: contracts/MultisigWallet.sol
  lines:
  - 96
  - 105
  has: public override(AccessControl, IAccessControl) onlySelf
  says: grantRole can only be called by the wallet itself
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: owner-exec-conf
  source: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  file: contracts/MultisigWallet.sol
  lines:
  - 161
  - 170
  has: transaction.numConfirmations >= numConfirmationsRequired
  says: executeTransaction requires the confirmation threshold
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: owner-exec-call
  source: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  file: contracts/MultisigWallet.sol
  lines:
  - 174
  - 177
  has: transaction.targets[i].call{
  says: executeTransaction calls the recorded targets from the wallet
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: owner-submit-src
  source: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  file: contracts/MultisigWallet.sol
  lines:
  - 121
  - 125
  has: function submitTransaction(
  says: a signer submits a multisig transaction
  for:
  - evidence-2
  - what
- id: owner-confirm-src
  source: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  file: contracts/MultisigWallet.sol
  lines:
  - 145
  - 149
  has: function confirmTransaction(
  says: a signer confirms a multisig transaction
  for:
  - evidence-2
  - what
- id: ecrecover
  source: '0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 138
  - 142
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: a recovery that yields nothing returns the zero address and an error
  for:
  - evidence-1
  - what
- id: revert
  source: '0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 27
  has: 'else if (error == RecoverError.InvalidSignature) { revert("ECDSA: invalid signature");'
  says: ECDSA.recover reverts when recovery returns the zero address
  for:
  - evidence-1
  - justification
  - what
- id: unwrap-entry
  source: '0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638'
  file: contracts/BridgeEndpoint.sol
  lines:
  - 282
  - 310
  has: function transferToUnwrap(
  says: transferToUnwrap is an external entry point
  for:
  - what
- id: unwrap-validate
  source: '0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638'
  file: contracts/BridgeEndpoint.sol
  line: 310
  has: _validateOrder(orderHash, proofs);
  says: transferToUnwrap validates its order with validator proofs
  for:
  - evidence-1
  - what
- id: swap-entry
  source: '0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638'
  file: contracts/BridgeEndpointWithSwap.sol
  lines:
  - 213
  - 250
  has: function transferToSwap(
  says: transferToSwap is an external entry point
  for:
  - what
- id: swap-validate
  source: '0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638'
  file: contracts/BridgeEndpointWithSwap.sol
  line: 250
  has: _validateOrder(orderHash, proofs);
  says: transferToSwap validates its order with validator proofs
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 signature check exists in the runtime code
  for:
  - notes
- id: relayers
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4'
  is: 1
  says: one address holds the relayer role
  for:
  - notes
- id: tokens
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x313a1ca32688f90ef7c8caf0e8b642034aa18e1ea22c0ab0fed9173411b8c1f6'
  is: 16
  says: sixteen tokens are approved in the registry
  for:
  - notes
- id: signer-nonce-1
  nonce: '0xf289bbc3207322bb5531b041540ad2119c01adc2'
  min: 1
  says: a multisig signer account has sent transactions
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: signer-nonce-2
  nonce: '0xdba6716a3894932518351bec639e2afabe252d7c'
  min: 1
  says: a multisig signer account has sent transactions
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: signer-nonce-3
  nonce: '0x321f7d116f980fac4415262e50f674effd5ff58d'
  min: 1
  says: a multisig signer account has sent transactions
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: signer-nonce-4
  nonce: '0x5f8be531342d5421a980fa3c796d4c14f4a671e9'
  min: 1
  says: a multisig signer account has sent transactions
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b304ecde, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): Bridge orders need ECDSA signatures from at
    least four of the registry''s ten validators, checked with ECDSA.recover against VALIDATOR_ROLE; no ERC-1271
    path. At block 26,438,999 the path is dormant: the owner multisig has not approved the endpoint, so validation
    reverts, and it can approve it. A validator whose account takes real code stops counting until the registry
    owner replaces its address with revokeValidators and grantValidators; an EIP-7702 delegation still works. Refuter
    agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and reads show order validation recovers ECDSA proofs from 10 validators requiring 4, registry owner can replace validators; path dormant because endpoint not approved."
  claims: "42ce94b39896370b1eb9141ada13d8fc140a05b86344d6b7059a72363540426c"
related: []
---

## What happens

Bridge orders need ECDSA signatures from four or more of the registry's ten validators. A validator whose account takes real code stops counting; an EIP-7702 delegation still works. The path is dormant: the owner multisig has not approved the endpoint, so validation reverts; it can approve it.

## Evidence

- The [verified source](https://etherscan.io/address/0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638#code) checks the proof signer is a validator and matches ECDSA.recover, which reverts on zero.
- The [registry](https://etherscan.io/address/0x13b72a19e221275d3d18ed4d9235f8f859626673#code) requires four proofs, lists ten validators and lets its owner replace them.
- The [owner multisig](https://etherscan.io/address/0x65dfacfd08afdd1cc02caf3de411661603394090#code) has not approved this endpoint, so validation reverts; six signers, three confirmations, 40 transactions.

## Reviewer notes

### Mechanism

transferToUnwrap (BridgeEndpoint.sol lines 282-310) and transferToSwap (BridgeEndpointWithSwap.sol lines 213-250) build an EIP-712 order hash and call _validateOrder (BridgeEndpoint.sol lines 420-449). It requires proofs.length >= registry.requiredValidators(), then for each proof: not already validated for this order, the same order hash, registry.hasRole(VALIDATOR_ROLE, signer), and signer == ECDSA.recover(orderHash, signature); then registry.setOrderValidatedBy (line 446) and registry.setOrderSent (line 448). ECDSA.recover calls ecrecover and reverts (ECDSA.sol lines 26-27, 139-141) on address(0), so under EIP-8151 a validator with real code cannot pass. The registry's onlyApproved guard (BridgeRegistry.sol lines 53-59) requires MultisigWallet(owner()).isApproved(msg.sender): endpoint and registry owner() are the same multisig and isApproved(endpoint) is false, so the endpoint's setOrderValidatedBy and setOrderSent calls revert ALX#400 at the block; the signed path is dormant. The owner multisig is a MultisigWallet with 6 signers (four with nonces 63-183), 3 confirmations, 40 transactions, grantRole onlySelf and executeTransaction calling arbitrary targets; its signers can grant APPROVED_ROLE to the endpoint and reopen the path. The registry requires 4 proofs, has 10 validators, 1 relayer and 16 approved tokens; the endpoint is not paused. The registry owner can replace validator addresses with revokeValidators and grantValidators (BridgeRegistry.sol lines 154-164).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: _validateOrder uses ECDSA.recover and the runtime code has no isValidSignature selector (no1271); all 36 selectors map to the source functions and public getters, and ECDSA.recover appears only at BridgeEndpoint.sol line 442.
- Ruled out: Signature re-checked later: the proof is checked in the same call that records or executes the order, so this is a migration notice, not a signature re-check.
- Ruled out: Fixed gas: no gas amount is fixed on the recovery path; ECDSA.recover forwards all gas. The dossier lists no replay and no sender gas limit claim is made.
- Ruled out: Proxy/upgradeable: not a proxy, no DELEGATECALL and no upgrade selector; the code runs at this address; row copies 1.
- Ruled out: Path state: not paused; registry requires 4 proofs, has 10 validators, 1 relayer and 16 approved tokens; the endpoint is not approved by the owner multisig, so _validateOrder reverts at registry.setOrderValidatedBy (ALX#400). Dormant, not closed for good: the owner multisig can grant APPROVED_ROLE to the endpoint.
- Ruled out: Value: the tool reads 0 ETH and no priced tokens; the card makes no claim about unpriced tokens or an owner sweep.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
