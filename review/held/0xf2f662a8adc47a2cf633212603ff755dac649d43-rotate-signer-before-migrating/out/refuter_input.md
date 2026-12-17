# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Relayer refuses a stored signer once its account takes real code

Contract: unnamed 0xf2f662a8adc47a2cf633212603ff755dac649d43
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0xf2f662a8adc47a2cf633212603ff755dac649d43#code)

Why this severity: Dormant: signer has real code, whitelist empty; admin grants roles via upgradeToAndCall, then role holders set signers.

What happens: Mint, burn and transfer need ECDSA signatures. The platform signer is a Safe contract with real code and the whitelist is empty, so the relayer accepts nothing. Proxy admin 0xff64...b522 grants roles only via upgradeToAndCall (direct calls revert) or upgrade; a role holder calls the setters.

What the team can do: Grant the roles via upgradeToAndCall; role holders call setPlatformSigner now, setUserWalletConfig for whitelisted wallets before real code.

Evidence:
- The [implementation bytecode](https://etherscan.io/address/0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10#code) recovers signatures with ecrecover and has no ERC-1271 path.
- The platform signer is [a Safe contract](https://etherscan.io/address/0x298694225Dcb938240Bd25e74FC7F200434a7173#code); setPlatformSigner and setUserWalletConfig replace the stored signers.
- An [EIP-7702 delegation](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md) still recovers; only an account with real code is refused.

# Sentences of What happens

- what-1: Mint, burn and transfer need ECDSA signatures.  (checks: exec-mint-selector, exec-burn-selector, exec-transfer-selector, ecrecover-call, ecdsa-halforder, no-1271, mint-ok, burn-ok, transfer-ok, mint-real-signer, burn-real-signer, transfer-real-signer, mint-wrong-user, ref-eip8151)
- what-2: The platform signer is a Safe contract with real code and the whitelist is empty, so the relayer accepts nothing.  (checks: platform-signer, signer-code, signer-mastercopy, signer-version, whitelist-length, mint-not-whitelisted, platform-manager-count, users-manager-count)
- what-3: Proxy admin 0xff64...b522 grants roles only via upgradeToAndCall (direct calls revert) or upgrade; a role holder calls the setters.  (checks: admin-code, admin-nonce, admin-role, admin-role-count, admin-role-member, admin-grant, admin-direct-setter, admin-direct-grant, admin-upgrade, proxy-admin-slot, proxy-upgrade, setter-role, setter-selector, usetter-role, usetter-nowl, usetter-selector, platform-manager-count, users-manager-count, role-value, urole-value)

# Other parts and their checks

- evidence-1: checks impl-code, proxy-impl-slot, ecrecover-call, ecdsa-halforder, no-1271, no-legacy-1271, exec-mint-selector, exec-burn-selector, exec-transfer-selector, mint-ok, burn-ok, transfer-ok
- evidence-2: checks platform-signer, signer-code, signer-mastercopy, signer-version, setter-selector, setter-body, setter-role-const, setter-role, setter-norole, setter-same, usetter-selector, usetter-role, usetter-norole, usetter-nowl, role-value, urole-value, platform-manager-count, users-manager-count, admin-grant, admin-direct-setter, admin-direct-grant
- evidence-3: checks ref-eip8151, ecrecover-call, mint-real-signer, burn-real-signer, transfer-real-signer
- justification: checks signer-code, signer-mastercopy, whitelist-length, ecrecover-call, ref-eip8151, setter-role, usetter-role, usetter-nowl, admin-grant, admin-direct-setter, admin-direct-grant, platform-manager-count, users-manager-count
- action: checks setter-role, setter-body, setter-selector, usetter-role, usetter-nowl, usetter-norole, usetter-selector, admin-grant, admin-direct-setter, admin-direct-grant, admin-upgrade, admin-role, proxy-upgrade, platform-manager-count, users-manager-count, role-value, urole-value
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] proxy-code: the proxy holds 2,196 bytes of contract code
    {"code": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "is": "contract", "bytes": 2196}
    found: contract, 2,196 bytes
- [ok] proxy-impl-slot: the proxy's EIP-1967 implementation slot names the implementation
    {"storage": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000095cf7b20fe45b85d9e010823a63ba5e6c3e60b10"}
    found: 0x00000000000000000000000095cf7b20fe45b85d9e010823a63ba5e6c3e60b10
- [ok] proxy-init: the proxy's initializer slot is 1: it is initialized
    {"storage": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "slot": "0x0", "is": 1}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] proxy-delegatecall: the proxy delegatecalls its implementation on each call
    {"source": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "file": "Proxy.sol", "line": 60, "has": "_delegate(_implementation());"}
    found: lib/openzeppelin-contracts/contracts/proxy/Proxy.sol lines 60-60: _delegate(_implementation());
- [ok] proxy-upgrade: the proxy admin's upgradeTo replaces the implementation
    {"source": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "file": "TransparentUpgradeableProxy.sol", "lines": [154, 158], "has": "_upgradeToAndCall(newImplementation, bytes(\"\"), false);"}
    found: lib/openzeppelin-contracts/contracts/proxy/transparent/TransparentUpgradeableProxy.sol lines 154-158: function _dispatchUpgradeTo() private returns (bytes memory) { _requireZeroValue(); address newImplementation = abi.deco
- [ok] proxy-admin-slot: the proxy admin slot holds 0xff64...b522
    {"storage": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "slot": "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103", "is": "0x000000000000000000000000ff64a8a1b41d64d01f79ce7be4d40f62c631b522"}
    found: 0x000000000000000000000000ff64a8a1b41d64d01f79ce7be4d40f62c631b522
- [ok] impl-code: the implementation holds 21,284 bytes of unverified code
    {"code": "0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10", "is": "contract", "bytes": 21284}
    found: contract, 21,284 bytes
- [ok] platform-signer: the stored platform signer is 0x2986...7173
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "platformSigner()(address)", "is": "0x298694225dcb938240bd25e74fc7f200434a7173"}
    found: 0x298694225dcb938240bd25e74fc7f200434a7173
- [ok] signer-code: the stored platform signer is a contract with real code at the block
    {"code": "0x298694225dcb938240bd25e74fc7f200434a7173", "is": "contract", "bytes": 171}
    found: contract, 171 bytes
- [ok] signer-mastercopy: the platform signer is a Safe proxy with singleton 0x4167...461a
    {"call": "0x298694225dcb938240bd25e74fc7f200434a7173", "fn": "masterCopy()(address)", "is": "0x41675c099f32341bf84bfc5382af534df5c7461a"}
    found: 0x41675c099f32341bf84bfc5382af534df5c7461a
- [ok] signer-version: the platform signer is Safe 1.4.1
    {"call": "0x298694225dcb938240bd25e74fc7f200434a7173", "fn": "VERSION()(string)", "is": "1.4.1"}
    found: 1.4.1
- [ok] whitelist-length: no wallet is whitelisted at the block
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "getWhitelistLength()(uint256)", "is": 0}
    found: 0
