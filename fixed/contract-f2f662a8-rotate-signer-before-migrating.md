---
id: contract-f2f662a8-rotate-signer-before-migrating
format: 2
title: Relayer refuses a stored signer once its account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'Not active at the block: signer is a contract, whitelist empty; admin grants roles, then role holders
  set signers.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  code: bytecode
  code_url: https://etherscan.io/address/0xf2f662a8adc47a2cf633212603ff755dac649d43#code
  proxy_of: '0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10'
  copies: 1
  upgradeable: 'yes'
  admin: '0xff64a8a1b41d64d01f79ce7be4d40f62c631b522'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the roles via upgradeToAndCall; role holders call setPlatformSigner now, setUserWalletConfig for whitelisted
  wallets before real code.
evidence_level: bytecode
checks:
- id: proxy-code
  code: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  is: contract
  bytes: 2196
  says: the proxy holds 2,196 bytes of contract code
  for:
  - notes
- id: proxy-impl-slot
  storage: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000095cf7b20fe45b85d9e010823a63ba5e6c3e60b10'
  says: the proxy's EIP-1967 implementation slot names the implementation
  for:
  - evidence-1
- id: proxy-init
  storage: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  slot: '0x0'
  is: 1
  says: 'the proxy''s initializer slot is 1: it is initialized'
  for:
  - notes
- id: proxy-delegatecall
  source: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  file: Proxy.sol
  line: 60
  has: _delegate(_implementation());
  says: the proxy delegatecalls its implementation on each call
  for:
  - notes
- id: proxy-upgrade
  source: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  file: TransparentUpgradeableProxy.sol
  lines:
  - 154
  - 158
  has: _upgradeToAndCall(newImplementation, bytes(""), false);
  says: the proxy admin's upgradeTo replaces the implementation
  for:
  - action
  - what
- id: proxy-admin-slot
  storage: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000ff64a8a1b41d64d01f79ce7be4d40f62c631b522'
  says: the proxy admin slot holds 0xff64...b522
  for:
  - what
- id: impl-code
  code: '0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10'
  is: contract
  bytes: 21284
  says: the implementation holds 21,284 bytes of unverified code
  for:
  - evidence-1
- id: platform-signer
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: platformSigner()(address)
  is: '0x298694225dcb938240bd25e74fc7f200434a7173'
  says: the stored platform signer is 0x2986...7173
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x298694225dcb938240bd25e74fc7f200434a7173'
  is: contract
  bytes: 171
  says: the stored platform signer is a contract with real code at the block
  for:
  - evidence-2
  - justification
  - what
- id: signer-mastercopy
  call: '0x298694225dcb938240bd25e74fc7f200434a7173'
  fn: masterCopy()(address)
  is: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  says: the platform signer is a Safe proxy with singleton 0x4167...461a
  for:
  - evidence-2
  - justification
  - what
- id: signer-version
  call: '0x298694225dcb938240bd25e74fc7f200434a7173'
  fn: VERSION()(string)
  is: 1.4.1
  says: the platform signer is Safe 1.4.1
  for:
  - evidence-2
  - what
- id: whitelist-length
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: getWhitelistLength()(uint256)
  is: 0
  says: no wallet is whitelisted at the block
  for:
  - justification
  - what
- id: paused
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: paused()(bool)
  is: false
  says: the relayer is not paused at the block
  for:
  - notes
- id: entrypoint
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: entryPoint()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: the relayer's EntryPoint is 0x4337...f108
  for:
  - notes
- id: platform-id
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: platformId()(string)
  is: TOKENIQ
  says: the platform id is TOKENIQ
  for:
  - notes
- id: token
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: token()(address)
  is: '0xe4173f254faee346c8313d46d3409944f48dbef4'
  says: the relayer's token is 0xe417...bef4
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  is: 0
  says: the proxy holds no ETH at the block
  for:
  - notes
