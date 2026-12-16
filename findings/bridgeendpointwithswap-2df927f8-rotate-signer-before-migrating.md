---
id: bridgeendpointwithswap-2df927f8-rotate-signer-before-migrating
format: 2
title: XLink swap endpoint validators must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a validator moves to real code; the registry's owner can then swap that validator's key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2df927f8b46d74142fa3ddbd0626c1dcc93d4ee4'
  name: BridgeEndpointWithSwap
  project: xlink
  code: verified
  code_url: https://etherscan.io/address/0x2df927f8b46d74142fa3ddbd0626c1dcc93d4ee4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x65dfacfd08afdd1cc02caf3de411661603394090'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a validator's address with revokeValidators and grantValidators before that validator moves its
  account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2df927f8b46d74142fa3ddbd0626c1dcc93d4ee4'
  file: contracts/BridgeEndpoint.sol
  lines:
  - 440
  - 444
  has: ECDSA.recover(proofs[i].orderHash, proofs[i].signature)
  says: each proof's signer must equal the ECDSA-recovered address
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x2df927f8b46d74142fa3ddbd0626c1dcc93d4ee4'
  file: contracts/BridgeEndpoint.sol
  lines:
  - 436
  - 439
  has: registry.hasRole(registry.VALIDATOR_ROLE(), proofs[i].signer)
  says: each signer must hold the registry's validator role
  for:
  - evidence-1
- id: required
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: requiredValidators()(uint256)
  is: '4'
  says: the registry requires 4 validator proofs per order
  for:
  - what
- id: registry
  call: '0x2df927f8b46d74142fa3ddbd0626c1dcc93d4ee4'
  fn: registry()(address)
  is: '0x13b72A19e221275D3d18ed4D9235F8F859626673'
  says: this endpoint uses the registry 0x13b7…6673
  for:
  - what
- id: no1271
  bytecode: '0x2df927f8b46d74142fa3ddbd0626c1dcc93d4ee4'
  has: 1626ba7e
  absent: true
  says: the endpoint's code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: rotate
  source: '0x2df927f8b46d74142fa3ddbd0626c1dcc93d4ee4'
  file: contracts/BridgeRegistry.sol
  lines:
  - 161
  - 171
  has: function revokeValidators(address[] calldata removed) external onlyOwner
  says: the registry owner grants and revokes the validator role
  for:
  - action
  - justification
- id: sel-grant
  selector: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: grantValidators(address[])
  says: the deployed registry has grantValidators
  for:
  - action
- id: sel-revoke
  selector: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: revokeValidators(address[])
  says: the deployed registry has revokeValidators
  for:
  - action
- id: regowner
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: owner()(address)
  is: '0x65dFacfD08AfDD1CC02Caf3DE411661603394090'
  says: the registry owner is the team multisig 0x65df…4090
  for:
  - action
  - justification
- id: notapproved
  call: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  fn: isApproved(address)(bool)
  args:
  - '0x2df927f8b46d74142fa3ddbd0626c1dcc93d4ee4'
  is: 'false'
  says: the owner multisig does not approve this endpoint
  for:
  - what
- id: approvedcheck
  source: '0x2df927f8b46d74142fa3ddbd0626c1dcc93d4ee4'
  file: contracts/BridgeRegistry.sol
  lines:
  - 54
  - 60
  has: MultisigWallet(payable(owner())).isApproved(msg.sender)
  says: the registry's order-marking functions accept only callers the owner multisig approves
  for:
  - what
- id: marks
  source: '0x2df927f8b46d74142fa3ddbd0626c1dcc93d4ee4'
  file: contracts/BridgeEndpoint.sol
  lines:
  - 446
  - 448
  has: registry.setOrderValidatedBy(orderHash, proofs[i].signer, true);
  says: _validateOrder marks every order in the registry
  for:
  - what
- id: revert
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: setOrderValidatedBy(bytes32,address,bool)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x2AdeE869D14C6B0a4a6e847Df4a8C384aD746Df4'
  - true
  from: '0x2df927f8b46d74142fa3ddbd0626c1dcc93d4ee4'
  reverts_with: ALX#400
  says: the registry refuses this endpoint's order marking with NOT_AUTHORIZED
  for:
  - what
