---
id: bridgeendpointwithswap-e7909712-rotate-signer-before-migrating
format: 2
title: XLink bridge validators must rotate keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a validator moves to real code; the registry owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe79097127b837ef3c90302496c42d105aaf9ef2c'
  name: BridgeEndpointWithSwap
  project: xlink
  code: verified
  code_url: https://etherscan.io/address/0xe79097127b837ef3c90302496c42d105aaf9ef2c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x65dfacfd08afdd1cc02caf3de411661603394090'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a validator's key with grantValidators and revokeValidators before that validator's account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0xe79097127b837ef3c90302496c42d105aaf9ef2c'
  file: contracts/BridgeEndpoint.sol
  lines:
  - 460
  - 464
  has: ECDSA.recover(proofs[i].orderHash, proofs[i].signature)
  says: each proof's signer must equal the address ECDSA recovers from the order hash
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xe79097127b837ef3c90302496c42d105aaf9ef2c'
  file: contracts/BridgeEndpoint.sol
  line: 457
  has: registry.hasRole(registry.VALIDATOR_ROLE(), proofs[i].signer)
  says: each signer must hold the registry's validator role
  for:
  - evidence-1
  - what
- id: required
  source: '0xe79097127b837ef3c90302496c42d105aaf9ef2c'
  file: contracts/BridgeEndpoint.sol
  line: 445
  has: proofs.length >= registry.requiredValidators()
  says: an order needs at least the registry's required number of proofs
  for:
  - evidence-1
  - what
- id: setvalidated
  source: '0xe79097127b837ef3c90302496c42d105aaf9ef2c'
  file: contracts/BridgeEndpoint.sol
  line: 466
  has: registry.setOrderValidatedBy(orderHash, proofs[i].signer, true);
  says: validating an order writes to the registry
  for:
  - what
- id: unwrap
  source: '0xe79097127b837ef3c90302496c42d105aaf9ef2c'
  file: contracts/BridgeEndpoint.sol
  line: 330
  has: _validateOrder(orderHash, proofs);
  says: transferToUnwrap checks the validator proofs first
  for:
  - what
- id: mint
  source: '0xe79097127b837ef3c90302496c42d105aaf9ef2c'
  file: contracts/BridgeEndpoint.sol
  lines:
  - 332
  - 348
  has: IBurnable(token).mint(address(this), amount);
  says: a validated order mints burnable tokens, otherwise queues an order
  for:
  - what
- id: registry
  call: '0xe79097127b837ef3c90302496c42d105aaf9ef2c'
  fn: registry()(address)
  is: '0x13b72A19e221275D3d18ed4D9235F8F859626673'
  says: the registry this endpoint trusts
  for:
  - what
- id: reqval
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: requiredValidators()(uint256)
  is: 4
  says: four proofs are required
  for:
  - what
- id: nval
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  is: 10
  says: ten addresses hold the validator role
  for:
  - what
- id: grant
  source: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  file: contracts/BridgeRegistry.sol
  lines:
  - 150
  - 166
  has: function grantValidators(address[] calldata added) external onlyOwner
  says: the registry owner adds validators
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  source: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  file: contracts/BridgeRegistry.sol
  lines:
  - 150
  - 166
  has: function revokeValidators(address[] calldata removed) external onlyOwner
  says: the registry owner removes validators
  for:
  - action
  - evidence-2
  - justification
- id: rowner
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: owner()(address)
  is: '0x65dFacfD08AfDD1CC02Caf3DE411661603394090'
  says: the registry owner is the team multisig
  for:
  - action
  - evidence-2
  - justification
- id: conf
  call: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  fn: numConfirmationsRequired()(uint8)
  is: 3
  says: the multisig needs three confirmations
  for:
  - evidence-2
- id: nsig
  call: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: 6
  says: the multisig has six signers
  for:
  - evidence-2
- id: onlyapproved
  source: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  file: contracts/BridgeRegistry.sol
  lines:
  - 54
  - 60
  has: MultisigWallet(payable(owner())).isApproved(msg.sender)
  says: the registry's order writes accept only callers the owner multisig approves
  for:
  - evidence-3
  - what
- id: isapproved
  call: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  fn: isApproved(address)(bool)
  args:
  - '0xe79097127b837ef3c90302496c42d105aaf9ef2c'
  is: false
  says: this endpoint is not approved at the block
  for:
  - evidence-3
  - what
