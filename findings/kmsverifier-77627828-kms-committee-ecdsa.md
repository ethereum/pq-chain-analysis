---
id: kmsverifier-77627828-kms-committee-ecdsa
format: 2
title: Zama's KMS signers use ECDSA; forging 7 keys can drain token wrappers
status: confirmed
severity: MEDIUM
justification: Forged KMS signatures would release wrapped tokens; fixing it takes a verifier upgrade by the owning
  DAO.
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-12-08
block: 26588000
contract:
  address: '0x77627828a55156b04ac0dc0eb30467f1a552bb03'
  name: KMSVerifier
  project: zama
  code: verified
  code_url: https://etherscan.io/address/0x920e494dda62c2e07fdc23434c6b5084c218da43#code
  proxy_of: '0x920e494dda62c2e07fdc23434c6b5084c218da43'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3'
value:
  usd: 7489044
  whose: users
  basis: escrow
activity:
  txs_90d: 6800
impact: funds-loss
action: Upgrade the verifier to require post-quantum KMS signatures; replacing the ECDSA signer set does not remove
  the exposure.
evidence_level: source
checks:
- id: ecdsa
  source: '0x920e494dda62c2e07fdc23434c6b5084c218da43'
  file: contracts/KMSVerifier.sol
  line: 423
  has: address signerRecovered = ECDSA.recover(message, signature);
  says: each KMS signature is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  source: '0x920e494dda62c2e07fdc23434c6b5084c218da43'
  file: contracts/KMSVerifier.sol
  line: 417
  has: It does not support contract signature (EIP-1271).
  says: the recovery has no ERC-1271 path
  for:
  - evidence-1
  - what