- id: team
  call: '0x2df927f8b46d74142fa3ddbd0626c1dcc93d4ee4'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - XLink Bridge
  - 0.0.2
  - 1
  - '0x2df927f8b46d74142fa3ddbd0626c1dcc93d4ee4'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the contract's EIP-712 domain names it XLink Bridge
  for:
  - project
- id: msig-live
  nonce: '0xf289bbc3207322bb5531b041540ad2119c01adc2'
  min: 183
  says: a signer of the owner multisig has sent transactions
  for:
  - what
- id: msig-grant
  source: '0x2df927f8b46d74142fa3ddbd0626c1dcc93d4ee4'
  file: contracts/MultisigWallet.sol
  lines:
  - 92
  - 105
  has: return target == address(this) || hasRole(APPROVED_ROLE, target);
  says: the multisig approves callers holding APPROVED_ROLE, which it grants through its own executed transactions
  for:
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
- who: r-2df927f8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: XLink Bridge endpoint (plain contract) that releases transfers when at least 4 of the registry''s
    validators, each holding its validator role, sign with ECDSA; no ERC-1271 path. Re-rated from LOW to an INFORMATIONAL
    migration notice (PQ-17): nothing breaks unless a validator''s account takes real code, and the registry''s
    live 3-of-6 owner multisig can revoke and grant validators first. The endpoint is dormant (the registry does
    not approve it at the block, so signed transfers revert) but the multisig can approve it again, as the card
    states; it holds nothing of ETH or its 16 approved tokens. The team rests on the EIP-712 domain name XLink Bridge.
    The refuter agreed with no objections; no corrections to the author''s text.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: 4-of-registry ECDSA validators, no ERC-1271, endpoint not approved so marking reverts (dormant), live owner multisig can restart and rotate."
  claims: "9e1ac1ab9d6192ab2956dc88501994cfa95fe3214f5ba96eb3ef622999fcaea4"
related: []
---

## What happens

This bridge endpoint releases and swaps transfers only when 4 registry validators sign the order with ECDSA. A validator that moves its account to real code stops counting; an EIP-7702 delegation keeps working. It is dormant: its owner multisig does not approve it, so signed transfers revert.

## Evidence

- [_validateOrder](https://etherscan.io/address/0x2df927f8b46d74142fa3ddbd0626c1dcc93d4ee4#code) requires each signer to hold the registry's validator role and to equal the ECDSA-recovered address.

## Reviewer notes

### Mechanism

transferToSwap (BridgeEndpointWithSwap) and transferToUnwrap (BridgeEndpoint) hash the order with EIP-712 and call _validateOrder (BridgeEndpoint.sol, lines 420-449). It requires at least registry.requiredValidators() proofs (4 at the block, with 10 validator role members, all accounts without code), checks each signer holds VALIDATOR_ROLE in the registry 0x13b7…6673, requires signer == ECDSA.recover(orderHash, signature), then calls registry.setOrderValidatedBy and setOrderSent. Those registry functions are onlyApproved: the registry owner, MultisigWallet 0x65df…4090, must answer isApproved(msg.sender). At the block it answers false for this endpoint (only 0xb1c3…c94d holds APPROVED_ROLE), so an eth_call of setOrderValidatedBy from this endpoint reverts ALX#400 (NOT_AUTHORIZED) and every signed transfer here reverts. The multisig (3 of 6 signers, four of which have sent transactions) can grant this endpoint APPROVED_ROLE through a transaction it executes itself, and so restart it. The registry owner rotates validators with grantValidators and revokeValidators (BridgeRegistry.sol, lines 161-171).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for validators with code: _validateOrder compares only the ECDSA-recovered address (lines 440-444) and the runtime code holds no isValidSignature(bytes32,bytes) selector.
- Ruled out: a path closed for good: the endpoint is not paused, and the owner multisig, whose signers are active, can approve it again through grantRole (MultisigWallet.sol, lines 92-105).
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA.recover, a plain staticcall to the precompile forwarding all gas.
- Ruled out: the approved endpoint 0xb1c34a9f630edb880f289683cfac2f923b31c94d runs other code (19,629 bytes) with the same registry; it is a separate row if filed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