- [ok] paused: the relayer is not paused at the block
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] entrypoint: the relayer's EntryPoint is 0x4337...f108
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "entryPoint()(address)", "is": "0x4337084d9e255ff0702461cf8895ce9e3b5ff108"}
    found: 0x4337084d9e255ff0702461cf8895ce9e3b5ff108
- [ok] platform-id: the platform id is TOKENIQ
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "platformId()(string)", "is": "TOKENIQ"}
    found: TOKENIQ
- [ok] token: the relayer's token is 0xe417...bef4
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "token()(address)", "is": "0xe4173f254faee346c8313d46d3409944f48dbef4"}
    found: 0xe4173f254faee346c8313d46d3409944f48dbef4
- [ok] eth-balance: the proxy holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xf2f662a8adc47a2cf633212603ff755dac649d43"], "is": 0}
    found: 0
- [ok] rubt-balance: the proxy holds no RUBT at the block
    {"call": "0xe4173f254faee346c8313d46d3409944f48dbef4", "fn": "balanceOf(address)(uint256)", "args": ["0xf2f662a8adc47a2cf633212603ff755dac649d43"], "is": 0}
    found: 0
- [ok] admin-code: the proxy admin is an account without code
    {"code": "0xff64a8a1b41d64d01f79ce7be4d40f62c631b522", "is": "empty"}
    found: empty, 0 bytes
- [ok] admin-nonce: the proxy admin has sent 519 transactions
    {"nonce": "0xff64a8a1b41d64d01f79ce7be4d40f62c631b522", "is": 519}
    found: 519
- [ok] admin-role: the proxy admin holds DEFAULT_ADMIN_ROLE
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xff64a8a1b41d64d01f79ce7be4d40f62c631b522"], "is": true}
    found: True