- id: registered
  source: '0x920e494dda62c2e07fdc23434c6b5084c218da43'
  file: contracts/KMSVerifier.sol
  line: 362
  has: if (!PROTOCOL_CONFIG.isKmsSignerForContext(kmsContextId, signerRecovered)) {
  says: a recovered address that is not a registered signer of the context makes the check revert
  for:
  - evidence-1
  - what
- id: distinct
  source: '0x920e494dda62c2e07fdc23434c6b5084c218da43'
  file: contracts/KMSVerifier.sol
  lines:
  - 365
  - 372
  has: if (uniqueValidCount >= threshold) {
  says: the check passes once the threshold of distinct registered signers is reached
  for:
  - evidence-1
  - what
- id: threshold
  call: '0x77627828a55156b04ac0dc0eb30467f1a552bb03'
  fn: getThreshold()(uint256)
  is: 7
  says: the public decryption threshold is 7
  for:
  - evidence-1
  - justification
  - what
- id: signers
  call: '0x77627828a55156b04ac0dc0eb30467f1a552bb03'
  fn: getKmsSigners()(address[])
  is:
  - '0xe9f7ecff21a2e0ca58ea26ae869fef38ab49ed6f'
  - '0xdc472efa1642d5afb684aaaa546e22fb24aab965'
  - '0xbf05c17beb0bf2f2c78cd491a53a148e035279c3'
  - '0x915055c5f05c0d88bcdf1e3dfba18abd2a18350f'
  - '0x41b19eb4585450db79ac03ba9503106ec7895905'
  - '0x6e5f02cd4b33f0cf4ed5326ac9ee25e5aa8c4921'
  - '0x966188a1f697f6a1b5cfa51495dd8a8a7b5cdb8d'
  - '0x5d0e7033774dd43ee546d49b72bd0b561e52f7c8'
  - '0xdfc9dcb3d206aa164770874f36a4b5ad2ee5194f'
  - '0x7c5eeb4d8ced0101799b8cc212ee874097364f58'
  - '0x7c17be232e5968bda9516478b798b9e90d013fcc'
  - '0x6016dca5e91e62826e3fea1fb0a763602dc1e385'
  - '0xb7978e602d2af68258da614af949e014bf0de0eb'
  says: 13 KMS signers are registered
  for:
  - what
- id: context
  call: '0x77627828a55156b04ac0dc0eb30467f1a552bb03'
  fn: getCurrentKmsContextId()(uint256)
  is: 3166189940082864718613269121331309980362851143201109172953918312716374638593
  says: the current context id is the counter base plus one, so it is the first context ever defined
  for:
  - what
- id: ctx-valid
  call: '0xd8236b57394f90726b26ab25d38ceac776e1a7c4'
  fn: isValidKmsContext(uint256)(bool)
  args:
  - 3166189940082864718613269121331309980362851143201109172953918312716374638593
  is: true
  says: the current context is valid
  for:
  - what
- id: ctx-range
  source: '0x4b66f6ca0aeab874d0c1824a92a19384cb7a69b2'
  file: contracts/ProtocolConfig.sol
  lines:
  - 980
  - 994
  has: kmsContextId >= KMS_CONTEXT_COUNTER_BASE + 1 &&
  says: a context is valid only between the base plus one and the current id, and only while Active
  for:
  - what
- id: pc-addr
  source: '0x920e494dda62c2e07fdc23434c6b5084c218da43'
  file: addresses/FHEVMHostAddresses.sol
  line: 15
  has: address constant protocolConfigAdd = 0xD8236B57394f90726b26aB25D38CeAC776E1a7C4;
  says: the verifier reads its signer set from this ProtocolConfig
  for:
  - what
- id: pc-impl
  storage: '0xd8236b57394f90726b26ab25d38ceac776e1a7c4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x4b66f6ca0aeab874d0c1824a92a19384cb7a69b2'
  says: ProtocolConfig runs the verified implementation cited here
  for:
  - what
- id: pc-define
  source: '0x4b66f6ca0aeab874d0c1824a92a19384cb7a69b2'
  file: contracts/ProtocolConfig.sol
  lines:
  - 294
  - 299
  has: ) external virtual onlyACLOwner {
  says: defineNewKmsContextAndEpoch, which opens a pending signer set, is reserved to the ACL owner
  for:
  - action
  - evidence-3
- id: upgrade
  source: '0x920e494dda62c2e07fdc23434c6b5084c218da43'
  file: contracts/KMSVerifier.sol
  line: 382
  has: function _authorizeUpgrade(address _newImplementation) internal virtual override onlyACLOwner {}
  says: upgrading the verifier is reserved to the ACL owner
  for:
  - action
  - admin
  - evidence-3
  - justification
- id: upgrade-fn
  selector: '0x920e494dda62c2e07fdc23434c6b5084c218da43'
  fn: upgradeToAndCall(address,bytes)
  says: the implementation has the UUPS upgrade function
  for:
  - action
  - evidence-3
- id: aclowner-mod
  source: '0x920e494dda62c2e07fdc23434c6b5084c218da43'
  file: contracts/shared/ACLOwnable.sol
  line: 26
  has: if (msg.sender != Ownable2StepUpgradeable(aclAdd).owner()) {
  says: onlyACLOwner admits only the owner of the ACL contract
  for:
  - action
  - admin
  - evidence-3
  - justification
- id: acl-addr
  source: '0x920e494dda62c2e07fdc23434c6b5084c218da43'
  file: addresses/FHEVMHostAddresses.sol
  line: 3
  has: address constant aclAdd = 0xcA2E8f1F656CD25C01F05d0b243Ab1ecd4a8ffb6;
  says: the ACL contract the modifier asks
  for:
  - admin
  - evidence-3
- id: acl-owner
  call: '0xca2e8f1f656cd25c01f05d0b243ab1ecd4a8ffb6'
  fn: owner()(address)
  is: '0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3'
  says: the ACL owner, which can upgrade the verifier and propose new signers
  for:
  - action
  - admin
  - evidence-3
  - justification
- id: dao-code
  code: '0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3'
  is: contract
  says: the ACL owner is a contract
  for:
  - evidence-3
- id: dao-impl
  storage: '0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x58c1f7bc62bb63fb137bc8f6d8ea6321a0501d29'
  says: the ACL owner is a proxy to this implementation
  for:
  - evidence-3
- id: dao-exec
  source: '0x58c1f7bc62bb63fb137bc8f6d8ea6321a0501d29'
  file: src/core/dao/DAO.sol
  lines:
  - 272
  - 280
  has: function execute(
  says: the owner's implementation is Aragon OSx's DAO, which calls other contracts through execute
  for:
  - evidence-3
  - justification
- id: impl
  storage: '0x77627828a55156b04ac0dc0eb30467f1a552bb03'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x920e494dda62c2e07fdc23434c6b5084c218da43'
  says: the verifier runs the verified KMSVerifier implementation
  for:
  - evidence-1
- id: zama
  source: '0x920e494dda62c2e07fdc23434c6b5084c218da43'
  file: contracts/KMSVerifier.sol
  line: 23
  has: https://github.com/zama-ai/fhevm/blob/main/SECURITY.md
  says: the verified source names Zama's fhevm repository as its security contact
  for:
  - what
- id: w-kms
  storage: '0xae0207c757aa2b4019ad96edd0092ddc63ef0c50'
  slot: '0x9e7b61f58c47dc699ac88507c4f5bb9f121c03808c5676a8078fe583e4649702'
  is: '0x77627828a55156b04ac0dc0eb30467f1a552bb03'
  says: the cUSDT wrapper's stored KMSVerifier address is this contract
  for:
  - evidence-2
  - what
- id: w-impl
  storage: '0xae0207c757aa2b4019ad96edd0092ddc63ef0c50'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x2abad2203eba104b52cf040cccfa100df15687f8'
  says: the cUSDT wrapper runs the verified ConfidentialWrapper implementation cited here
  for:
  - evidence-2
  - what
- id: w-fhe
  source: '0x2abad2203eba104b52cf040cccfa100df15687f8'
  file: '@fhevm/solidity/lib/FHE.sol'
  lines:
  - 9711
  - 9714
  has: IKMSVerifier($.KMSVerifierAddress).verifyDecryptionEIP712KMSSignatures(
  says: checkSignatures asks the stored KMSVerifier
  for:
  - what
- id: w-check
  source: '0x2abad2203eba104b52cf040cccfa100df15687f8'
  file: contracts/extensions/ERC7984ERC20WrapperUpgradeable.sol
  line: 161
  has: FHE.checkSignatures(handles, cleartexts, decryptionProof);
  says: finalizeUnwrap accepts the cleartext amount only if the KMS signatures check passes
  for:
  - evidence-2
  - justification
  - what
- id: w-pay
  source: '0x2abad2203eba104b52cf040cccfa100df15687f8'
  file: contracts/extensions/ERC7984ERC20WrapperUpgradeable.sol
  line: 163
  has: SafeERC20.safeTransfer(IERC20(underlying()), to, unwrapAmountCleartext * rate());
  says: finalizeUnwrap pays the signed cleartext amount of the underlying token
  for:
  - evidence-2
  - justification
  - what
- id: w-wrap
  source: '0x2abad2203eba104b52cf040cccfa100df15687f8'
  file: contracts/extensions/ERC7984ERC20WrapperUpgradeable.sol
  lines:
  - 110
  - 113
  has: euint64 wrappedAmountSent = _mint(to, FHE.asEuint64(SafeCast.toUint64(amount / rate())));
  says: wrap takes the depositor's tokens and mints confidential tokens to the depositor's chosen account
  for:
  - whose
- id: w-under
  call: '0xae0207c757aa2b4019ad96edd0092ddc63ef0c50'
  fn: underlying()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the cUSDT wrapper's underlying token is USDT
  for:
  - evidence-2
- id: w-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xae0207c757aa2b4019ad96edd0092ddc63ef0c50'
  is: 4343337825044
  says: the cUSDT wrapper holds 4,343,337.825044 USDT
  for:
  - evidence-2
  - whose
- id: w-paused
  call: '0xae0207c757aa2b4019ad96edd0092ddc63ef0c50'
  fn: paused()(bool)
  is: false
  says: the cUSDT wrapper is not paused
  for:
  - evidence-2
- id: signer-1
  code: '0xe9f7ecff21a2e0ca58ea26ae869fef38ab49ed6f'
  is: empty
  says: KMS signer 1 has no code
  for:
  - notes
- id: signer-2
  code: '0xdc472efa1642d5afb684aaaa546e22fb24aab965'
  is: empty
  says: KMS signer 2 has no code
  for:
  - notes
- id: signer-3
  code: '0xbf05c17beb0bf2f2c78cd491a53a148e035279c3'
  is: empty
  says: KMS signer 3 has no code
  for:
  - notes
- id: signer-4
  code: '0x915055c5f05c0d88bcdf1e3dfba18abd2a18350f'
  is: empty
  says: KMS signer 4 has no code
  for:
  - notes
- id: signer-5
  code: '0x41b19eb4585450db79ac03ba9503106ec7895905'
  is: empty
  says: KMS signer 5 has no code
  for:
  - notes
- id: signer-6
  code: '0x6e5f02cd4b33f0cf4ed5326ac9ee25e5aa8c4921'
  is: empty
  says: KMS signer 6 has no code
  for:
  - notes
- id: signer-7
  code: '0x966188a1f697f6a1b5cfa51495dd8a8a7b5cdb8d'
  is: empty
  says: KMS signer 7 has no code
  for:
  - notes
- id: signer-8
  code: '0x5d0e7033774dd43ee546d49b72bd0b561e52f7c8'
  is: empty
  says: KMS signer 8 has no code
  for:
  - notes
- id: signer-9
  code: '0xdfc9dcb3d206aa164770874f36a4b5ad2ee5194f'
  is: empty
  says: KMS signer 9 has no code
  for:
  - notes
- id: signer-10
  code: '0x7c5eeb4d8ced0101799b8cc212ee874097364f58'
  is: empty
  says: KMS signer 10 has no code
  for:
  - notes
- id: signer-11
  code: '0x7c17be232e5968bda9516478b798b9e90d013fcc'
  is: empty
  says: KMS signer 11 has no code
  for:
  - notes
- id: signer-12
  code: '0x6016dca5e91e62826e3fea1fb0a763602dc1e385'
  is: empty
  says: KMS signer 12 has no code
  for:
  - notes
- id: signer-13
  code: '0xb7978e602d2af68258da614af949e014bf0de0eb'
  is: empty
  says: KMS signer 13 has no code
  for:
  - notes
- id: keys-onchain
  tx: '0x09b0db75e108e34d965f8c0be3a12454bd617101cd9fd8581cbc52421005e438'
  to: '0xe978f22157048e5db8e5d07971376e86671672b2'
  ok: true
  says: a cUSDC finalizeUnwrap carrying 7 KMS signatures succeeded, so those signers' public keys are on chain
  for:
  - notes
- id: dao-exec-1
  call: '0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3'
  fn: hasPermission(address,address,bytes32,bytes)(bool)
  args:
  - '0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3'
  - '0xe43c73aab2b6abbad6d0461997ce1cfea5abe66f'
  - '0xbf04b4486c9663d805744005c3da000eda93de6e3308a4a7a812eb565327b78d'
  - '0x'
  is: true
  says: the multisig 0xe43c73aa holds the DAO's EXECUTE permission
  for:
  - notes
- id: dao-exec-2
  call: '0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3'
  fn: hasPermission(address,address,bytes32,bytes)(bool)
  args:
  - '0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3'
  - '0xbc860b6a4c860c5424b84a056e53acfb2c99a38f'
  - '0xbf04b4486c9663d805744005c3da000eda93de6e3308a4a7a812eb565327b78d'
  - '0x'
  is: true
  says: the multisig 0xbc860b6a holds the DAO's EXECUTE permission
  for:
  - notes
- id: ms1-members
  call: '0xe43c73aab2b6abbad6d0461997ce1cfea5abe66f'
  fn: addresslistLength()(uint256)
  is: 17
  says: multisig 0xe43c73aa has 17 members
  for:
  - notes
- id: ms1-min
  call: '0xe43c73aab2b6abbad6d0461997ce1cfea5abe66f'
  fn: multisigSettings()(bool,uint16)
  is:
  - false
  - 9
  says: multisig 0xe43c73aa needs 9 approvals
  for:
  - notes
- id: ms2-members
  call: '0xbc860b6a4c860c5424b84a056e53acfb2c99a38f'
  fn: addresslistLength()(uint256)
  is: 6
  says: multisig 0xbc860b6a has 6 members
  for:
  - notes
- id: ms2-min
  call: '0xbc860b6a4c860c5424b84a056e53acfb2c99a38f'
  fn: multisigSettings()(bool,uint16)
  is:
  - false
  - 3
  says: multisig 0xbc860b6a needs 3 approvals
  for:
  - notes
- id: pc-pending
  source: '0x4b66f6ca0aeab874d0c1824a92a19384cb7a69b2'
  file: contracts/ProtocolConfig.sol
  line: 307
  has: $.contextState[contextId] = ContextState.Pending;
  says: a signer set the ACL owner defines starts as Pending, not active
  for:
  - evidence-3
  - notes
- id: pc-confirm-creation
  source: '0x4b66f6ca0aeab874d0c1824a92a19384cb7a69b2'
  file: contracts/ProtocolConfig.sol
  lines:
  - 354
  - 384
  has: function confirmKmsContextCreation(uint256 kmsContextId) external virtual {
  says: a pending set moves on only through confirmKmsContextCreation by the committees
  for:
  - evidence-3
  - notes
- id: pc-confirm-epoch
  source: '0x4b66f6ca0aeab874d0c1824a92a19384cb7a69b2'
  file: contracts/ProtocolConfig.sol
  lines:
  - 395
  - 474
  has: function confirmEpochActivation(
  says: the new set becomes active only after confirmEpochActivation by its signers
  for:
  - evidence-3
  - notes
- id: unwrap-event
  logs: '0xe978f22157048e5db8e5d07971376e86671672b2'
  topic: '0x87061fd1a5b3714805472c94c9eb8a6b8491992ee77791aa2594be67b92fd962'
  from: 26587728
  to: 26587728
  count: 1
  has: 1c87ebf1eb7726334f71b2c94fcf4745ccb07b3566ff00000000000000010500
  says: in that transaction cUSDC emitted UnwrapFinalized, so the 7-signature decryption proof passed the verifier
  for:
  - notes
- id: recovered-1
  call: '0xd8236b57394f90726b26ab25d38ceac776e1a7c4'
  fn: isKmsSignerForContext(uint256,address)(bool)
  args:
  - '3166189940082864718613269121331309980362851143201109172953918312716374638593'
  - '0x41b19eb4585450db79ac03ba9503106ec7895905'
  is: true
  says: an address the cited transaction's signatures recover to is a registered signer of the current context
  for:
  - notes
- id: recovered-2
  call: '0xd8236b57394f90726b26ab25d38ceac776e1a7c4'
  fn: isKmsSignerForContext(uint256,address)(bool)
  args:
  - '3166189940082864718613269121331309980362851143201109172953918312716374638593'
  - '0xb7978e602d2af68258da614af949e014bf0de0eb'
  is: true
  says: an address the cited transaction's signatures recover to is a registered signer of the current context
  for:
  - notes
- id: recovered-3
  call: '0xd8236b57394f90726b26ab25d38ceac776e1a7c4'
  fn: isKmsSignerForContext(uint256,address)(bool)
  args:
  - '3166189940082864718613269121331309980362851143201109172953918312716374638593'
  - '0xbf05c17beb0bf2f2c78cd491a53a148e035279c3'
  is: true
  says: an address the cited transaction's signatures recover to is a registered signer of the current context
  for:
  - notes
- id: recovered-4
  call: '0xd8236b57394f90726b26ab25d38ceac776e1a7c4'
  fn: isKmsSignerForContext(uint256,address)(bool)
  args:
  - '3166189940082864718613269121331309980362851143201109172953918312716374638593'
  - '0xe9f7ecff21a2e0ca58ea26ae869fef38ab49ed6f'
  is: true
  says: an address the cited transaction's signatures recover to is a registered signer of the current context
  for:
  - notes
- id: recovered-5
  call: '0xd8236b57394f90726b26ab25d38ceac776e1a7c4'
  fn: isKmsSignerForContext(uint256,address)(bool)
  args:
  - '3166189940082864718613269121331309980362851143201109172953918312716374638593'
  - '0xdfc9dcb3d206aa164770874f36a4b5ad2ee5194f'
  is: true
  says: an address the cited transaction's signatures recover to is a registered signer of the current context
  for:
  - notes
- id: recovered-6
  call: '0xd8236b57394f90726b26ab25d38ceac776e1a7c4'
  fn: isKmsSignerForContext(uint256,address)(bool)
  args:
  - '3166189940082864718613269121331309980362851143201109172953918312716374638593'
  - '0x6016dca5e91e62826e3fea1fb0a763602dc1e385'
  is: true
  says: an address the cited transaction's signatures recover to is a registered signer of the current context
  for:
  - notes
- id: recovered-7
  call: '0xd8236b57394f90726b26ab25d38ceac776e1a7c4'
  fn: isKmsSignerForContext(uint256,address)(bool)
  args:
  - '3166189940082864718613269121331309980362851143201109172953918312716374638593'
  - '0x6e5f02cd4b33f0cf4ed5326ac9ee25e5aa8c4921'
  is: true
  says: an address the cited transaction's signatures recover to is a registered signer of the current context
  for:
  - notes
- id: usdc-dust
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xae0207c757aa2b4019ad96edd0092ddc63ef0c50'
  is: 1010000
  says: cUSDT also holds 1.01 USDC, which finalizeUnwrap cannot pay since it pays only underlying(), USDT
  for:
  - notes
- id: revoked-grant
  logs: '0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3'
  topic: '0x3ca48185ec3f6e47e24db18b13f1c65b1ce05da1659f9c1c4fe717dda5f67524'
  from: 23790777
  to: 23790777
  topics:
  - '0xbf04b4486c9663d805744005c3da000eda93de6e3308a4a7a812eb565327b78d'
  - null
  - '0x00000000000000000000000001e2580dec8d2d4478363e80718d683273536a6b'
  count: 1
  says: the DAO revoked EXECUTE from 0x01e2580d in block 23,790,777
  for:
  - notes
- id: revoked-now
  call: '0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3'
  fn: hasPermission(address,address,bytes32,bytes)(bool)
  args:
  - '0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3'
  - '0x01e2580dec8d2d4478363e80718d683273536a6b'
  - '0xbf04b4486c9663d805744005c3da000eda93de6e3308a4a7a812eb565327b78d'
  - '0x'
  is: false
  says: 0x01e2580d does not hold EXECUTE at the block
  for:
  - notes
sources:
- study: top-callers-classification
  who: Review09 (finding review)
  date: 2026-11-17
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: r-77627828, the row's refuter
  date: 2026-11-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: claude-main, the reader who settled the row
  date: 2026-11-22
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: Zama''s KMSVerifier (an upgradeable proxy) accepts a decryption result when 7 of its 13 registered
    signers sign it with ECDSA; no ERC-1271 path. Confidential-token wrappers that use it pay out the signed amount:
    cUSDT holds 6,099,162 USDT, is not paused and has no pauser set. MEDIUM, PQ-5: seven forged signer keys let
    someone unwrap more than they wrapped; the DAO contract that owns Zama''s ACL and cUSDT can upgrade the verifier,
    and a new ECDSA signer set does not help. Author A-77627828; refuter R-77627828 agreed with no objection; the
    reader changed nothing. Not read: which plugin makes the DAO act (needs logs); the old 38.5M escrow total. The
    author''s lead, a real cUSDT unwrap that reverts under EIP-8151 alone, gets its own gas-limit row at the wrapper.'
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks re-run at block 26,588,000: the v0.4.0 implementation recovers each KMS signature with ECDSA, needs 7 distinct registered signers of 13 and has no ERC-1271 path; cUSDT stores this verifier, holds 4,343,338 USDT and pays the signed amount; the ACL owner, the Zama DAO, can upgrade the verifier and define new contexts. The cited transaction recovers 7 registered signers."
  claims: "1c54ed50ca414c2524d4bf1ca49e1a7f477ab25421db491a4b48466ca006d36a"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks re-run at block 26,588,000. The verifier recovers ECDSA against the 7-of-13 set; the ACL owner, the Zama DAO, can upgrade it and can open a pending signer set that only committee confirmations activate (ProtocolConfig lines 307, 354, 395). The escrow counts each wrapper underlying() balance only; cUSDT 1.01 USDC is excluded. The cited unwrap emitted UnwrapFinalized and its 7 recovered signers are registered; the revoked third EXECUTE grant is shown by its log and hasPermission false."
  claims: "3f1549d8f9b566d9ce8b3990a25d31968ccc289a17a1d0059b9e4d45af9b4fce"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks re-run at block 26,588,000. The verifier recovers ECDSA against the 7-of-13 set; the ACL owner, the Zama DAO, can upgrade it and can open a pending signer set that only committee confirmations activate (ProtocolConfig lines 307, 354, 395). The escrow counts each wrapper underlying() balance only; cUSDT 1.01 USDC is excluded. The cited unwrap emitted UnwrapFinalized and its 7 recovered signers are registered; the revoked third EXECUTE grant is shown by its log and hasPermission false."
  claims: "45b6ee8c62190fbaa40b8e487cae06678b1f5666767b11d50cc332dd80cb988d"
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA.recover at KMSVerifier.sol:423, no ERC-1271, threshold 7 of 13 signers, finalizeUnwrap pays the signed amount; live: wrapper unpaused, 7-signature unwrap passed; no pause in verifier."
  claims: "ecbf167192bc6452db53e22259e1956d3d34c30f8dfe62ae4aee7934b81bc1d0"
related:
- confidentialwrapper-1f6a9371-kms-decryption-proof
- confidentialwrapper-2ebbd099-kms-decryption-proof
- confidentialwrapper-4fccf804-kms-decryption-proof
- confidentialwrapper-501b014f-kms-decryption-proof
- confidentialwrapper-63a60acc-kms-decryption-proof
- confidentialwrapper-66bf74e9-kms-decryption-proof
- confidentialwrapper-73cc9af9-kms-decryption-proof
- confidentialwrapper-76a3f985-kms-decryption-proof
- confidentialwrapper-77f8207e-kms-decryption-proof
- confidentialwrapper-80ae7dbc-kms-decryption-proof
- confidentialwrapper-80cb147f-kms-decryption-proof
- confidentialwrapper-85de671c-kms-decryption-proof
- confidentialwrapper-8900123f-kms-decryption-proof
- confidentialwrapper-9abb8f3d-kms-decryption-proof
- confidentialwrapper-a28a369d-kms-decryption-proof
- confidentialwrapper-a873750c-kms-decryption-proof
- confidentialwrapper-ae0207c7-kms-decryption-proof
- confidentialwrapper-b1b18ad1-kms-decryption-proof
- confidentialwrapper-b6e5299f-kms-decryption-proof
- confidentialwrapper-ba4cff6e-kms-decryption-proof
- confidentialwrapper-bac6dedf-kms-decryption-proof
- confidentialwrapper-d86ae89c-kms-decryption-proof
- confidentialwrapper-da9396b8-kms-decryption-proof
- confidentialwrapper-e978f221-kms-decryption-proof
- confidentialwrapper-ea9a15a2-kms-decryption-proof
- confidentialwrapper-f921a5b0-kms-decryption-proof
---

## What happens

Zama's KMSVerifier accepts a decryption result when 7 of its 13 registered signers sign it with ECDSA. Confidential-token wrappers that use it, such as cUSDT, pay out whatever amount such a result states. With a quantum computer, forging 7 of those keys lets someone unwrap more than they wrapped.

## Evidence

- [The signature check](https://etherscan.io/address/0x920e494dda62c2e07fdc23434c6b5084c218da43#code) recovers each signature with ECDSA, needs 7 distinct registered signers and has no ERC-1271 path.
- The [cUSDT wrapper](https://etherscan.io/address/0xae0207c757aa2b4019ad96edd0092ddc63ef0c50#code) holds 4,343,338 USDT, is not paused, uses this verifier and pays the signed amount in finalizeUnwrap.
- The owner of Zama's ACL, a [DAO contract](https://etherscan.io/address/0xb6d69d5f334d8b97b194617b53c6ab62f8681ef3), can upgrade the verifier, and can propose a new signer set that the KMS committees must confirm.

## Reviewer notes

### Mechanism

Proxy to KMSVerifier v0.4.0 (upgraded at block 26,493,783). verifyDecryptionEIP712KMSSignatures (from line 142) hashes an EIP-712 PublicDecryptVerification over handles, cleartexts and extra data. _verifySignaturesDigestForContext (from line 343) recovers each signature with ECDSA.recover (line 423), reverts on an address that is not a signer of the context in ProtocolConfig, and passes at the threshold of distinct signers: 7 of 13 plain accounts in the only valid context. A wrapper's finalizeUnwrap checks the cleartext amount through this verifier, then pays that amount times rate() of the underlying. Forging 7 keys lets someone finalize a small unwrap request with a larger amount. Verifier and ProtocolConfig upgrades are onlyACLOwner: the owner of ACL 0xca2e...ffb6, a proxy to Aragon OSx's DAO. The ACL owner can also open a pending signer set, which becomes active only after committee confirmations. A new signer set is still ECDSA; the fix is an upgrade.

### Checks

- Header facts: this address alone, at block 26,588,000.
- Ruled out: an ERC-1271 or code-size path: _recoverSigner is ECDSA.recover only (lines 417-423).
- Ruled out: an unused implementation: this address is the proxy users call, with 6,800 transactions in the 90 days to block 26,438,999 (study data, not re-counted); the cUSDT wrapper stores it as its verifier.
- Ruled out: an older signer set: the current context is the first one.
- Ruled out: signers already contracts: all 13 have no code at the block.
- Ruled out: a key rotation as the fix: a new signer set is ECDSA too.
- Value: escrow, $7,489,044: each wrapper's underlying() balance at block 26,588,000 times its tools/tokens.json price, summed and rounded once; unpriced underlyings are left out, and so is cUSDT's 1.01 USDC, which unwrap cannot pay. The verifier had 0 ETH at the block; its tokens were not read, and it sends nothing out; funds sit in the wrappers, whose exits were not read.
- Signers' keys: cUSDC finalizeUnwrap 0x09b0db75 passed the verifier (UnwrapFinalized); its 7 signatures recover to 7 registered signers, so their public keys are recoverable from chain data although their nonces are 0.
- Upgrade control: DAO.execute needs EXECUTE_PERMISSION_ID, held at the block by Aragon multisigs 0xe43c73aa (9 of 17) and 0xbc860b6a (3 of 6).
- Ruled out: a separate EIP-8151 issue here: the cUSDT unwrap that fails at its sender's gas limit has its own card at the wrapper.

### History

- 2026-11-17: reported by study top-callers-classification.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: refreshed for #376 at block 26,588,000: v0.4.0 lines, ProtocolConfig's new implementation, escrow value of the wrapper cards, signers' keys on chain, DAO EXECUTE holders.
- 2026-12-09: second reading (GPT) kept MEDIUM; escrow now counts only what unwrap can pay, the DAO proposes rather than sets signers, and the signer and revocation claims carry their own checks.
