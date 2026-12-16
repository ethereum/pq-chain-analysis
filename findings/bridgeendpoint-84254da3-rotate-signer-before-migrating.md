---
id: bridgeendpoint-84254da3-rotate-signer-before-migrating
format: 2
title: Bridge rejects a validator's signatures once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'The path is dormant: the registry owner has not approved this endpoint; it can approve it and replace
  validator keys.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x84254da34abe4678017a5bf78506b48490ce4547'
  name: BridgeEndpoint
  code: verified
  code_url: https://etherscan.io/address/0x84254da34abe4678017a5bf78506b48490ce4547#code
  copies: 2
  family: c8daf0315b9547dcc3f68fa652da7e3f
  upgradeable: 'no'
  admin: '0x65dfacfd08afdd1cc02caf3de411661603394090'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a validator's key with revokeValidators and grantValidators before it moves to real code; the owner
  must also approve the endpoint.
evidence_level: source
checks:
- id: recover
  source: '0x84254da34abe4678017a5bf78506b48490ce4547'
  file: contracts/BridgeEndpoint.sol
  lines:
  - 328
  - 332
  has: proofs[i].signer == ECDSA.recover(proofs[i].orderHash, proofs[i].signature)
  says: each proof is recovered with ECDSA and compared with its stated signer
  for:
  - evidence-1
  - what
- id: validator
  source: '0x84254da34abe4678017a5bf78506b48490ce4547'
  file: contracts/BridgeEndpoint.sol
  line: 325
  has: registry.hasRole(registry.VALIDATOR_ROLE(), proofs[i].signer)
  says: each proof signer must hold the registry's validator role
  for:
  - evidence-1
  - what
- id: distinct
  source: '0x84254da34abe4678017a5bf78506b48490ce4547'
  file: contracts/BridgeEndpoint.sol
  lines:
  - 318
  - 322
  has: '!registry.orderValidatedBy(orderHash, proofs[i].signer)'
  says: the same signer cannot supply two proofs for one order
  for:
  - what
- id: min-proofs
  source: '0x84254da34abe4678017a5bf78506b48490ce4547'
  file: contracts/BridgeEndpoint.sol
  lines:
  - 312
  - 315
  has: proofs.length >= registry.requiredValidators()
  says: an order needs at least the registry's required number of proofs
  for:
  - evidence-1
  - what
- id: relayer-only
  source: '0x84254da34abe4678017a5bf78506b48490ce4547'
  file: contracts/BridgeEndpoint.sol
  lines:
  - 83
  - 89
  has: registry.hasRole(registry.RELAYER_ROLE(), msg.sender)
  says: only an approved relayer can call transferToUnwrap
  for:
  - what
- id: token-approved
  source: '0x84254da34abe4678017a5bf78506b48490ce4547'
  file: contracts/BridgeEndpoint.sol
  lines:
  - 75
  - 81
  has: registry.hasRole(registry.APPROVED_TOKEN(), token)
  says: the order's token must hold the approved-token role
  for:
  - notes
- id: invalid-revert
  source: '0x84254da34abe4678017a5bf78506b48490ce4547'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: OZ ECDSA reverts when ecrecover returns address(0)
  for:
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the EIP at the pinned commit still recovers a 7702 delegation and rejects real code
  for:
  - what
- id: required
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: requiredValidators()(uint256)
  is: 4
  says: the registry requires 4 validator signatures
  for:
  - evidence-1
  - evidence-2
  - what
- id: validator-count
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  is: 10
  says: 10 addresses hold the validator role at the block
  for:
  - evidence-2
  - what
- id: relayer-count
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4'
  is: 1
  says: one address holds the relayer role at the block
  for:
  - notes
- id: approved-token-count
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x313a1ca32688f90ef7c8caf0e8b642034aa18e1ea22c0ab0fed9173411b8c1f6'
  is: 16
  says: 16 addresses hold the approved-token role at the block
  for:
  - notes
- id: paused
  call: '0x84254da34abe4678017a5bf78506b48490ce4547'
  fn: paused()(bool)
  is: false
  says: the endpoint is not paused at the block
  for:
  - notes