- id: rubt-balance
  call: '0xe4173f254faee346c8313d46d3409944f48dbef4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  is: 0
  says: the proxy holds no RUBT at the block
  for:
  - notes
- id: admin-code
  code: '0xff64a8a1b41d64d01f79ce7be4d40f62c631b522'
  is: empty
  says: the proxy admin is an account without code
  for:
  - what
- id: admin-nonce
  nonce: '0xff64a8a1b41d64d01f79ce7be4d40f62c631b522'
  is: 519
  says: the proxy admin has sent 519 transactions
  for:
  - what
- id: admin-role
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xff64a8a1b41d64d01f79ce7be4d40f62c631b522'
  is: true
  says: the proxy admin holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - what
- id: admin-role-count
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: one account holds DEFAULT_ADMIN_ROLE
  for:
  - what
- id: admin-role-member
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xff64a8a1b41d64d01f79ce7be4d40f62c631b522'
  says: the DEFAULT_ADMIN_ROLE member is the proxy admin
  for:
  - what
- id: platform-manager-count
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xab538675bf961a344c31ab0f84b867b850736e871cc7bf3055ce65100abe02ea'
  is: 0
  says: no account holds the platform manager role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: users-manager-count
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x5ebedfa6104e4963a67c17c9b73e50a627c5307e1a07c68dd391bb0e4fc974d3'
  is: 0
  says: no account holds the users manager role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: role-value
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: PLATFORM_MANAGER_ROLE()(bytes32)
  is: '0xab538675bf961a344c31ab0f84b867b850736e871cc7bf3055ce65100abe02ea'
  says: the platform manager role hash is 0xab53...02ea
  for:
  - action
  - evidence-2
  - what
- id: urole-value
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: USERS_MANAGER_ROLE()(bytes32)
  is: '0x5ebedfa6104e4963a67c17c9b73e50a627c5307e1a07c68dd391bb0e4fc974d3'
  says: the users manager role hash is 0x5ebe...74d3
  for:
  - action
  - evidence-2
  - what
- id: admin-upgrade
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: upgradeTo(address)()
  args:
  - '0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10'
  from: '0xff64a8a1b41d64d01f79ce7be4d40f62c631b522'
  is: 0x
  says: the proxy admin can upgrade the proxy
  for:
  - action
  - what
- id: admin-grant
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10'
  - '0x2f2ff15dab538675bf961a344c31ab0f84b867b850736e871cc7bf3055ce65100abe02ea0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  from: '0xff64a8a1b41d64d01f79ce7be4d40f62c631b522'
  is: 0x
  says: the proxy admin can grant the platform manager role through upgradeToAndCall
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-direct-setter
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: setPlatformSigner(address)()
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  from: '0xff64a8a1b41d64d01f79ce7be4d40f62c631b522'
  reverts_with: admin cannot fallback to proxy target
  says: 'the proxy admin''s direct setPlatformSigner call reverts: admin cannot fallback to proxy target'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-direct-grant
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: grantRole(bytes32,address)()
  args:
  - '0xab538675bf961a344c31ab0f84b867b850736e871cc7bf3055ce65100abe02ea'
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  from: '0xff64a8a1b41d64d01f79ce7be4d40f62c631b522'
  reverts_with: admin cannot fallback to proxy target
  says: 'the proxy admin''s direct grantRole call reverts: admin cannot fallback to proxy target'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nonadmin-upgrade
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: upgradeTo(address)()
  args:
  - '0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10'
  from: '0x0000000000000000000000000000000000000009'
  reverts: true
  says: a non-admin call to upgradeTo reverts
  for:
  - notes
- id: setter-selector
  selector: '0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10'
  fn: setPlatformSigner(address)
  says: the selector of setPlatformSigner(address) is in the code
  for:
  - action
  - evidence-2
  - what