- [ok] admin-role-count: one account holds DEFAULT_ADMIN_ROLE
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000"], "is": 1}
    found: 1
- [ok] admin-role-member: the DEFAULT_ADMIN_ROLE member is the proxy admin
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", 0], "is": "0xff64a8a1b41d64d01f79ce7be4d40f62c631b522"}
    found: 0xff64a8a1b41d64d01f79ce7be4d40f62c631b522
- [ok] platform-manager-count: no account holds the platform manager role
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0xab538675bf961a344c31ab0f84b867b850736e871cc7bf3055ce65100abe02ea"], "is": 0}
    found: 0
- [ok] users-manager-count: no account holds the users manager role
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0x5ebedfa6104e4963a67c17c9b73e50a627c5307e1a07c68dd391bb0e4fc974d3"], "is": 0}
    found: 0
- [ok] role-value: the platform manager role hash is 0xab53...02ea
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "PLATFORM_MANAGER_ROLE()(bytes32)", "is": "0xab538675bf961a344c31ab0f84b867b850736e871cc7bf3055ce65100abe02ea"}
    found: 0xab538675bf961a344c31ab0f84b867b850736e871cc7bf3055ce65100abe02ea
- [ok] urole-value: the users manager role hash is 0x5ebe...74d3
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "USERS_MANAGER_ROLE()(bytes32)", "is": "0x5ebedfa6104e4963a67c17c9b73e50a627c5307e1a07c68dd391bb0e4fc974d3"}
    found: 0x5ebedfa6104e4963a67c17c9b73e50a627c5307e1a07c68dd391bb0e4fc974d3
- [ok] admin-upgrade: the proxy admin can upgrade the proxy
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "upgradeTo(address)()", "args": ["0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10"], "from": "0xff64a8a1b41d64d01f79ce7be4d40f62c631b522", "is": "0x"}
    found: 
- [ok] admin-grant: the proxy admin can grant the platform manager role through upgradeToAndCall
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "upgradeToAndCall(address,bytes)()", "args": ["0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10", "0x2f2ff15dab538675bf961a344c31ab0f84b867b850736e871cc7bf3055ce65100abe02ea0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"], "from": "0xff64a8a1b41d64d01f79ce7be4d40f62c631b522", "is": "0x"}
    found: 
- [ok] admin-direct-setter: the proxy admin's direct setPlatformSigner call reverts: admin cannot fallback to proxy target
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "setPlatformSigner(address)()", "args": ["0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"], "from": "0xff64a8a1b41d64d01f79ce7be4d40f62c631b522", "reverts_with": "admin cannot fallback to proxy target"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: TransparentUpgradeableProxy: admin cannot fallback to proxy target', 'data': '0x08c379a0000000000000000000)
- [ok] admin-direct-grant: the proxy admin's direct grantRole call reverts: admin cannot fallback to proxy target
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "grantRole(bytes32,address)()", "args": ["0xab538675bf961a344c31ab0f84b867b850736e871cc7bf3055ce65100abe02ea", "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"], "from": "0xff64a8a1b41d64d01f79ce7be4d40f62c631b522", "reverts_with": "admin cannot fallback to proxy target"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: TransparentUpgradeableProxy: admin cannot fallback to proxy target', 'data': '0x08c379a0000000000000000000)
- [ok] nonadmin-upgrade: a non-admin call to upgradeTo reverts
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "upgradeTo(address)()", "args": ["0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10"], "from": "0x0000000000000000000000000000000000000009", "reverts": true}
    found: reverted (eth_call: {'data': '0x', 'code': 3, 'message': 'execution reverted'})
- [ok] setter-selector: the selector of setPlatformSigner(address) is in the code
    {"selector": "0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10", "fn": "setPlatformSigner(address)"}
    found: 0x3b79c44f present
- [ok] setter-body: the setPlatformSigner handler checks the role, rejects the same signer and writes slot 0x133
    {"bytecode": "0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10", "has": "5b6113ef6000805160206152cf83398151915233611dfe565b61140c5760405163314a757960e21b815260040160405180910390fd5b610133546001600160a01b0380831691160361143b576040516306ca7a9d60e21b815260040160405180910390fd5b61013380546001600160a01b0319166001600160a01b03831690811790915560"}
    found: present in 21,284 bytes