- id: grant
  source: '0x84254da34abe4678017a5bf78506b48490ce4547'
  file: contracts/BridgeRegistry.sol
  lines:
  - 161
  - 165
  has: function grantValidators(address[] calldata added) external onlyOwner
  says: the registry owner can add validators
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0x84254da34abe4678017a5bf78506b48490ce4547'
  file: contracts/BridgeRegistry.sol
  lines:
  - 167
  - 171
  has: function revokeValidators(address[] calldata removed) external onlyOwner
  says: the registry owner can remove validators
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold-setter
  source: '0x84254da34abe4678017a5bf78506b48490ce4547'
  file: contracts/BridgeRegistry.sol
  lines:
  - 97
  - 107
  has: requiredValidators = _requiredValidators;
  says: setRequiredValidators, onlyOwner, changes the threshold
  for:
  - notes
- id: registry-owner
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: owner()(address)
  is: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  says: the registry owner is the 0x65df... wallet
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  is: contract
  says: the owner is a deployed contract, not an empty address
  for:
  - notes
- id: owner-quorum
  call: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  fn: numConfirmationsRequired()(uint8)
  is: 3
  says: the owner requires 3 confirmations to execute a transaction
  for:
  - notes
- id: owner-signers
  call: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: 6
  says: the owner has 6 signers
  for:
  - notes
- id: no-1271
  bytecode: '0x84254da34abe4678017a5bf78506b48490ce4547'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: same-call
  source: '0x84254da34abe4678017a5bf78506b48490ce4547'
  file: contracts/BridgeEndpoint.sol
  lines:
  - 191
  - 220
  has: _validateOrder(orderHash, proofs);
  says: transferToUnwrap validates the proofs in the same call that uses them
  for:
  - notes
- id: finalize-src
  source: '0x84254da34abe4678017a5bf78506b48490ce4547'
  file: contracts/BridgeEndpoint.sol
  lines:
  - 339
  - 342
  has: _require(orderPackage.recipient != address(0), Errors.INVALID_ORDER);
  says: finalizeUnwrap only pays an order already recorded in unwrapSent
  for:
  - notes
- id: ecdsa-builtin
  source: '0x84254da34abe4678017a5bf78506b48490ce4547'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover builtin, with no fixed gas amount
  for:
  - notes
- id: only-approved-src
  source: '0x84254da34abe4678017a5bf78506b48490ce4547'
  file: contracts/BridgeRegistry.sol
  lines:
  - 54
  - 60
  has: MultisigWallet(payable(owner())).isApproved(msg.sender)
  says: the registry's onlyApproved checks the multisig owner's isApproved on the caller
  for:
  - what
- id: set-validated-src
  source: '0x84254da34abe4678017a5bf78506b48490ce4547'
  file: contracts/BridgeRegistry.sol
  lines:
  - 189
  - 198
  has: external onlyApproved
  says: setOrderValidatedBy carries the onlyApproved modifier
  for:
  - what
- id: approve-self-src
  source: '0x84254da34abe4678017a5bf78506b48490ce4547'
  file: contracts/MultisigWallet.sol
  lines:
  - 92
  - 94
  has: return target == address(this) || hasRole(APPROVED_ROLE, target);
  says: isApproved is true only for the wallet itself or an APPROVED_ROLE holder
  for:
  - what