- id: setter-body
  bytecode: '0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10'
  has: 5b6113ef6000805160206152cf83398151915233611dfe565b61140c5760405163314a757960e21b815260040160405180910390fd5b610133546001600160a01b0380831691160361143b576040516306ca7a9d60e21b815260040160405180910390fd5b61013380546001600160a01b0319166001600160a01b03831690811790915560
  says: the setPlatformSigner handler checks the role, rejects the same signer and writes slot 0x133
  for:
  - action
  - evidence-2
- id: setter-role-const
  bytecode: '0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10'
  has: ab538675bf961a344c31ab0f84b867b850736e871cc7bf3055ce65100abe02ea
  says: the code holds the platform manager role hash used by the setter
  for:
  - evidence-2
- id: setter-norole
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: setPlatformSigner(address)()
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  from: '0x0000000000000000000000000000000000000009'
  reverts_with: '0xc529d5e4'
  says: setPlatformSigner reverts without the platform manager role
  for:
  - evidence-2
- id: setter-role
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: setPlatformSigner(address)()
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  from: '0x0000000000000000000000000000000000000009'
  override:
    '0xf2f662a8adc47a2cf633212603ff755dac649d43':
      stateDiff:
        '0xed47fd7fd98f0bc84429740d3cb0fbe7b8ad6bd1edaab71ae7688cf1673d4942': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: setPlatformSigner succeeds when the caller holds the platform manager role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-same
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: setPlatformSigner(address)()
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  from: '0x0000000000000000000000000000000000000009'
  override:
    '0xf2f662a8adc47a2cf633212603ff755dac649d43':
      stateDiff:
        '0xed47fd7fd98f0bc84429740d3cb0fbe7b8ad6bd1edaab71ae7688cf1673d4942': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0000000000000000000000000000000000000000000000000000000000000133': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: '0x1b29ea74'
  says: setPlatformSigner reverts when the new signer equals slot 0x133
  for:
  - evidence-2
- id: exec-mint-selector
  selector: '0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10'
  fn: executeMint((address,uint256,uint128,uint128),bytes,bytes)
  says: the selector of executeMint is in the code
  for:
  - evidence-1
  - what
- id: exec-burn-selector
  selector: '0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10'
  fn: executeBurn((address,uint256,uint128,uint128),bytes,bytes)
  says: the selector of executeBurn is in the code
  for:
  - evidence-1
  - what
- id: exec-transfer-selector
  selector: '0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10'
  fn: executeTransfer((address,address,uint256,uint128,uint128),bytes,bytes)
  says: the selector of executeTransfer is in the code
  for:
  - evidence-1
  - what
- id: ecrecover-call
  bytecode: '0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: ecdsa-halforder
  bytecode: '0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the recovery uses ECDSA and rejects high-s signatures
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-legacy-1271
  bytecode: '0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10'
  has: 20c13b0b
  absent: true
  says: the implementation has no legacy ERC-1271 selector
  for:
  - evidence-1
- id: mint-ok
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: executeMint((address,uint256,uint128,uint128),bytes,bytes)()
  args:
  - - '0x1111111111111111111111111111111111111111'
    - 1000
    - 0
    - 1800000000
  - '0x3dbc88cdf718aa84662ab275ef1ff769582cf826430e36f434fda1d98a93385b77bb160cf9bd3f9953183cfe885a4e1d37efdd0fad58642f490844ebad2c58011c'
  - '0x3dbc88cdf718aa84662ab275ef1ff769582cf826430e36f434fda1d98a93385b77bb160cf9bd3f9953183cfe885a4e1d37efdd0fad58642f490844ebad2c58011c'
  from: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  override:
    '0xf2f662a8adc47a2cf633212603ff755dac649d43':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000133': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x6582671fb4af1c6a98bdf5de370c2722c5028b2aa62a712058a88d16ccf7c871': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xcf9c120d56327ff1d4ac9b395819f9a4beabffb404fa1e8d9540dc0f17a68ebd': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0xcf9c120d56327ff1d4ac9b395819f9a4beabffb404fa1e8d9540dc0f17a68ebf': '0x0000000000000000000000000000000000000000000000000000000000000000'
    '0xe4173f254faee346c8313d46d3409944f48dbef4':
      code: '0x600160005260206000f3'
  is: 0x
  says: with the stored signers set to key 1's address and a token stub, key 1's signatures pass executeMint
  for:
  - evidence-1
  - what
