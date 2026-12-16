# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Bridge rejects a validator's signatures once its account takes real code

Contract: BridgeEndpoint 0x84254da34abe4678017a5bf78506b48490ce4547
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x84254da34abe4678017a5bf78506b48490ce4547#code)

Why this severity: The path is dormant: the registry owner has not approved this endpoint; it can approve it and replace validator keys.

What happens: BridgeEndpoint needs 4 registry validators' ECDSA signatures for a relayer order; a validator whose account takes real code stops counting, a 7702 delegation still works. The path is dormant: the registry's multisig owner has not approved the endpoint; it can approve it and replace validator keys.

What the team can do: Replace a validator's key with revokeValidators and grantValidators before it moves to real code; the owner must also approve the endpoint.

Evidence:
- The [verified source](https://etherscan.io/address/0x84254da34abe4678017a5bf78506b48490ce4547#code) recovers each proof with ECDSA and requires a validator-role signer for at least four proofs.
- The [registry](https://etherscan.io/address/0x13b72a19e221275d3d18ed4d9235f8f859626673#code) holds 10 validators, requires 4; its 3-of-6 owner can replace them but has not approved this endpoint.

# Sentences of What happens

- what-1: BridgeEndpoint needs 4 registry validators' ECDSA signatures for a relayer order; a validator whose account takes real code stops counting, a 7702 delegation still works.  (checks: relayer-only, min-proofs, distinct, validator, recover, required, validator-count, eip8151, invalid-revert)
- what-2: The path is dormant: the registry's multisig owner has not approved the endpoint; it can approve it and replace validator keys.  (checks: is-approved-false, approved-count, approved-member, only-approved-src, set-validated-src, set-validated-reverts, approve-self-src, grant-role-self-src, multisig-quorum, multisig-signers, multisig-txs, registry-owner, grant, revoke)

# Other parts and their checks

- evidence-1: checks recover, validator, min-proofs, required
- evidence-2: checks validator-count, required, registry-owner, grant, revoke, multisig-quorum, multisig-signers, is-approved-false, approved-member
- justification: checks is-approved-false, approved-member, set-validated-reverts, grant, revoke, registry-owner, multisig-quorum, multisig-signers
- action: checks grant, revoke, registry-owner, multisig-quorum, multisig-signers, multisig-txs, signer-active, grant-role-self-src, execute-src, is-approved-false
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: each proof is recovered with ECDSA and compared with its stated signer
    {"source": "0x84254da34abe4678017a5bf78506b48490ce4547", "file": "contracts/BridgeEndpoint.sol", "lines": [328, 332], "has": "proofs[i].signer == ECDSA.recover(proofs[i].orderHash, proofs[i].signature)"}
    found: contracts/BridgeEndpoint.sol lines 328-332: _require( proofs[i].signer == ECDSA.recover(proofs[i].orderHash, proofs[i].signature), Errors.INVALID_SIGNATURE );
- [ok] validator: each proof signer must hold the registry's validator role
    {"source": "0x84254da34abe4678017a5bf78506b48490ce4547", "file": "contracts/BridgeEndpoint.sol", "line": 325, "has": "registry.hasRole(registry.VALIDATOR_ROLE(), proofs[i].signer)"}
    found: contracts/BridgeEndpoint.sol lines 325-325: registry.hasRole(registry.VALIDATOR_ROLE(), proofs[i].signer),
- [ok] distinct: the same signer cannot supply two proofs for one order
    {"source": "0x84254da34abe4678017a5bf78506b48490ce4547", "file": "contracts/BridgeEndpoint.sol", "lines": [318, 322], "has": "!registry.orderValidatedBy(orderHash, proofs[i].signer)"}
    found: contracts/BridgeEndpoint.sol lines 318-322: for (uint256 i = 0; i < proofs.length; i++) { _require( !registry.orderValidatedBy(orderHash, proofs[i].signer), Errors.
- [ok] min-proofs: an order needs at least the registry's required number of proofs
    {"source": "0x84254da34abe4678017a5bf78506b48490ce4547", "file": "contracts/BridgeEndpoint.sol", "lines": [312, 315], "has": "proofs.length >= registry.requiredValidators()"}
    found: contracts/BridgeEndpoint.sol lines 312-315: _require( proofs.length >= registry.requiredValidators(), Errors.INSUFFICIENT_PROOFS );
- [ok] relayer-only: only an approved relayer can call transferToUnwrap
    {"source": "0x84254da34abe4678017a5bf78506b48490ce4547", "file": "contracts/BridgeEndpoint.sol", "lines": [83, 89], "has": "registry.hasRole(registry.RELAYER_ROLE(), msg.sender)"}
    found: contracts/BridgeEndpoint.sol lines 83-89: modifier onlyApprovedRelayer() { _require( registry.hasRole(registry.RELAYER_ROLE(), msg.sender), Errors.APPROVED_ONLY )
- [ok] token-approved: the order's token must hold the approved-token role
    {"source": "0x84254da34abe4678017a5bf78506b48490ce4547", "file": "contracts/BridgeEndpoint.sol", "lines": [75, 81], "has": "registry.hasRole(registry.APPROVED_TOKEN(), token)"}
    found: contracts/BridgeEndpoint.sol lines 75-81: modifier onlyApprovedToken(address token) { _require( registry.hasRole(registry.APPROVED_TOKEN(), token), Errors.INVALID
- [ok] invalid-revert: OZ ECDSA reverts when ecrecover returns address(0)
    {"source": "0x84254da34abe4678017a5bf78506b48490ce4547", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 27, "has": "revert(\"ECDSA: invalid signature\");"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 27-27: revert("ECDSA: invalid signature");
- [skip] eip8151: the EIP at the pinned commit still recovers a 7702 delegation and rejects real code
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
- [ok] required: the registry requires 4 validator signatures
    {"call": "0x13b72a19e221275d3d18ed4d9235f8f859626673", "fn": "requiredValidators()(uint256)", "is": 4}
    found: 4
- [ok] validator-count: 10 addresses hold the validator role at the block
    {"call": "0x13b72a19e221275d3d18ed4d9235f8f859626673", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926"], "is": 10}
    found: 10
- [ok] relayer-count: one address holds the relayer role at the block
    {"call": "0x13b72a19e221275d3d18ed4d9235f8f859626673", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4"], "is": 1}
    found: 1
- [ok] approved-token-count: 16 addresses hold the approved-token role at the block
    {"call": "0x13b72a19e221275d3d18ed4d9235f8f859626673", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0x313a1ca32688f90ef7c8caf0e8b642034aa18e1ea22c0ab0fed9173411b8c1f6"], "is": 16}
    found: 16
- [ok] paused: the endpoint is not paused at the block
    {"call": "0x84254da34abe4678017a5bf78506b48490ce4547", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] grant: the registry owner can add validators
    {"source": "0x84254da34abe4678017a5bf78506b48490ce4547", "file": "contracts/BridgeRegistry.sol", "lines": [161, 165], "has": "function grantValidators(address[] calldata added) external onlyOwner"}
    found: contracts/BridgeRegistry.sol lines 161-165: function grantValidators(address[] calldata added) external onlyOwner { for (uint256 i = 0; i < added.length; i++) { _gr
- [ok] revoke: the registry owner can remove validators
    {"source": "0x84254da34abe4678017a5bf78506b48490ce4547", "file": "contracts/BridgeRegistry.sol", "lines": [167, 171], "has": "function revokeValidators(address[] calldata removed) external onlyOwner"}
    found: contracts/BridgeRegistry.sol lines 167-171: function revokeValidators(address[] calldata removed) external onlyOwner { for (uint256 i = 0; i < removed.length; i++) 
- [ok] threshold-setter: setRequiredValidators, onlyOwner, changes the threshold
    {"source": "0x84254da34abe4678017a5bf78506b48490ce4547", "file": "contracts/BridgeRegistry.sol", "lines": [97, 107], "has": "requiredValidators = _requiredValidators;"}
    found: contracts/BridgeRegistry.sol lines 97-107: function setRequiredValidators( uint256 _requiredValidators ) external onlyOwner { _require( _requiredValidators <= MAX_
- [ok] registry-owner: the registry owner is the 0x65df... wallet
    {"call": "0x13b72a19e221275d3d18ed4d9235f8f859626673", "fn": "owner()(address)", "is": "0x65dfacfd08afdd1cc02caf3de411661603394090"}
    found: 0x65dfacfd08afdd1cc02caf3de411661603394090
- [ok] owner-code: the owner is a deployed contract, not an empty address
    {"code": "0x65dfacfd08afdd1cc02caf3de411661603394090", "is": "contract"}
    found: contract, 8,030 bytes
- [ok] owner-quorum: the owner requires 3 confirmations to execute a transaction
    {"call": "0x65dfacfd08afdd1cc02caf3de411661603394090", "fn": "numConfirmationsRequired()(uint8)", "is": 3}
    found: 3
- [ok] owner-signers: the owner has 6 signers
    {"call": "0x65dfacfd08afdd1cc02caf3de411661603394090", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70"], "is": 6}
    found: 6
- [ok] no-1271: the ERC-1271 selector is absent from the runtime code
    {"bytecode": "0x84254da34abe4678017a5bf78506b48490ce4547", "has": "1626ba7e", "absent": true}
    found: absent in 13,671 bytes
- [ok] same-call: transferToUnwrap validates the proofs in the same call that uses them
    {"source": "0x84254da34abe4678017a5bf78506b48490ce4547", "file": "contracts/BridgeEndpoint.sol", "lines": [191, 220], "has": "_validateOrder(orderHash, proofs);"}
    found: contracts/BridgeEndpoint.sol lines 191-220: function transferToUnwrap( address token, address recipient, uint256 amount, bytes32 salt, SignaturePackage[] calldata p
- [ok] finalize-src: finalizeUnwrap only pays an order already recorded in unwrapSent
    {"source": "0x84254da34abe4678017a5bf78506b48490ce4547", "file": "contracts/BridgeEndpoint.sol", "lines": [339, 342], "has": "_require(orderPackage.recipient != address(0), Errors.INVALID_ORDER);"}
    found: contracts/BridgeEndpoint.sol lines 339-342: function _finalizeUnwrap(bytes32 orderHash) internal { OrderPackage memory orderPackage = unwrapSent[orderHash]; _requir
- [ok] ecdsa-builtin: the recovery uses the ecrecover builtin, with no fixed gas amount
    {"source": "0x84254da34abe4678017a5bf78506b48490ce4547", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 139, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 139-139: address signer = ecrecover(hash, v, r, s);
- [ok] only-approved-src: the registry's onlyApproved checks the multisig owner's isApproved on the caller
    {"source": "0x84254da34abe4678017a5bf78506b48490ce4547", "file": "contracts/BridgeRegistry.sol", "lines": [54, 60], "has": "MultisigWallet(payable(owner())).isApproved(msg.sender)"}
    found: contracts/BridgeRegistry.sol lines 54-60: modifier onlyApproved() { _require( MultisigWallet(payable(owner())).isApproved(msg.sender), Errors.NOT_AUTHORIZED ); _;
- [ok] set-validated-src: setOrderValidatedBy carries the onlyApproved modifier
    {"source": "0x84254da34abe4678017a5bf78506b48490ce4547", "file": "contracts/BridgeRegistry.sol", "lines": [189, 198], "has": "external onlyApproved"}
    found: contracts/BridgeRegistry.sol lines 189-198: function setOrderValidatedBy( bytes32 orderHash, address signer, bool validated ) external onlyApproved { if (!validated
- [ok] approve-self-src: isApproved is true only for the wallet itself or an APPROVED_ROLE holder
    {"source": "0x84254da34abe4678017a5bf78506b48490ce4547", "file": "contracts/MultisigWallet.sol", "lines": [92, 94], "has": "return target == address(this) || hasRole(APPROVED_ROLE, target);"}
    found: contracts/MultisigWallet.sol lines 92-94: function isApproved(address target) external view returns (bool) { return target == address(this) || hasRole(APPROVED_RO
- [ok] grant-role-self-src: grantRole can only be called by the wallet itself, through executeTransaction
    {"source": "0x84254da34abe4678017a5bf78506b48490ce4547", "file": "contracts/MultisigWallet.sol", "lines": [96, 105], "has": ") public override(AccessControl, IAccessControl) onlySelf {"}
    found: contracts/MultisigWallet.sol lines 96-105: function grantRole( bytes32 role, address target ) public override(AccessControl, IAccessControl) onlySelf { _require(ta
- [ok] execute-src: executeTransaction runs calls once 3 signers confirm
    {"source": "0x84254da34abe4678017a5bf78506b48490ce4547", "file": "contracts/MultisigWallet.sol", "lines": [161, 187], "has": "transaction.numConfirmations >= numConfirmationsRequired"}
    found: contracts/MultisigWallet.sol lines 161-187: function executeTransaction( uint _txIndex ) external onlyRole(SIGNER_ROLE) txExists(_txIndex) notExecuted(_txIndex) { T
- [ok] endpoint-registry: the endpoint reads the 0x13b7... registry
    {"call": "0x84254da34abe4678017a5bf78506b48490ce4547", "fn": "registry()(address)", "is": "0x13b72a19e221275d3d18ed4d9235f8f859626673"}
    found: 0x13b72a19e221275d3d18ed4d9235f8f859626673
- [ok] multisig-quorum: the owner wallet requires 3 confirmations
    {"call": "0x65dfacfd08afdd1cc02caf3de411661603394090", "fn": "numConfirmationsRequired()(uint8)", "is": 3}
    found: 3
- [ok] multisig-signers: the owner wallet has 6 signers
    {"call": "0x65dfacfd08afdd1cc02caf3de411661603394090", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70"], "is": 6}
    found: 6
- [ok] multisig-txs: the owner wallet has submitted 40 transactions by the block
    {"call": "0x65dfacfd08afdd1cc02caf3de411661603394090", "fn": "getTransactionCount()(uint256)", "is": 40}
    found: 40
- [ok] signer-active: a multisig signer has sent 183 transactions by the block
    {"nonce": "0xf289bbc3207322bb5531b041540ad2119c01adc2", "min": 1}
    found: 183
- [ok] is-approved-false: the owner wallet has not approved the endpoint
    {"call": "0x65dfacfd08afdd1cc02caf3de411661603394090", "fn": "isApproved(address)(bool)", "args": ["0x84254da34abe4678017a5bf78506b48490ce4547"], "is": false}
    found: False
- [ok] approved-count: only one address holds the wallet's APPROVED_ROLE
    {"call": "0x65dfacfd08afdd1cc02caf3de411661603394090", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0x4a0c3698e72495f6d49f6ef074f2b34cac5b153c817a7cc37789cccbb873cf5d"], "is": 1}
    found: 1
- [ok] approved-member: the only approved address is 0xB1c3..., another contract
    {"call": "0x65dfacfd08afdd1cc02caf3de411661603394090", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x4a0c3698e72495f6d49f6ef074f2b34cac5b153c817a7cc37789cccbb873cf5d", 0], "is": "0xb1c34a9f630edb880f289683cfac2f923b31c94d"}
    found: 0xb1c34a9f630edb880f289683cfac2f923b31c94d
- [ok] set-validated-reverts: the endpoint is refused NOT_AUTHORIZED when it records a validated order
    {"call": "0x13b72a19e221275d3d18ed4d9235f8f859626673", "fn": "setOrderValidatedBy(bytes32,address,bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000001", "0x2adee869d14c6b0a4a6e847df4a8c384ad746df4", true], "from": "0x84254da34abe4678017a5bf78506b48490ce4547", "reverts_with": "ALX#400"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: ALX#400', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000000000)
- [ok] set-sent-reverts: the endpoint is refused NOT_AUTHORIZED when it marks an order sent
    {"call": "0x13b72a19e221275d3d18ed4d9235f8f859626673", "fn": "setOrderSent(bytes32,bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000001", true], "from": "0x84254da34abe4678017a5bf78506b48490ce4547", "reverts_with": "ALX#400"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: ALX#400', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000000000)
- [ok] eth-balance: the endpoint holds 0 wei at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x84254da34abe4678017a5bf78506b48490ce4547"], "is": 0}
    found: 0
- [ok] endpoint-code: the endpoint address holds 13,671 bytes of contract code
    {"code": "0x84254da34abe4678017a5bf78506b48490ce4547", "is": "contract", "bytes": 13671}
    found: contract, 13,671 bytes
- [ok] eip1967-impl-zero: the EIP-1967 implementation slot is empty
    {"storage": "0x84254da34abe4678017a5bf78506b48490ce4547", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] eip1967-admin-zero: the EIP-1967 admin slot is empty
    {"storage": "0x84254da34abe4678017a5bf78506b48490ce4547", "slot": "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103", "is": "0x0"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] validator-member-0: validator role member 0 is 0x2Ade...
    {"call": "0x13b72a19e221275d3d18ed4d9235f8f859626673", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926", 0], "is": "0x2adee869d14c6b0a4a6e847df4a8c384ad746df4"}
    found: 0x2adee869d14c6b0a4a6e847df4a8c384ad746df4
- [ok] validator-member-1: validator role member 1 is 0xe7f2...
    {"call": "0x13b72a19e221275d3d18ed4d9235f8f859626673", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926", 1], "is": "0xe7f2550bb6da068a32fc745fac39fd1a1cc75aac"}
    found: 0xe7f2550bb6da068a32fc745fac39fd1a1cc75aac
- [ok] validator-member-2: validator role member 2 is 0x105A...
    {"call": "0x13b72a19e221275d3d18ed4d9235f8f859626673", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926", 2], "is": "0x105ad79a0233757fca9a413da55d121101cd1d2e"}
    found: 0x105ad79a0233757fca9a413da55d121101cd1d2e
- [ok] validator-member-3: validator role member 3 is 0x2494...
    {"call": "0x13b72a19e221275d3d18ed4d9235f8f859626673", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926", 3], "is": "0x24944c0977009f05499c6c2d238a37ea5d222c38"}
    found: 0x24944c0977009f05499c6c2d238a37ea5d222c38
- [ok] validator-member-4: validator role member 4 is 0x8C35...
    {"call": "0x13b72a19e221275d3d18ed4d9235f8f859626673", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926", 4], "is": "0x8c3596fcd0be66dfbf36d5c4a3c032aa5443a5ae"}
    found: 0x8c3596fcd0be66dfbf36d5c4a3c032aa5443a5ae
- [ok] validator-member-5: validator role member 5 is 0x41b1...
    {"call": "0x13b72a19e221275d3d18ed4d9235f8f859626673", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926", 5], "is": "0x41b1c8f57b54940fe15b28a27f6d79b76f000001"}
    found: 0x41b1c8f57b54940fe15b28a27f6d79b76f000001
- [ok] validator-member-6: validator role member 6 is 0x2Fae...
    {"call": "0x13b72a19e221275d3d18ed4d9235f8f859626673", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926", 6], "is": "0x2fae8f8c04f1d988795be9b34b924763b4b8d54a"}
    found: 0x2fae8f8c04f1d988795be9b34b924763b4b8d54a
- [ok] validator-member-7: validator role member 7 is 0x2096...
    {"call": "0x13b72a19e221275d3d18ed4d9235f8f859626673", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926", 7], "is": "0x20960d0dc501f7d28c0bf5d48a2de9af0b0ec986"}
    found: 0x20960d0dc501f7d28c0bf5d48a2de9af0b0ec986
- [ok] validator-member-8: validator role member 8 is 0xC122...
    {"call": "0x13b72a19e221275d3d18ed4d9235f8f859626673", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926", 8], "is": "0xc1225cc480a6db357ab856563a8569febcdf80d9"}
    found: 0xc1225cc480a6db357ab856563a8569febcdf80d9
- [ok] validator-member-9: validator role member 9 is 0x86aD...
    {"call": "0x13b72a19e221275d3d18ed4d9235f8f859626673", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926", 9], "is": "0x86ad1839301f6ccfe61bae7e593a0a28280851a3"}
    found: 0x86ad1839301f6ccfe61bae7e593a0a28280851a3
- [ok] validator-code-0: validator 0 has no code at the block
    {"code": "0x2adee869d14c6b0a4a6e847df4a8c384ad746df4", "is": "empty"}
    found: empty, 0 bytes
- [ok] validator-code-1: validator 1 has no code at the block
    {"code": "0xe7f2550bb6da068a32fc745fac39fd1a1cc75aac", "is": "empty"}
    found: empty, 0 bytes
- [ok] validator-code-2: validator 2 has no code at the block
    {"code": "0x105ad79a0233757fca9a413da55d121101cd1d2e", "is": "empty"}
    found: empty, 0 bytes
- [ok] validator-code-3: validator 3 has no code at the block
    {"code": "0x24944c0977009f05499c6c2d238a37ea5d222c38", "is": "empty"}
    found: empty, 0 bytes
- [ok] validator-code-4: validator 4 has no code at the block
    {"code": "0x8c3596fcd0be66dfbf36d5c4a3c032aa5443a5ae", "is": "empty"}
    found: empty, 0 bytes
- [ok] validator-code-5: validator 5 has no code at the block
    {"code": "0x41b1c8f57b54940fe15b28a27f6d79b76f000001", "is": "empty"}
    found: empty, 0 bytes
- [ok] validator-code-6: validator 6 has no code at the block
    {"code": "0x2fae8f8c04f1d988795be9b34b924763b4b8d54a", "is": "empty"}
    found: empty, 0 bytes
- [ok] validator-code-7: validator 7 has no code at the block
    {"code": "0x20960d0dc501f7d28c0bf5d48a2de9af0b0ec986", "is": "empty"}
    found: empty, 0 bytes
- [ok] validator-code-8: validator 8 has no code at the block
    {"code": "0xc1225cc480a6db357ab856563a8569febcdf80d9", "is": "empty"}
    found: empty, 0 bytes
- [ok] validator-code-9: validator 9 has no code at the block
    {"code": "0x86ad1839301f6ccfe61bae7e593a0a28280851a3", "is": "empty"}
    found: empty, 0 bytes