- id: grant-role-self-src
  source: '0x84254da34abe4678017a5bf78506b48490ce4547'
  file: contracts/MultisigWallet.sol
  lines:
  - 96
  - 105
  has: ) public override(AccessControl, IAccessControl) onlySelf {
  says: grantRole can only be called by the wallet itself, through executeTransaction
  for:
  - action
  - what
- id: execute-src
  source: '0x84254da34abe4678017a5bf78506b48490ce4547'
  file: contracts/MultisigWallet.sol
  lines:
  - 161
  - 187
  has: transaction.numConfirmations >= numConfirmationsRequired
  says: executeTransaction runs calls once 3 signers confirm
  for:
  - action
- id: endpoint-registry
  call: '0x84254da34abe4678017a5bf78506b48490ce4547'
  fn: registry()(address)
  is: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  says: the endpoint reads the 0x13b7... registry
  for:
  - notes
- id: multisig-quorum
  call: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  fn: numConfirmationsRequired()(uint8)
  is: 3
  says: the owner wallet requires 3 confirmations
  for:
  - action
  - evidence-2
  - justification
  - what
- id: multisig-signers
  call: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: 6
  says: the owner wallet has 6 signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: multisig-txs
  call: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  fn: getTransactionCount()(uint256)
  is: 40
  says: the owner wallet has submitted 40 transactions by the block
  for:
  - action
  - what
- id: signer-active
  nonce: '0xf289bbc3207322bb5531b041540ad2119c01adc2'
  min: 1
  says: a multisig signer has sent 183 transactions by the block
  for:
  - action
- id: is-approved-false
  call: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  fn: isApproved(address)(bool)
  args:
  - '0x84254da34abe4678017a5bf78506b48490ce4547'
  is: false
  says: the owner wallet has not approved the endpoint
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approved-count
  call: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x4a0c3698e72495f6d49f6ef074f2b34cac5b153c817a7cc37789cccbb873cf5d'
  is: 1
  says: only one address holds the wallet's APPROVED_ROLE
  for:
  - what
- id: approved-member
  call: '0x65dfacfd08afdd1cc02caf3de411661603394090'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x4a0c3698e72495f6d49f6ef074f2b34cac5b153c817a7cc37789cccbb873cf5d'
  - 0
  is: '0xb1c34a9f630edb880f289683cfac2f923b31c94d'
  says: the only approved address is 0xB1c3..., another contract
  for:
  - evidence-2
  - justification
  - what
- id: set-validated-reverts
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: setOrderValidatedBy(bytes32,address,bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x2adee869d14c6b0a4a6e847df4a8c384ad746df4'
  - true
  from: '0x84254da34abe4678017a5bf78506b48490ce4547'
  reverts_with: ALX#400
  says: the endpoint is refused NOT_AUTHORIZED when it records a validated order
  for:
  - justification
  - what
- id: set-sent-reverts
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: setOrderSent(bytes32,bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - true
  from: '0x84254da34abe4678017a5bf78506b48490ce4547'
  reverts_with: ALX#400
  says: the endpoint is refused NOT_AUTHORIZED when it marks an order sent
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x84254da34abe4678017a5bf78506b48490ce4547'
  is: 0
  says: the endpoint holds 0 wei at the block
  for:
  - notes
- id: endpoint-code
  code: '0x84254da34abe4678017a5bf78506b48490ce4547'
  is: contract
  bytes: 13671
  says: the endpoint address holds 13,671 bytes of contract code
  for:
  - notes
- id: eip1967-impl-zero
  storage: '0x84254da34abe4678017a5bf78506b48490ce4547'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: eip1967-admin-zero
  storage: '0x84254da34abe4678017a5bf78506b48490ce4547'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0'
  says: the EIP-1967 admin slot is empty
  for:
  - notes
- id: validator-member-0
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  - 0
  is: '0x2adee869d14c6b0a4a6e847df4a8c384ad746df4'
  says: validator role member 0 is 0x2Ade...
  for:
  - notes
- id: validator-member-1
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  - 1
  is: '0xe7f2550bb6da068a32fc745fac39fd1a1cc75aac'
  says: validator role member 1 is 0xe7f2...
  for:
  - notes
- id: validator-member-2
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  - 2
  is: '0x105ad79a0233757fca9a413da55d121101cd1d2e'
  says: validator role member 2 is 0x105A...
  for:
  - notes
- id: validator-member-3
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  - 3
  is: '0x24944c0977009f05499c6c2d238a37ea5d222c38'
  says: validator role member 3 is 0x2494...
  for:
  - notes
- id: validator-member-4
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  - 4
  is: '0x8c3596fcd0be66dfbf36d5c4a3c032aa5443a5ae'
  says: validator role member 4 is 0x8C35...
  for:
  - notes
- id: validator-member-5
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  - 5
  is: '0x41b1c8f57b54940fe15b28a27f6d79b76f000001'
  says: validator role member 5 is 0x41b1...
  for:
  - notes
- id: validator-member-6
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  - 6
  is: '0x2fae8f8c04f1d988795be9b34b924763b4b8d54a'
  says: validator role member 6 is 0x2Fae...
  for:
  - notes
- id: validator-member-7
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  - 7
  is: '0x20960d0dc501f7d28c0bf5d48a2de9af0b0ec986'
  says: validator role member 7 is 0x2096...
  for:
  - notes
- id: validator-member-8
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  - 8
  is: '0xc1225cc480a6db357ab856563a8569febcdf80d9'
  says: validator role member 8 is 0xC122...
  for:
  - notes
- id: validator-member-9
  call: '0x13b72a19e221275d3d18ed4d9235f8f859626673'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  - 9
  is: '0x86ad1839301f6ccfe61bae7e593a0a28280851a3'
  says: validator role member 9 is 0x86aD...
  for:
  - notes
- id: validator-code-0
  code: '0x2adee869d14c6b0a4a6e847df4a8c384ad746df4'
  is: empty
  says: validator 0 has no code at the block
  for:
  - notes
- id: validator-code-1
  code: '0xe7f2550bb6da068a32fc745fac39fd1a1cc75aac'
  is: empty
  says: validator 1 has no code at the block
  for:
  - notes
- id: validator-code-2
  code: '0x105ad79a0233757fca9a413da55d121101cd1d2e'
  is: empty
  says: validator 2 has no code at the block
  for:
  - notes
- id: validator-code-3
  code: '0x24944c0977009f05499c6c2d238a37ea5d222c38'
  is: empty
  says: validator 3 has no code at the block
  for:
  - notes
- id: validator-code-4
  code: '0x8c3596fcd0be66dfbf36d5c4a3c032aa5443a5ae'
  is: empty
  says: validator 4 has no code at the block
  for:
  - notes
- id: validator-code-5
  code: '0x41b1c8f57b54940fe15b28a27f6d79b76f000001'
  is: empty
  says: validator 5 has no code at the block
  for:
  - notes
- id: validator-code-6
  code: '0x2fae8f8c04f1d988795be9b34b924763b4b8d54a'
  is: empty
  says: validator 6 has no code at the block
  for:
  - notes
- id: validator-code-7
  code: '0x20960d0dc501f7d28c0bf5d48a2de9af0b0ec986'
  is: empty
  says: validator 7 has no code at the block
  for:
  - notes
- id: validator-code-8
  code: '0xc1225cc480a6db357ab856563a8569febcdf80d9'
  is: empty
  says: validator 8 has no code at the block
  for:
  - notes
- id: validator-code-9
  code: '0x86ad1839301f6ccfe61bae7e593a0a28280851a3'
  is: empty
  says: validator 9 has no code at the block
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
- who: r-84254da3, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''an EIP-7702 delegation does'' says an EIP-7702 delegation stops counting; under EIP-8151
    a 7702 delegation still recovers and keeps working, so the card should say ''an EIP-7702 delegation keeps working''.;
    what-3 and justification: the signed path is dormant at the block, not live: the registry''s multisig owner
    has not approved this endpoint (isApproved(0x8425...)=false; only 0xB1c3... holds APPROVED_ROLE), so transferToUnwrap
    reverts ALX#400 at registry.setOrderValidatedBy; ''The path fai (the card was edited after this answer)'
- who: reader-129, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BridgeEndpoint 0x84254da3: transferToUnwrap (BridgeEndpoint.sol lines 191-205) calls _validateOrder
    (308-337), requiring registry.requiredValidators() proofs (4) whose signers hold VALIDATOR_ROLE (324-327) and
    equal ECDSA.recover(orderHash, signature) (328-332); the registry owner, a 3-of-6 multisig 0x65df..., can grantValidators/revokeValidators/setRequiredValidators
    (BridgeRegistry.sol lines 161-171, 97-107). PQ-17 INFORMATIONAL dormant notice (candidate, source). Corrections
    after the refuter: the 7702 sentence now says a delegation still works; the card states the path is dormant
    at the block (the multisig owner has not approved the endpoint: isApproved false, only 0xB1c3... holds APPROVED_ROLE,
    so setOrderValidatedBy reverts ALX#400; the owner can grant APPROVED_ROLE to restart it); evidence-2 and action
    now say the owner must approve the endpoint. Refuter answer kept as refute-before-edit.json; card check accepted.'
- who: "reader-129"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: _validateOrder requires at least registry.requiredValidators() (4) proofs, each signer holding VALIDATOR_ROLE and equal to ECDSA.recover(orderHash, signature); the registry stores 10 validators and its 3-of-6 multisig owner can grant/revoke them and change the threshold; the path is dormant at the block because the owner has not approved this endpoint (isApproved false, only 0xB1c3 holds APPROVED_ROLE) so setOrderValidatedBy reverts ALX#400, and the owner can grant APPROVED_ROLE to restart it; all checks re-ran green at block 26,438,999."
  claims: "98bea791e2c6b9bc5d03291b0d6ca0b25db70a76dfce955fbca525b9f890f350"
related: []
---

## What happens

BridgeEndpoint needs 4 registry validators' ECDSA signatures for a relayer order; a validator whose account takes real code stops counting, a 7702 delegation still works. The path is dormant: the registry's multisig owner has not approved the endpoint; it can approve it and replace validator keys.

## Evidence

- The [verified source](https://etherscan.io/address/0x84254da34abe4678017a5bf78506b48490ce4547#code) recovers each proof with ECDSA and requires a validator-role signer for at least four proofs.
- The [registry](https://etherscan.io/address/0x13b72a19e221275d3d18ed4d9235f8f859626673#code) holds 10 validators, requires 4; its 3-of-6 owner can replace them but has not approved this endpoint.

## Reviewer notes

### Mechanism

transferToUnwrap (BridgeEndpoint.sol lines 191-205) requires the relayer role and the token's approved-token role, then calls _validateOrder (lines 308-337): it needs registry.requiredValidators() proofs (lines 312-315); each proof's signer must hold VALIDATOR_ROLE (lines 324-327) and equal ECDSA.recover(orderHash, signature) (lines 328-332). OZ ECDSA.recover uses ecrecover (ECDSA.sol line 139) and reverts when it returns address(0) (line 27). BridgeRegistry stores the 10-member VALIDATOR_ROLE set and requiredValidators 4; its owner, the 0x65df... MultisigWallet (3-of-6), can call onlyOwner grantValidators (BridgeRegistry.sol lines 161-165), revokeValidators (167-171) and setRequiredValidators (97-107). The path is dormant at the block: registry.setOrderSent and setOrderValidatedBy carry onlyApproved (BridgeRegistry.sol lines 54-60, 189-198), which requires MultisigWallet(owner()).isApproved(msg.sender); isApproved(0x8425...) is false and only 0xB1c3... holds APPROVED_ROLE (MultisigWallet.sol lines 92-94), so the call reverts ALX#400. The multisig can call grantRole(APPROVED_ROLE, endpoint) through executeTransaction (lines 96-105, 161-187) to restart it. Under EIP-8151 a validator account with real code stops counting; a 7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Not a fixed-gas path: ECDSA.recover uses Solidity's ecrecover builtin, which forwards all gas; the dossier has no replay or failing transaction for this address.
- Ruled out: No ERC-1271 path: _validateOrder compares ECDSA.recover directly with proofs[i].signer (lines 328-332); the source has no isValidSignature call and the runtime lacks selector 0x1626ba7e.
- Ruled out: Not a proxy: the address holds 13,671 bytes of its own code; its EIP-1967 implementation and admin slots are zero.
- Ruled out: The path is configured but dormant at the block: paused() false, one relayer holds RELAYER_ROLE, 16 tokens hold APPROVED_TOKEN, but the registry's multisig owner has not approved the endpoint (isApproved false; only 0xB1c3... holds APPROVED_ROLE), so setOrderValidatedBy reverts ALX#400; the live 3-of-6 owner (40 transactions) can grant APPROVED_ROLE to restart it.
- Ruled out: All 10 validator role members are EOAs with empty code at the block, so no validator is already rejected.
- Ruled out: The validator signature is checked in the same call that uses it (transferToUnwrap), not later after another party acted on it, so this is the rotation root issue rather than the rechecked-signature issue.
- Ruled out: The validator role and its owner functions live in BridgeRegistry; it does not recover signatures itself, the recovery and comparison are in BridgeEndpoint._validateOrder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