- id: burn-ok
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: executeBurn((address,uint256,uint128,uint128),bytes,bytes)()
  args:
  - - '0x2222222222222222222222222222222222222222'
    - 1000
    - 0
    - 1800000000
  - '0x2a4831d7a3381338f56f73102f41f9fb9f5ffde0eb999091315fa1dde80bf3ea1cd9e8284367e461dc6ac827400cd6858977115f964962e453e35cc5f0b6e8981c'
  - '0x2a4831d7a3381338f56f73102f41f9fb9f5ffde0eb999091315fa1dde80bf3ea1cd9e8284367e461dc6ac827400cd6858977115f964962e453e35cc5f0b6e8981c'
  from: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  override:
    '0xf2f662a8adc47a2cf633212603ff755dac649d43':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000133': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x3a75ed2d9a84191eae4a9a05a214213bd2b01f53d6efc510c9c3a5a7c2340c01': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x2b64903d378b26216c8ff6d80d2db91bf0847379a2d5c093dfa1d05f9fa1b625': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x2b64903d378b26216c8ff6d80d2db91bf0847379a2d5c093dfa1d05f9fa1b627': '0x0000000000000000000000000000000000000000000000000000000000000000'
    '0xe4173f254faee346c8313d46d3409944f48dbef4':
      code: '0x600160005260206000f3'
  is: 0x
  says: with the stored signers set to key 1's address and a token stub, key 1's signatures pass executeBurn
  for:
  - evidence-1
  - what
- id: transfer-ok
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: executeTransfer((address,address,uint256,uint128,uint128),bytes,bytes)()
  args:
  - - '0x2222222222222222222222222222222222222222'
    - '0x1111111111111111111111111111111111111111'
    - 1000
    - 0
    - 1800000000
  - '0x2b3d87ae0c10751fa988965f8624ef15ca04a47b0edd64a698623ca5b70813e66df24503c9714db8a9ea13e735fa9ca284cdc2ce57ebcaa0b91f3c7667984a241b'
  - '0x2b3d87ae0c10751fa988965f8624ef15ca04a47b0edd64a698623ca5b70813e66df24503c9714db8a9ea13e735fa9ca284cdc2ce57ebcaa0b91f3c7667984a241b'
  from: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  override:
    '0xf2f662a8adc47a2cf633212603ff755dac649d43':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000133': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x3a75ed2d9a84191eae4a9a05a214213bd2b01f53d6efc510c9c3a5a7c2340c01': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x6582671fb4af1c6a98bdf5de370c2722c5028b2aa62a712058a88d16ccf7c871': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x2b64903d378b26216c8ff6d80d2db91bf0847379a2d5c093dfa1d05f9fa1b625': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x2b64903d378b26216c8ff6d80d2db91bf0847379a2d5c093dfa1d05f9fa1b627': '0x0000000000000000000000000000000000000000000000000000000000000000'
    '0xe4173f254faee346c8313d46d3409944f48dbef4':
      code: '0x600160005260206000f3'
  is: 0x
  says: with the stored signers set to key 1's address and a token stub, key 1's signatures pass executeTransfer
  for:
  - evidence-1
  - what