- id: refused
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: setOrderValidatedBy(bytes32,address,bool)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x2adee869d14c6b0a4a6e847df4a8c384ad746df4'
  - true
  from: '0xe79097127b837ef3c90302496c42d105aaf9ef2c'
  reverts_with: ALX#400
  says: the registry refuses the write when this endpoint makes it
  for:
  - evidence-3
  - what
- id: domain
  call: '0xe79097127b837ef3c90302496c42d105aaf9ef2c'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - XLink Bridge
  - 0.0.2
  - 1
  - '0xe79097127b837EF3C90302496c42d105AAF9eF2C'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the contract's signing domain names it XLink Bridge
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e7909712, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: XLink BridgeEndpointWithSwap: transfers need signatures from 4 of the registry''s 10 validators,
    recovered with ECDSA with no ERC-1271 path; the registry''s owner, a live 3-of-6 multisig, can replace validators
    with grantValidators and revokeValidators. Dormant at the block (the multisig has not approved this endpoint)
    but it can approve it again. PQ-17 migration notice, re-rated from LOW to INFORMATIONAL; project xlink from
    the on-chain EIP-712 domain. The refuter agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateOrder (BridgeEndpoint.sol 445-466) needs 4 ECDSA proofs from registry validators the owner multisig can replace (BridgeRegistry.sol 150-166); isApproved false shows dormancy"
  claims: "aa36c1e2b707d8b8278d9d9a48e12c7df328eeb2d71395adea4e705c4b7387c9"
related: []
---

## What happens

This bridge endpoint mints or queues bridged tokens when four of ten registry validators sign the order with ECDSA. A validator whose account takes real code can no longer sign; an EIP-7702 delegation still can. Today the registry refuses this endpoint's writes, so these orders revert.

## Evidence

- [_validateOrder](https://etherscan.io/address/0xe79097127b837ef3c90302496c42d105aaf9ef2c#code) needs the registry's required count of proofs, each from a validator and recovered with ECDSA.
- [grantValidators and revokeValidators](https://etherscan.io/address/0x13b72a19e221275d3d18ed4d9235f8f859626673#code) let the registry's owner, a 3-of-6 multisig, replace validators.
- [isApproved](https://etherscan.io/address/0x65dfacfd08afdd1cc02caf3de411661603394090#readContract) is false for this endpoint, so the registry refuses the writes its signed orders need.

## Reviewer notes

### Mechanism

transferToUnwrap (BridgeEndpoint.sol 302-350) and transferToSwap (BridgeEndpointWithSwap.sol 266-343) are relayer-only and call _validateOrder (BridgeEndpoint.sol 440-469): it needs proofs.length >= registry.requiredValidators() (4 at the block), and for each proof requires the signer to hold VALIDATOR_ROLE in the immutable registry 0x13b7...6673 (10 members) and to equal OpenZeppelin ECDSA.recover of the order hash; then it calls registry.setOrderValidatedBy and setOrderSent. Under EIP-8151 a validator with real code recovers nothing and ECDSA.recover reverts, so its proof fails the whole call; a relayer can still submit four other proofs. The registry owner 0x65df...4090 (MultisigWallet, 3 of 6 signers, all EOAs at the block) can grantValidators and revokeValidators (registry source, lines 150-166). At the block the registry's onlyApproved modifier (lines 54-60) asks MultisigWallet(owner()).isApproved(msg.sender), which is false for this endpoint; the only APPROVED_ROLE member is the other endpoint 0xb1c3...c94d on the same registry. So both signed functions revert today. The multisig can approve this endpoint by calling grantRole(APPROVED_ROLE) on itself (MultisigWallet.sol 92-105), which reopens the path; the card states the dormancy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for validators with code: _validateOrder only compares the ECDSA.recover result (BridgeEndpoint.sol 460-464).
- Ruled out: path closed for good: the endpoint is unpaused and the registry owner multisig, whose signers are EOAs, can approve it through grantRole(APPROVED_ROLE).
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA.recover, which forwards all gas.
- Ruled out: the other endpoint 0xb1c34a9f630edb880f289683cfac2f923b31c94d runs different code (19,629 bytes against 20,167) and is its own row if it has one.
- Ruled out: any validator already a contract: all ten VALIDATOR_ROLE members have no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