- [ok] setter-role-const: the code holds the platform manager role hash used by the setter
    {"bytecode": "0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10", "has": "ab538675bf961a344c31ab0f84b867b850736e871cc7bf3055ce65100abe02ea"}
    found: present in 21,284 bytes
- [ok] setter-norole: setPlatformSigner reverts without the platform manager role
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "setPlatformSigner(address)()", "args": ["0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"], "from": "0x0000000000000000000000000000000000000009", "reverts_with": "0xc529d5e4"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xc529d5e4'})
- [ok] setter-role: setPlatformSigner succeeds when the caller holds the platform manager role
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "setPlatformSigner(address)()", "args": ["0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"], "from": "0x0000000000000000000000000000000000000009", "override": {"0xf2f662a8adc47a2cf633212603ff755dac649d43": {"stateDiff": {"0xed47fd7fd98f0bc84429740d3cb0fbe7b8ad6bd1edaab71ae7688cf1673d4942": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}, "is": "0x"}
    found: 
- [ok] setter-same: setPlatformSigner reverts when the new signer equals slot 0x133
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "setPlatformSigner(address)()", "args": ["0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"], "from": "0x0000000000000000000000000000000000000009", "override": {"0xf2f662a8adc47a2cf633212603ff755dac649d43": {"stateDiff": {"0xed47fd7fd98f0bc84429740d3cb0fbe7b8ad6bd1edaab71ae7688cf1673d4942": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000000000000000000000000000133": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"}}}, "reverts_with": "0x1b29ea74"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x1b29ea74'})
- [ok] exec-mint-selector: the selector of executeMint is in the code
    {"selector": "0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10", "fn": "executeMint((address,uint256,uint128,uint128),bytes,bytes)"}
    found: 0x51d93e2a present
- [ok] exec-burn-selector: the selector of executeBurn is in the code
    {"selector": "0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10", "fn": "executeBurn((address,uint256,uint128,uint128),bytes,bytes)"}
    found: 0xb88fc9f1 present
- [ok] exec-transfer-selector: the selector of executeTransfer is in the code
    {"selector": "0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10", "fn": "executeTransfer((address,address,uint256,uint128,uint128),bytes,bytes)"}
    found: 0x64da5a50 present
- [ok] ecrecover-call: the code calls the ecrecover precompile with all remaining gas
    {"bytecode": "0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10", "has": "60019060a0016020604051602081039080840390855afa"}
    found: present in 21,284 bytes
- [ok] ecdsa-halforder: the recovery uses ECDSA and rejects high-s signatures
    {"bytecode": "0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10", "has": "7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0"}
    found: present in 21,284 bytes
- [ok] no-1271: the implementation has no ERC-1271 isValidSignature selector
    {"bytecode": "0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10", "has": "1626ba7e", "absent": true}
    found: absent in 21,284 bytes
- [ok] no-legacy-1271: the implementation has no legacy ERC-1271 selector
    {"bytecode": "0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10", "has": "20c13b0b", "absent": true}
    found: absent in 21,284 bytes
- [ok] mint-ok: with the stored signers set to key 1's address and a token stub, key 1's signatures pass executeMint
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "executeMint((address,uint256,uint128,uint128),bytes,bytes)()", "args": [["0x1111111111111111111111111111111111111111", 1000, 0, 1800000000], "0x3dbc88cdf718aa84662ab275ef1ff769582cf826430e36f434fda1d98a93385b77bb160cf9bd3f9953183cfe885a4e1d37efdd0fad58642f490844ebad2c58011c", "0x3dbc88cdf718aa84662ab275ef1ff769582cf826430e36f434fda1d98a93385b77bb160cf9bd3f9953183cfe885a4e1d37efdd0fad58642f490844ebad2c58011c"], "from": "0x4337084d9e255ff0702461cf8895ce9e3b5ff108", "override": {"0xf2f662a8adc47a2cf633212603ff755dac649d43": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000133": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf", "0x6582671fb4af1c6a98bdf5de370c2722c5028b2aa62a712058a88d16ccf7c871": "0x0000000000000000000000000000000000000000000000000000000000000001", "0xcf9c120d56327ff1d4ac9b395819f9a4beabffb404fa1e8d9540dc0f17a68ebd": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf", "0xcf9c120d56327ff1d4ac9b395819f9a4beabffb404fa1e8d9540dc0f17a68ebf": "0x0000000000000000000000000000000000000000000000000000000000000000"}}, "0xe4173f254faee346c8313d46d3409944f48dbef4": {"code": "0x600160005260206000f3"}}, "is": "0x"}
    found: 
- [ok] burn-ok: with the stored signers set to key 1's address and a token stub, key 1's signatures pass executeBurn
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "executeBurn((address,uint256,uint128,uint128),bytes,bytes)()", "args": [["0x2222222222222222222222222222222222222222", 1000, 0, 1800000000], "0x2a4831d7a3381338f56f73102f41f9fb9f5ffde0eb999091315fa1dde80bf3ea1cd9e8284367e461dc6ac827400cd6858977115f964962e453e35cc5f0b6e8981c", "0x2a4831d7a3381338f56f73102f41f9fb9f5ffde0eb999091315fa1dde80bf3ea1cd9e8284367e461dc6ac827400cd6858977115f964962e453e35cc5f0b6e8981c"], "from": "0x4337084d9e255ff0702461cf8895ce9e3b5ff108", "override": {"0xf2f662a8adc47a2cf633212603ff755dac649d43": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000133": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf", "0x3a75ed2d9a84191eae4a9a05a214213bd2b01f53d6efc510c9c3a5a7c2340c01": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x2b64903d378b26216c8ff6d80d2db91bf0847379a2d5c093dfa1d05f9fa1b625": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf", "0x2b64903d378b26216c8ff6d80d2db91bf0847379a2d5c093dfa1d05f9fa1b627": "0x0000000000000000000000000000000000000000000000000000000000000000"}}, "0xe4173f254faee346c8313d46d3409944f48dbef4": {"code": "0x600160005260206000f3"}}, "is": "0x"}
    found: 