- id: mint-real-signer
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: executeMint((address,uint256,uint128,uint128),bytes,bytes)()
  args:
  - - '0x1111111111111111111111111111111111111111'
    - 1000
    - 0
    - 1800000000
  - '0x3dbc88cdf718aa84662ab275ef1ff769582cf826430e36f434fda1d98a93385b77bb160cf9bd3f9953183cfe885a4e1d37efdd0fad58642f490844ebad2c58011c'
  - '0x3dbc88cdf718aa84662ab275ef1ff769582cf826430e36f434fda1d98a93385b77bb160cf9bd3f9953183cfe885a4e1d37efdd0fad58642f490844ebad2c58011c'
  from: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  override:
    '0xf2f662a8adc47a2cf633212603ff755dac649d43':
      stateDiff:
        '0x6582671fb4af1c6a98bdf5de370c2722c5028b2aa62a712058a88d16ccf7c871': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xcf9c120d56327ff1d4ac9b395819f9a4beabffb404fa1e8d9540dc0f17a68ebd': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0xcf9c120d56327ff1d4ac9b395819f9a4beabffb404fa1e8d9540dc0f17a68ebf': '0x0000000000000000000000000000000000000000000000000000000000000000'
    '0xe4173f254faee346c8313d46d3409944f48dbef4':
      code: '0x600160005260206000f3'
  reverts_with: '0xa3653075'
  says: with the real platform signer, key 1's signature is refused as an invalid platform signature
  for:
  - evidence-3
  - what
- id: burn-real-signer
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: executeBurn((address,uint256,uint128,uint128),bytes,bytes)()
  args:
  - - '0x2222222222222222222222222222222222222222'
    - 1000
    - 0
    - 1800000000
  - '0x2a4831d7a3381338f56f73102f41f9fb9f5ffde0eb999091315fa1dde80bf3ea1cd9e8284367e461dc6ac827400cd6858977115f964962e453e35cc5f0b6e8981c'
  - '0x2a4831d7a3381338f56f73102f41f9fb9f5ffde0eb999091315fa1dde80bf3ea1cd9e8284367e461dc6ac827400cd6858977115f964962e453e35cc5f0b6e8981c'
  from: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  override:
    '0xf2f662a8adc47a2cf633212603ff755dac649d43':
      stateDiff:
        '0x3a75ed2d9a84191eae4a9a05a214213bd2b01f53d6efc510c9c3a5a7c2340c01': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x2b64903d378b26216c8ff6d80d2db91bf0847379a2d5c093dfa1d05f9fa1b625': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x2b64903d378b26216c8ff6d80d2db91bf0847379a2d5c093dfa1d05f9fa1b627': '0x0000000000000000000000000000000000000000000000000000000000000000'
    '0xe4173f254faee346c8313d46d3409944f48dbef4':
      code: '0x600160005260206000f3'
  reverts_with: '0xa3653075'
  says: with the real platform signer, key 1's signature is refused for executeBurn
  for:
  - evidence-3
  - what
- id: transfer-real-signer
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: executeTransfer((address,address,uint256,uint128,uint128),bytes,bytes)()
  args:
  - - '0x2222222222222222222222222222222222222222'
    - '0x1111111111111111111111111111111111111111'
    - 1000
    - 0
    - 1800000000
  - '0x2b3d87ae0c10751fa988965f8624ef15ca04a47b0edd64a698623ca5b70813e66df24503c9714db8a9ea13e735fa9ca284cdc2ce57ebcaa0b91f3c7667984a241b'
  - '0x2b3d87ae0c10751fa988965f8624ef15ca04a47b0edd64a698623ca5b70813e66df24503c9714db8a9ea13e735fa9ca284cdc2ce57ebcaa0b91f3c7667984a241b'
  from: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  override:
    '0xf2f662a8adc47a2cf633212603ff755dac649d43':
      stateDiff:
        '0x3a75ed2d9a84191eae4a9a05a214213bd2b01f53d6efc510c9c3a5a7c2340c01': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x6582671fb4af1c6a98bdf5de370c2722c5028b2aa62a712058a88d16ccf7c871': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x2b64903d378b26216c8ff6d80d2db91bf0847379a2d5c093dfa1d05f9fa1b625': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x2b64903d378b26216c8ff6d80d2db91bf0847379a2d5c093dfa1d05f9fa1b627': '0x0000000000000000000000000000000000000000000000000000000000000000'
    '0xe4173f254faee346c8313d46d3409944f48dbef4':
      code: '0x600160005260206000f3'
  reverts_with: '0xa3653075'
  says: with the real platform signer, key 1's signature is refused for executeTransfer
  for:
  - evidence-3
  - what
