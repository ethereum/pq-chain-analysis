# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
TantinBridge price signer must be rotated before its account takes real code

Contract: TantinBridge 0x88bbadefabcd8e2bef70c85b8985b464dced4187
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4#code)

Why this severity: Deposits fail if the price signer moves its account to real code, but the admin can replace the key first.

What happens: TantinBridge deposits need an ECDSA price signature from the stored server key. adminSetEnv replaces that key; it needs an ADMIN_ROLE holder and a superAdminAddress signature. If the server key's account takes real code, deposits revert until it is replaced; an EIP-7702 delegation still works.

What the team can do: Replace the server key with adminSetEnv before its account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4#code) checks each deposit's price signature with ECDSA against serverAddress.
- [adminSetEnv](https://etherscan.io/address/0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4#code) replaces serverAddress when an ADMIN_ROLE holder supplies a superAdminAddress signature.
- At the block [serverAddress](https://etherscan.io/address/0xB73d3e1db1d422B3534fB48298Fe317aa751E097) is 0xB73d…E097 and [superAdminAddress](https://etherscan.io/address/0x0Be3957E303A37372927D0030AC5C2F6B3525836) is 0x0Be3…5836; both have no code and superAdminAddress holds ADMIN_ROLE.

# Sentences of What happens

- what-1: TantinBridge deposits need an ECDSA price signature from the stored server key.  (checks: impl-slot, deposit-fn, deposit-price, price-recover, price-compare, server-state, server-slot, deposit-sim)
- what-2: adminSetEnv replaces that key; it needs an ADMIN_ROLE holder and a superAdminAddress signature.  (checks: rotate-fn, rotate-set, rotate-role, rotate-sig, admin-role, superadmin-slot, superadmin-code)
- what-3: If the server key's account takes real code, deposits revert until it is replaced; an EIP-7702 delegation still works.  (checks: price-recover, price-compare, deposit-price, ecdsa-recover, ecdsa-throw, eip, server-code, deposit-sim)

# Other parts and their checks

- evidence-1: checks impl-slot, deposit-fn, deposit-price, price-recover, price-compare, deposit-sim
- evidence-2: checks rotate-fn, rotate-set, rotate-role, rotate-sig
- evidence-3: checks server-state, server-slot, server-code, superadmin-slot, superadmin-code, admin-role
- justification: checks price-compare, rotate-set, admin-role
- action: checks rotate-fn, rotate-set, rotate-role, rotate-sig, admin-role, superadmin-code
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] impl-slot: the proxy delegates to the TantinBridge implementation at 0x9e0e9569
    {"storage": "0x88bbadefabcd8e2bef70c85b8985b464dced4187", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000009e0e9569ed002c0f847502ba97bbf97d0bd43dd4"}
    found: 0x0000000000000000000000009e0e9569ed002c0f847502ba97bbf97d0bd43dd4
- [ok] deposit-fn: deposit is the external function that takes the price signature
    {"source": "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4", "file": "contracts/TantinBridge.sol", "line": 115, "has": "function deposit("}
    found: contracts/TantinBridge.sol lines 115-115: function deposit(
- [ok] deposit-price: deposit requires a valid price signature before it continues
    {"source": "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4", "file": "contracts/TantinBridge.sol", "lines": [138, 141], "has": "require( checkPriceSignature(priceSignature, price, priceTimestamp), \"price signature error\" );"}
    found: contracts/TantinBridge.sol lines 138-141: require( checkPriceSignature(priceSignature, price, priceTimestamp), "price signature error" );
- [ok] price-recover: checkPriceSignature recovers the price signer with ECDSA
    {"source": "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4", "file": "contracts/TantinBridge.sol", "lines": [293, 295], "has": "messageHash.toEthSignedMessageHash().recover("}
    found: contracts/TantinBridge.sol lines 293-295: address recoverAddress = messageHash.toEthSignedMessageHash().recover( signature );
- [ok] price-compare: checkPriceSignature accepts only the stored serverAddress
    {"source": "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4", "file": "contracts/TantinBridge.sol", "line": 297, "has": "return recoverAddress == serverAddress;"}
    found: contracts/TantinBridge.sol lines 297-297: return recoverAddress == serverAddress;
- [ok] deposit-sim: with a test key in slot 3, deposit passes both signature checks and stops at the resource lookup
    {"call": "0x88bbadefabcd8e2bef70c85b8985b464dced4187", "fn": "deposit(uint256,bytes32,address,uint256,uint256,uint256,bytes,bytes)", "args": [56, "0x0000000000000000000000000000000000000000000000000000000000000001", "0x000000000000000000000000000000000000dEaD", 1000, 1, 1794969479, "0xfa09d438ad2135b9102c169ea42431e250a0cc037430f4f48118ce764ef11e177ca40d663bdb5da7f45b87880160585f4327662d98738bc7af1a2ccca6bc0eea1b", "0x334f2e124bd61d5e9e2eac76ffeff916faf0e8b6c6951afcf7d43983cc2cec67523d05951ab9e70c3fd6a94ce9c043338d8385c67a3b0cc8fd58ecce102475041c"], "from": "0x688714a5d68b505f0be45e2d325a2fc4daf8639d", "reverts_with": "resourceId not exist", "override": {"0x88bbadefabcd8e2bef70c85b8985b464dced4187": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000003": "0x000000000000000000000000688714a5d68b505f0be45e2d325a2fc4daf8639d"}}}}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: resourceId not exist', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020)
- [ok] server-state: the stored serverAddress at the block is 0xB73d3e1db1d422B3534fB48298Fe317aa751E097
    {"call": "0x88bbadefabcd8e2bef70c85b8985b464dced4187", "fn": "serverAddress()(address)", "is": "0xB73d3e1db1d422B3534fB48298Fe317aa751E097"}
    found: 0xb73d3e1db1d422b3534fb48298fe317aa751e097
- [ok] server-slot: slot 3 holds serverAddress, the slot the simulation replaces
    {"storage": "0x88bbadefabcd8e2bef70c85b8985b464dced4187", "slot": "0x3", "is": "0x000000000000000000000000b73d3e1db1d422b3534fb48298fe317aa751e097"}
    found: 0x000000000000000000000000b73d3e1db1d422b3534fb48298fe317aa751e097
- [ok] server-code: serverAddress is an account with no code at the block
    {"code": "0xb73d3e1db1d422b3534fb48298fe317aa751e097", "is": "empty"}
    found: empty, 0 bytes
- [ok] rotate-fn: adminSetEnv is the function that sets the server key
    {"source": "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4", "file": "contracts/TantinBridge.sol", "line": 50, "has": "function adminSetEnv("}
    found: contracts/TantinBridge.sol lines 50-50: function adminSetEnv(
- [ok] rotate-role: adminSetEnv requires an ADMIN_ROLE holder
    {"source": "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4", "file": "contracts/TantinBridge.sol", "line": 55, "has": "external onlyRole(ADMIN_ROLE)"}
    found: contracts/TantinBridge.sol lines 55-55: ) external onlyRole(ADMIN_ROLE) {
- [ok] rotate-set: adminSetEnv replaces serverAddress
    {"source": "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4", "file": "contracts/TantinBridge.sol", "line": 66, "has": "serverAddress = serverAddress_;"}
    found: contracts/TantinBridge.sol lines 66-66: serverAddress = serverAddress_;
- [ok] rotate-sig: adminSetEnv requires a signature from superAdminAddress
    {"source": "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4", "file": "contracts/TantinBridge.sol", "line": 319, "has": "bool res = recoverAddress == superAdminAddress;"}
    found: contracts/TantinBridge.sol lines 319-319: bool res = recoverAddress == superAdminAddress;
- [ok] admin-role: superAdminAddress holds ADMIN_ROLE at the block
    {"call": "0x88bbadefabcd8e2bef70c85b8985b464dced4187", "fn": "hasRole(bytes32,address)(bool)", "args": ["0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775", "0x0Be3957E303A37372927D0030AC5C2F6B3525836"], "is": true}
    found: True
- [ok] superadmin-slot: slot 2 holds superAdminAddress at the block
    {"storage": "0x88bbadefabcd8e2bef70c85b8985b464dced4187", "slot": "0x2", "is": "0x0000000000000000000000000be3957e303a37372927d0030ac5c2f6b3525836"}
    found: 0x0000000000000000000000000be3957e303a37372927d0030ac5c2f6b3525836
- [ok] superadmin-code: superAdminAddress is an account with no code
    {"code": "0x0be3957e303a37372927d0030ac5c2f6b3525836", "is": "empty"}
    found: empty, 0 bytes
- [ok] ecdsa-recover: ECDSA.recover calls ecrecover and treats a zero answer as invalid
    {"source": "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [142, 145], "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 142-145: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] ecdsa-throw: ECDSA.recover reverts when ecrecover returns no address
    {"source": "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [166, 167], "has": "revert ECDSAInvalidSignature();"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 166-167: } else if (error == RecoverError.InvalidSignature) { revert ECDSAInvalidSignature();
- [skip] eip: EIP-8151 returns no address for accounts with real code, not 7702 delegations
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
- [ok] no-1271: the implementation bytecode has no ERC-1271 selector
    {"selector": "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] init-once: initialize reverts InvalidInitialization, so the keys cannot be reset
    {"call": "0x88bbadefabcd8e2bef70c85b8985b464dced4187", "fn": "initialize()", "reverts_with": "0xf92ee8a9"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xf92ee8a9'})
- [ok] used: 24 deposits have completed, so the deposit path has been used
    {"call": "0x88bbadefabcd8e2bef70c85b8985b464dced4187", "fn": "localNonce()(uint256)", "is": 24}
    found: 24
- [ok] bridge-paused: the Bridge the deposit calls is not paused at the block
    {"call": "0x221441b7eeae32bfda24a7d2de71748e20966a49", "fn": "paused()(bool)", "is": false}
    found: False