- [ok] transfer-ok: with the stored signers set to key 1's address and a token stub, key 1's signatures pass executeTransfer
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "executeTransfer((address,address,uint256,uint128,uint128),bytes,bytes)()", "args": [["0x2222222222222222222222222222222222222222", "0x1111111111111111111111111111111111111111", 1000, 0, 1800000000], "0x2b3d87ae0c10751fa988965f8624ef15ca04a47b0edd64a698623ca5b70813e66df24503c9714db8a9ea13e735fa9ca284cdc2ce57ebcaa0b91f3c7667984a241b", "0x2b3d87ae0c10751fa988965f8624ef15ca04a47b0edd64a698623ca5b70813e66df24503c9714db8a9ea13e735fa9ca284cdc2ce57ebcaa0b91f3c7667984a241b"], "from": "0x4337084d9e255ff0702461cf8895ce9e3b5ff108", "override": {"0xf2f662a8adc47a2cf633212603ff755dac649d43": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000133": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf", "0x3a75ed2d9a84191eae4a9a05a214213bd2b01f53d6efc510c9c3a5a7c2340c01": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x6582671fb4af1c6a98bdf5de370c2722c5028b2aa62a712058a88d16ccf7c871": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x2b64903d378b26216c8ff6d80d2db91bf0847379a2d5c093dfa1d05f9fa1b625": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf", "0x2b64903d378b26216c8ff6d80d2db91bf0847379a2d5c093dfa1d05f9fa1b627": "0x0000000000000000000000000000000000000000000000000000000000000000"}}, "0xe4173f254faee346c8313d46d3409944f48dbef4": {"code": "0x600160005260206000f3"}}, "is": "0x"}
    found: 
- [ok] mint-real-signer: with the real platform signer, key 1's signature is refused as an invalid platform signature
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "executeMint((address,uint256,uint128,uint128),bytes,bytes)()", "args": [["0x1111111111111111111111111111111111111111", 1000, 0, 1800000000], "0x3dbc88cdf718aa84662ab275ef1ff769582cf826430e36f434fda1d98a93385b77bb160cf9bd3f9953183cfe885a4e1d37efdd0fad58642f490844ebad2c58011c", "0x3dbc88cdf718aa84662ab275ef1ff769582cf826430e36f434fda1d98a93385b77bb160cf9bd3f9953183cfe885a4e1d37efdd0fad58642f490844ebad2c58011c"], "from": "0x4337084d9e255ff0702461cf8895ce9e3b5ff108", "override": {"0xf2f662a8adc47a2cf633212603ff755dac649d43": {"stateDiff": {"0x6582671fb4af1c6a98bdf5de370c2722c5028b2aa62a712058a88d16ccf7c871": "0x0000000000000000000000000000000000000000000000000000000000000001", "0xcf9c120d56327ff1d4ac9b395819f9a4beabffb404fa1e8d9540dc0f17a68ebd": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf", "0xcf9c120d56327ff1d4ac9b395819f9a4beabffb404fa1e8d9540dc0f17a68ebf": "0x0000000000000000000000000000000000000000000000000000000000000000"}}, "0xe4173f254faee346c8313d46d3409944f48dbef4": {"code": "0x600160005260206000f3"}}, "reverts_with": "0xa3653075"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xa3653075'})
- [ok] burn-real-signer: with the real platform signer, key 1's signature is refused for executeBurn
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "executeBurn((address,uint256,uint128,uint128),bytes,bytes)()", "args": [["0x2222222222222222222222222222222222222222", 1000, 0, 1800000000], "0x2a4831d7a3381338f56f73102f41f9fb9f5ffde0eb999091315fa1dde80bf3ea1cd9e8284367e461dc6ac827400cd6858977115f964962e453e35cc5f0b6e8981c", "0x2a4831d7a3381338f56f73102f41f9fb9f5ffde0eb999091315fa1dde80bf3ea1cd9e8284367e461dc6ac827400cd6858977115f964962e453e35cc5f0b6e8981c"], "from": "0x4337084d9e255ff0702461cf8895ce9e3b5ff108", "override": {"0xf2f662a8adc47a2cf633212603ff755dac649d43": {"stateDiff": {"0x3a75ed2d9a84191eae4a9a05a214213bd2b01f53d6efc510c9c3a5a7c2340c01": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x2b64903d378b26216c8ff6d80d2db91bf0847379a2d5c093dfa1d05f9fa1b625": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf", "0x2b64903d378b26216c8ff6d80d2db91bf0847379a2d5c093dfa1d05f9fa1b627": "0x0000000000000000000000000000000000000000000000000000000000000000"}}, "0xe4173f254faee346c8313d46d3409944f48dbef4": {"code": "0x600160005260206000f3"}}, "reverts_with": "0xa3653075"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xa3653075'})
- [ok] transfer-real-signer: with the real platform signer, key 1's signature is refused for executeTransfer
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "executeTransfer((address,address,uint256,uint128,uint128),bytes,bytes)()", "args": [["0x2222222222222222222222222222222222222222", "0x1111111111111111111111111111111111111111", 1000, 0, 1800000000], "0x2b3d87ae0c10751fa988965f8624ef15ca04a47b0edd64a698623ca5b70813e66df24503c9714db8a9ea13e735fa9ca284cdc2ce57ebcaa0b91f3c7667984a241b", "0x2b3d87ae0c10751fa988965f8624ef15ca04a47b0edd64a698623ca5b70813e66df24503c9714db8a9ea13e735fa9ca284cdc2ce57ebcaa0b91f3c7667984a241b"], "from": "0x4337084d9e255ff0702461cf8895ce9e3b5ff108", "override": {"0xf2f662a8adc47a2cf633212603ff755dac649d43": {"stateDiff": {"0x3a75ed2d9a84191eae4a9a05a214213bd2b01f53d6efc510c9c3a5a7c2340c01": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x6582671fb4af1c6a98bdf5de370c2722c5028b2aa62a712058a88d16ccf7c871": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x2b64903d378b26216c8ff6d80d2db91bf0847379a2d5c093dfa1d05f9fa1b625": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf", "0x2b64903d378b26216c8ff6d80d2db91bf0847379a2d5c093dfa1d05f9fa1b627": "0x0000000000000000000000000000000000000000000000000000000000000000"}}, "0xe4173f254faee346c8313d46d3409944f48dbef4": {"code": "0x600160005260206000f3"}}, "reverts_with": "0xa3653075"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xa3653075'})
- [ok] mint-wrong-user: a user signature that recovers to another key is refused
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "executeMint((address,uint256,uint128,uint128),bytes,bytes)()", "args": [["0x1111111111111111111111111111111111111111", 1000, 0, 1800000000], "0x3dbc88cdf718aa84662ab275ef1ff769582cf826430e36f434fda1d98a93385b77bb160cf9bd3f9953183cfe885a4e1d37efdd0fad58642f490844ebad2c58011c", "0x3dbc88cdf718aa84662ab275ef1ff769582cf826430e36f434fda1d98a93385b77bb160cf9bd3f9953183cfe885a4e1d37efdd0fad58642f490844ebad2c58011c"], "from": "0x4337084d9e255ff0702461cf8895ce9e3b5ff108", "override": {"0xf2f662a8adc47a2cf633212603ff755dac649d43": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000133": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf", "0x6582671fb4af1c6a98bdf5de370c2722c5028b2aa62a712058a88d16ccf7c871": "0x0000000000000000000000000000000000000000000000000000000000000001", "0xcf9c120d56327ff1d4ac9b395819f9a4beabffb404fa1e8d9540dc0f17a68ebd": "0x0000000000000000000000005eb52f8afdb5c252fc7d63e8dbe419b882cadc95", "0xcf9c120d56327ff1d4ac9b395819f9a4beabffb404fa1e8d9540dc0f17a68ebf": "0x0000000000000000000000000000000000000000000000000000000000000000"}}, "0xe4173f254faee346c8313d46d3409944f48dbef4": {"code": "0x600160005260206000f3"}}, "reverts_with": "0x1ebd8b87"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x1ebd8b87'})
- [ok] mint-not-whitelisted: executeMint reverts at the whitelist check at the block
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "executeMint((address,uint256,uint128,uint128),bytes,bytes)()", "args": [["0x1111111111111111111111111111111111111111", 1000, 0, 1800000000], "0x3dbc88cdf718aa84662ab275ef1ff769582cf826430e36f434fda1d98a93385b77bb160cf9bd3f9953183cfe885a4e1d37efdd0fad58642f490844ebad2c58011c", "0x3dbc88cdf718aa84662ab275ef1ff769582cf826430e36f434fda1d98a93385b77bb160cf9bd3f9953183cfe885a4e1d37efdd0fad58642f490844ebad2c58011c"], "from": "0x4337084d9e255ff0702461cf8895ce9e3b5ff108", "reverts_with": "0xe5860e8f"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xe5860e8f'})
- [ok] usetter-selector: the selector of setUserWalletConfig(address,address,address) is in the code
    {"selector": "0x95cf7b20fe45b85d9e010823a63ba5e6c3e60b10", "fn": "setUserWalletConfig(address,address,address)"}
    found: 0xe7f10f67 present
- [ok] usetter-norole: setUserWalletConfig reverts without the users manager role
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "setUserWalletConfig(address,address,address)()", "args": ["0x2222222222222222222222222222222222222222", "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf", "0x0000000000000000000000000000000000000000"], "from": "0x0000000000000000000000000000000000000009", "reverts_with": "0xcd47b63e"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xcd47b63e'})
- [ok] usetter-role: setUserWalletConfig replaces a wallet's signer when the caller holds the users manager role
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "setUserWalletConfig(address,address,address)()", "args": ["0x2222222222222222222222222222222222222222", "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf", "0x0000000000000000000000000000000000000000"], "from": "0x0000000000000000000000000000000000000009", "override": {"0xf2f662a8adc47a2cf633212603ff755dac649d43": {"stateDiff": {"0xbc68f39e583ede6c1f37d6e02ed3990590e42b2608ecef7b8c9dc9b7c2547470": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x3a75ed2d9a84191eae4a9a05a214213bd2b01f53d6efc510c9c3a5a7c2340c01": "0x0000000000000000000000000000000000000000000000000000000000000001", "0x2b64903d378b26216c8ff6d80d2db91bf0847379a2d5c093dfa1d05f9fa1b625": "0x0000000000000000000000005eb52f8afdb5c252fc7d63e8dbe419b882cadc95"}}}, "is": "0x"}
    found: 
- [ok] usetter-nowl: setUserWalletConfig reverts when the wallet is not whitelisted
    {"call": "0xf2f662a8adc47a2cf633212603ff755dac649d43", "fn": "setUserWalletConfig(address,address,address)()", "args": ["0x2222222222222222222222222222222222222222", "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf", "0x0000000000000000000000000000000000000000"], "from": "0x0000000000000000000000000000000000000009", "override": {"0xf2f662a8adc47a2cf633212603ff755dac649d43": {"stateDiff": {"0xbc68f39e583ede6c1f37d6e02ed3990590e42b2608ecef7b8c9dc9b7c2547470": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}, "reverts_with": "0x584a7938"}
    found: reverted (eth_call: {'data': '0x584a7938', 'code': 3, 'message': 'execution reverted: XJy8'})
- [skip] ref-eip8151: EIP-8151: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