- id: mint-wrong-user
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: executeMint((address,uint256,uint128,uint128),bytes,bytes)()
  args:
  - - '0x1111111111111111111111111111111111111111'
    - 1000
    - 0
    - 1800000000
  - '0x3dbc88cdf718aa84662ab275ef1ff769582cf826430e36f434fda1d98a93385b77bb160cf9bd3f9953183cfe885a4e1d37efdd0fad58642f490844ebad2c58011c'
  - '0x3dbc88cdf718aa84662ab275ef1ff769582cf826430e36f434fda1d98a93385b77bb160cf9bd3f9953183cfe885a4e1d37efdd0fad58642f490844ebad2c58011c'
  from: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  override:
    '0xf2f662a8adc47a2cf633212603ff755dac649d43':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000133': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x6582671fb4af1c6a98bdf5de370c2722c5028b2aa62a712058a88d16ccf7c871': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xcf9c120d56327ff1d4ac9b395819f9a4beabffb404fa1e8d9540dc0f17a68ebd': '0x0000000000000000000000005eb52f8afdb5c252fc7d63e8dbe419b882cadc95'
        '0xcf9c120d56327ff1d4ac9b395819f9a4beabffb404fa1e8d9540dc0f17a68ebf': '0x0000000000000000000000000000000000000000000000000000000000000000'
    '0xe4173f254faee346c8313d46d3409944f48dbef4':
      code: '0x600160005260206000f3'
  reverts_with: '0x1ebd8b87'
  says: a user signature that recovers to another key is refused
  for:
  - what
- id: mint-not-whitelisted
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: executeMint((address,uint256,uint128,uint128),bytes,bytes)()
  args:
  - - '0x1111111111111111111111111111111111111111'
    - 1000
    - 0
    - 1800000000
  - '0x3dbc88cdf718aa84662ab275ef1ff769582cf826430e36f434fda1d98a93385b77bb160cf9bd3f9953183cfe885a4e1d37efdd0fad58642f490844ebad2c58011c'
  - '0x3dbc88cdf718aa84662ab275ef1ff769582cf826430e36f434fda1d98a93385b77bb160cf9bd3f9953183cfe885a4e1d37efdd0fad58642f490844ebad2c58011c'
  from: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  reverts_with: '0xe5860e8f'
  says: executeMint reverts at the whitelist check at the block
  for:
  - what
- id: usetter-selector
  selector: '0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10'
  fn: setUserWalletConfig(address,address,address)
  says: the selector of setUserWalletConfig(address,address,address) is in the code
  for:
  - action
  - evidence-2
  - what
- id: usetter-norole
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: setUserWalletConfig(address,address,address)()
  args:
  - '0x2222222222222222222222222222222222222222'
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x0000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000009'
  reverts_with: '0xcd47b63e'
  says: setUserWalletConfig reverts without the users manager role
  for:
  - action
  - evidence-2
- id: usetter-role
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: setUserWalletConfig(address,address,address)()
  args:
  - '0x2222222222222222222222222222222222222222'
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x0000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000009'
  override:
    '0xf2f662a8adc47a2cf633212603ff755dac649d43':
      stateDiff:
        '0xbc68f39e583ede6c1f37d6e02ed3990590e42b2608ecef7b8c9dc9b7c2547470': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x3a75ed2d9a84191eae4a9a05a214213bd2b01f53d6efc510c9c3a5a7c2340c01': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x2b64903d378b26216c8ff6d80d2db91bf0847379a2d5c093dfa1d05f9fa1b625': '0x0000000000000000000000005eb52f8afdb5c252fc7d63e8dbe419b882cadc95'
  is: 0x
  says: setUserWalletConfig replaces a wallet's signer when the caller holds the users manager role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: usetter-nowl
  call: '0xf2f662a8adc47a2cf633212603ff755dac649d43'
  fn: setUserWalletConfig(address,address,address)()
  args:
  - '0x2222222222222222222222222222222222222222'
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x0000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000009'
  override:
    '0xf2f662a8adc47a2cf633212603ff755dac649d43':
      stateDiff:
        '0xbc68f39e583ede6c1f37d6e02ed3990590e42b2608ecef7b8c9dc9b7c2547470': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x584a7938'
  says: setUserWalletConfig reverts when the wallet is not whitelisted
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ref-eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'EIP-8151: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers'
  for:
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
- who: r-f2f662a8-4, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WhitelistRelayer proxy 0xf2f662a8 (2,196 bytes, OZ TransparentUpgradeableProxy; EIP-1967 implementation
    0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10, unverified, 21,284 bytes): executeMint/Burn/Transfer selectors recover
    two ECDSA signatures via ecrecover (all gas, half-order bound) and have no ERC-1271 selector; override probes
    reach the checks with the real signer and revert with a wrong signer. platformSigner() 0x298694225Dcb938240Bd25e74FC7F200434a7173
    is a 171-byte Safe 1.4.1 proxy contract with real code; whitelist length 0; PLATFORM_MANAGER_ROLE and USERS_MANAGER_ROLE
    have zero members; DEFAULT_ADMIN_ROLE is proxy admin 0xff64a8a1b41d64d01f79ce7be4d40f62c631b522 (EOA, nonce
    519); its direct setPlatformSigner/grantRole calls revert, upgradeToAndCall succeeds; role holders can call
    setPlatformSigner/setUserWalletConfig, which reverts for a non-whitelisted wallet. 0 ETH. Dormant; candidate
    (bytecode). First refuter r-f2f662a8-1 disagreed (state dormancy explicitly; action must replace the platform
    signer now and name setUserWalletConfig; link the implementation page); second refuter r-f2f662a8-2 disagreed
    (proxy admin cannot call implementation setters or grantRole directly, only via upgradeToAndCall; roles are
    empty and setUserWalletConfig needs a whitelisted wallet); reader had the author rewrite what/justification/action/notes
    with checks for each. Two fresh refuters (r-f2f662a8-3, r-f2f662a8-4) agreed on the final text. PQ-17 migration
    notice INFORMATIONAL fits; card check accepted.'
- who: "reader-129"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every stated claim holds from the re-run checks at block 26,438,999: the verified TransparentUpgradeableProxy 0xf2f662a8 (2,196 bytes) delegatecalls unverified implementation 0x95cf7b20 (21,284 bytes); executeMint/Burn/Transfer selectors are present, recover two ECDSA signatures via ecrecover (STATICCALL to precompile 1 with all gas, secp256k1 half-order bound) and have no ERC-1271 selector; override probes reach the checks with the real signer and revert with a wrong signer. platformSigner() is 0x298694225Dcb938240Bd25e74FC7F200434a7173, a 171-byte Safe 1.4.1 proxy contract with real code; the whitelist length is 0; PLATFORM_MANAGER_ROLE and USERS_MANAGER_ROLE have no members; DEFAULT_ADMIN_ROLE is held by proxy admin 0xff64a8a1b41d64d01f79ce7be4d40f62c631b522 (EOA, nonce 519); its direct call to setPlatformSigner and grantRole reverts, upgradeToAndCall from it succeeds; setPlatformSigner/setUserWalletConfig succeed from role holders and setUserWalletConfig reverts for a non-whitelisted wallet. Contract holds 0 ETH. Candidate status right (bytecode evidence); PQ-17 migration notice INFORMATIONAL fits; no other finding for this address."
  claims: "168dff234ec3f87144ac4755816f9d60d6782670b66323a54389062208c59a5a"
related: []
---

## What happens

Mint, burn and transfer need ECDSA signatures. The platform signer is a Safe contract with real code and the whitelist is empty, so the relayer is not active at the block. Proxy admin 0xff64...b522 grants roles only via upgradeToAndCall (direct calls revert) or upgrade; role holders set the signers.

## Evidence

- The [implementation bytecode](https://etherscan.io/address/0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10#code) recovers signatures with ecrecover and has no ERC-1271 path.
- The platform signer is [a Safe contract](https://etherscan.io/address/0x298694225Dcb938240Bd25e74FC7F200434a7173#code); setPlatformSigner and setUserWalletConfig replace the stored signers.
- An [EIP-7702 delegation](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md) still recovers; only an account with real code is refused.

## Reviewer notes

### Mechanism

The verified proxy (OZ TransparentUpgradeableProxy) delegatecalls implementation 0x95cf7b20... (21,284 bytes, unverified). Selectors include executeMint/Burn/Transfer, platformSigner and setPlatformSigner. The execute functions, called by the EntryPoint (slot 0x12f), check the whitelist (slot 0x135), deadline and nonce, then recover two ECDSA signatures through ecrecover (STATICCALL to address 1 at 0x3c8b with all gas, OZ ECDSA tryRecover with the secp256k1 half-order bound): the user signature must recover to userInfo[account].signer (0x137) and the platform signature to platformSigner (0x133). Mismatches revert with 0x1ebd8b87 (user) or 0xa3653075 (platform). setPlatformSigner (0x3b79c44f) checks PLATFORM_MANAGER_ROLE (0xab5386... at 0x52cf), rejects the current signer (0x1b29ea74) and writes slot 0x133; setUserWalletConfig (0xe7f10f67, USERS_MANAGER_ROLE) replaces a whitelisted wallet's signer. At the block platformSigner is 0x2986...7173, a 171-byte Safe 1.4.1 proxy (2-of-3, nonce 38) with real code; the whitelist is empty, so the relayer accepts nothing. Both manager roles have no members; DEFAULT_ADMIN_ROLE is held by 0xff64...b522, also the proxy admin (empty code, nonce 519). Its direct calls revert; it can grant roles only via upgradeToAndCall or upgrade, after which a role holder calls the setters (setUserWalletConfig needs a whitelisted wallet). The signed path is dormant.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode (no-1271, no-legacy-1271).
- Ruled out: Fixed gas: the STATICCALL to precompile 0x01 forwards all remaining gas (ecrecover-call), so not PQ-14.
- Ruled out: Re-checked later: each signature is checked in the same execute call (mint-ok, burn-ok, transfer-ok), so not PQ-15.
- Ruled out: Fixed or upgrade-only signer: setPlatformSigner replaces it and the admin can upgrade, so PQ-17.
- Ruled out: Implementation: this is the initialized proxy (proxy-init, platform-signer, entrypoint), not the removed implementation.
- Ruled out: Live signer: a 171-byte contract with real code (signer-code, signer-mastercopy), so no ECDSA signature recovers to it; the relayer is not active at the block (whitelist-length, mint-not-whitelisted).
- Ruled out: Closed path: the admin 0xff64...b522 (nonce 519; admin-nonce, admin-role) can upgrade (admin-upgrade) or grant both roles via upgradeToAndCall (admin-grant); its direct calls revert (admin-direct-setter, admin-direct-grant), then a role holder can call the setters.
- Ruled out: Wallet signer: setUserWalletConfig replaces it behind USERS_MANAGER_ROLE for a whitelisted wallet (usetter-role, usetter-nowl, usetter-selector).
- Ruled out: Value: ETH/RUBT balances 0 (eth-balance, rubt-balance); value.usd 0.
- Ruled out: Not paused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
