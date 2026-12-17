# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Accounts with real code can no longer deposit to TantinBridge

Contract: TantinBridge 0x88bbadefabcd8e2bef70c85b8985b464dced4187
Found by: eip-8151-impact · Joining or registering needs the account's own signature; an account with real code can no longer join.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4#code)

Why this severity: Deposits need the caller's own ECDSA signature; a caller moving to real code loses the path, and nothing is locked.

What happens: TantinBridge deposit moves a caller's tokens or ETH across chains and requires the caller's own ECDSA signature over the recipient. A caller whose account takes real code can no longer deposit; an EIP-7702 delegation keeps working. 24 deposits are recorded and the Bridge it calls is not paused.

What the team can do: Deposit before moving your account to real code; an EIP-7702 delegation keeps working.

Evidence:
- [checkDepositSignature](https://etherscan.io/address/0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4#code) recovers the signer with ECDSA and requires it to equal the caller, passed as sender.
- [deposit](https://etherscan.io/address/0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4#code) rejects a signature that recovers to another account with "recipient signature error"; called by its signer it passes both signature checks and stops at the resource lookup.
- At the block [24 deposits](https://etherscan.io/address/0x88bbadefabcd8e2bef70c85b8985b464dced4187#readContract) are recorded and the Bridge it calls is not paused.

# Sentences of What happens

- what-1: TantinBridge deposit moves a caller's tokens or ETH across chains and requires the caller's own ECDSA signature over the recipient.  (checks: impl-slot, deposit-fn, deposit-recipient-sig, deposit-sig-hash, deposit-sig-recover, deposit-sig-compare, deposit-eth, deposit-token, deposit-bridge)
- what-2: A caller whose account takes real code can no longer deposit; an EIP-7702 delegation keeps working.  (checks: deposit-recipient-sig, deposit-sig-compare, ecdsa-recover, ecdsa-throw, eip)
- what-3: 24 deposits are recorded and the Bridge it calls is not paused.  (checks: used, deposit-nonce, deposit-record, bridge-address, bridge-paused)

# Other parts and their checks

- evidence-1: checks deposit-recipient-sig, deposit-sig-hash, deposit-sig-recover, deposit-sig-compare, ecdsa-recover
- evidence-2: checks deposit-fn, deposit-recipient-sig, deposit-sig-compare, deposit-wrong-caller, deposit-ok
- evidence-3: checks used, deposit-nonce, deposit-record, bridge-address, bridge-paused
- justification: checks deposit-recipient-sig, deposit-sig-compare, ecdsa-throw, eip, deposit-wrong-caller
- action: checks deposit-ok, deposit-recipient-sig, eip
- pattern PQ-21, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] impl-slot: the proxy delegates to the TantinBridge implementation at 0x9e0e9569
    {"storage": "0x88bbadefabcd8e2bef70c85b8985b464dced4187", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000009e0e9569ed002c0f847502ba97bbf97d0bd43dd4"}
    found: 0x0000000000000000000000009e0e9569ed002c0f847502ba97bbf97d0bd43dd4
- [ok] proxy-admin: the EIP-1967 proxy admin is 0x56ae29bca00b3d9d7377b64872bb0554efb9c02d
    {"storage": "0x88bbadefabcd8e2bef70c85b8985b464dced4187", "slot": "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103", "is": "0x00000000000000000000000056ae29bca00b3d9d7377b64872bb0554efb9c02d"}
    found: 0x00000000000000000000000056ae29bca00b3d9d7377b64872bb0554efb9c02d
- [ok] init-once: initialize reverts InvalidInitialization, so the proxy is already initialized
    {"call": "0x88bbadefabcd8e2bef70c85b8985b464dced4187", "fn": "initialize()", "reverts_with": "0xf92ee8a9"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xf92ee8a9'})
- [ok] deposit-fn: deposit is the external function that takes the caller's signature
    {"source": "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4", "file": "contracts/TantinBridge.sol", "line": 115, "has": "function deposit("}
    found: contracts/TantinBridge.sol lines 115-115: function deposit(
- [ok] deposit-recipient-sig: deposit requires the caller's own signature over the recipient first
    {"source": "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4", "file": "contracts/TantinBridge.sol", "lines": [133, 136], "has": "checkDepositSignature(recipientSignature, recipient, msg.sender)"}
    found: contracts/TantinBridge.sol lines 133-136: require( checkDepositSignature(recipientSignature, recipient, msg.sender), "recipient signature error" );
- [ok] deposit-sig-hash: checkDepositSignature hashes the recipient address
    {"source": "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4", "file": "contracts/TantinBridge.sol", "line": 277, "has": "bytes32 messageHash = keccak256(abi.encode(recipient));"}
    found: contracts/TantinBridge.sol lines 277-277: bytes32 messageHash = keccak256(abi.encode(recipient));
- [ok] deposit-sig-recover: checkDepositSignature recovers the signer with ECDSA
    {"source": "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4", "file": "contracts/TantinBridge.sol", "lines": [278, 280], "has": "messageHash.toEthSignedMessageHash().recover("}
    found: contracts/TantinBridge.sol lines 278-280: address recoverAddress = messageHash.toEthSignedMessageHash().recover( signature );
- [ok] deposit-sig-compare: checkDepositSignature accepts only a recovery equal to sender, the caller
    {"source": "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4", "file": "contracts/TantinBridge.sol", "line": 282, "has": "return recoverAddress == sender;"}
    found: contracts/TantinBridge.sol lines 282-282: return recoverAddress == sender;
- [ok] deposit-eth: deposit takes the caller's ETH for a cross-chain transfer
    {"source": "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4", "file": "contracts/TantinBridge.sol", "lines": [174, 180], "has": "require( msg.value == depositData.amount, \"incorrect value supplied.\" )"}
    found: contracts/TantinBridge.sol lines 174-180: if (assetsType == uint8(AssetsType.Coin)) { tokenAddress = address(0); require( msg.value == depositData.amount, "incorr
- [ok] deposit-token: deposit pulls the caller's ERC-20 tokens
    {"source": "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4", "file": "contracts/TantinBridge.sol", "lines": [190, 194], "has": "erc20.safeTransferFrom( msg.sender, address(this), depositData.receiveAmount )"}
    found: contracts/TantinBridge.sol lines 190-194: erc20.safeTransferFrom( msg.sender, address(this), depositData.receiveAmount );
- [ok] deposit-nonce: deposit increments localNonce and records each deposit
    {"source": "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4", "file": "contracts/TantinBridge.sol", "lines": [205, 206], "has": "localNonce++; depositRecords[localNonce] = DepositRecord("}
    found: contracts/TantinBridge.sol lines 205-206: localNonce++; depositRecords[localNonce] = DepositRecord(
- [ok] deposit-bridge: deposit records the transfer by calling Bridge.deposit
    {"source": "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4", "file": "contracts/TantinBridge.sol", "lines": [225, 229], "has": "Bridge.deposit("}
    found: contracts/TantinBridge.sol lines 225-229: Bridge.deposit( depositData.destinationChainId, depositData.resourceId, data );
- [ok] ecdsa-recover: ECDSA.recover calls ecrecover with default gas
    {"source": "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 142, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 142-142: address signer = ecrecover(hash, v, r, s);
- [ok] ecdsa-throw: ECDSA.recover reverts when ecrecover returns no address
    {"source": "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [166, 167], "has": "revert ECDSAInvalidSignature();"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 166-167: } else if (error == RecoverError.InvalidSignature) { revert ECDSAInvalidSignature();
- [skip] eip: EIP-8151 returns no address when the recovered account has real code, not a 7702 delegation
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
- [ok] no-1271: the implementation bytecode has no ERC-1271 selector
    {"selector": "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] used: 24 deposits have completed, so the deposit path has been used
    {"call": "0x88bbadefabcd8e2bef70c85b8985b464dced4187", "fn": "localNonce()(uint256)", "is": 24}
    found: 24
- [ok] deposit-record: the last deposit record holds a real sender, recipient and amount
    {"call": "0x88bbadefabcd8e2bef70c85b8985b464dced4187", "fn": "depositRecords(uint256)(address,address,address,uint256,uint256,uint256)", "args": [24], "is": ["0x0000000000000000000000000000000000000000", "0xad3f1fd00f5e85a24a69eb61fa34d50e0aab1b57", "0xad3f1fd00f5e85a24a69eb61fa34d50e0aab1b57", 5000000000000000, 3, 12301]}
    found: 0x0000000000000000000000000000000000000000, 0xad3f1fd00f5e85a24a69eb61fa34d50e0aab1b57, 0xad3f1fd00f5e85a24a69eb61fa34d50e0aab1b57, 5000000000000000, 3, 12301
- [ok] bridge-address: the Bridge this contract calls at the block is 0x221441b7
    {"call": "0x88bbadefabcd8e2bef70c85b8985b464dced4187", "fn": "Bridge()(address)", "is": "0x221441b7eeae32bfda24a7d2de71748e20966a49"}
    found: 0x221441b7eeae32bfda24a7d2de71748e20966a49
- [ok] bridge-paused: the Bridge the deposit calls is not paused at the block
    {"call": "0x221441b7eeae32bfda24a7d2de71748e20966a49", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] bridge-role: TantinBridge holds BRIDGE_ROLE on the Bridge it calls
    {"call": "0x221441b7eeae32bfda24a7d2de71748e20966a49", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x52ba824bfabc2bcfcdf7f0edbb486ebb05e1836c90e78047efeb949990f72e5f", "0x88bbadefabcd8e2bef70c85b8985b464dced4187"], "is": true}
    found: True
- [ok] deposit-ok: a deposit from its signer with a test server key passes both signature checks
    {"call": "0x88bbadefabcd8e2bef70c85b8985b464dced4187", "fn": "deposit(uint256,bytes32,address,uint256,uint256,uint256,bytes,bytes)", "args": [56, "0x0000000000000000000000000000000000000000000000000000000000000001", "0x000000000000000000000000000000000000dEaD", 1000, 1, 1794969479, "0xc32d080224a894cf66a244d399ee5fe4fea90e6b0a02855c53b91d78931bba8f560e12c34aa78b6c662205e57e35d8e7267c7408862e0386c1327509b3a9f1541b", "0x679ca32bd8eefa9ac97b51e251097ee76926ab14985b7cb8b977696283e0bcd420b0adea401d34c3af5531499db55be145c914160539b67de0a438de35c705131b"], "from": "0x91e5e17383c5b069033af17280a5184270b4f6cd", "reverts_with": "resourceId not exist", "override": {"0x88bbadefabcd8e2bef70c85b8985b464dced4187": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000003": "0x00000000000000000000000091e5e17383c5b069033af17280a5184270b4f6cd"}}}}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: resourceId not exist', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020)
- [ok] deposit-wrong-caller: a valid signature is rejected when another account calls
    {"call": "0x88bbadefabcd8e2bef70c85b8985b464dced4187", "fn": "deposit(uint256,bytes32,address,uint256,uint256,uint256,bytes,bytes)", "args": [56, "0x0000000000000000000000000000000000000000000000000000000000000001", "0x000000000000000000000000000000000000dEaD", 1000, 1, 1794969479, "0xc32d080224a894cf66a244d399ee5fe4fea90e6b0a02855c53b91d78931bba8f560e12c34aa78b6c662205e57e35d8e7267c7408862e0386c1327509b3a9f1541b", "0x679ca32bd8eefa9ac97b51e251097ee76926ab14985b7cb8b977696283e0bcd420b0adea401d34c3af5531499db55be145c914160539b67de0a438de35c705131b"], "from": "0x1111111111111111111111111111111111111111", "reverts_with": "recipient signature error", "override": {"0x88bbadefabcd8e2bef70c85b8985b464dced4187": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000003": "0x00000000000000000000000091e5e17383c5b069033af17280a5184270b4f6cd"}}}}
    found: reverted (eth_call: {'message': 'execution reverted: recipient signature error', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000)
- [ok] deposit-wrong-recipient: a signature over a different recipient is rejected
    {"call": "0x88bbadefabcd8e2bef70c85b8985b464dced4187", "fn": "deposit(uint256,bytes32,address,uint256,uint256,uint256,bytes,bytes)", "args": [56, "0x0000000000000000000000000000000000000000000000000000000000000001", "0x000000000000000000000000000000000000bEEF", 1000, 1, 1794969479, "0xc32d080224a894cf66a244d399ee5fe4fea90e6b0a02855c53b91d78931bba8f560e12c34aa78b6c662205e57e35d8e7267c7408862e0386c1327509b3a9f1541b", "0x679ca32bd8eefa9ac97b51e251097ee76926ab14985b7cb8b977696283e0bcd420b0adea401d34c3af5531499db55be145c914160539b67de0a438de35c705131b"], "from": "0x91e5e17383c5b069033af17280a5184270b4f6cd", "reverts_with": "recipient signature error", "override": {"0x88bbadefabcd8e2bef70c85b8985b464dced4187": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000003": "0x00000000000000000000000091e5e17383c5b069033af17280a5184270b4f6cd"}}}}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: recipient signature error', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000)
- [ok] server-code: serverAddress has no code at the block
    {"code": "0xb73d3e1db1d422b3534fb48298fe317aa751e097", "is": "empty"}
    found: empty, 0 bytes
- [ok] superadmin-code: superAdminAddress has no code at the block
    {"code": "0x0be3957e303a37372927d0030ac5c2f6b3525836", "is": "empty"}
    found: empty, 0 bytes
- [ok] impl-server: the implementation's own serverAddress is unset
    {"call": "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4", "fn": "serverAddress()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] impl-nonce: the implementation's own localNonce is 0
    {"call": "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4", "fn": "localNonce()(uint256)", "is": 0}
    found: 0
- [ok] admin-withdraw: adminWithdraw requires DEFAULT_ADMIN_ROLE, not a user signature
    {"source": "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4", "file": "contracts/TantinBridge.sol", "line": 262, "has": "public onlyRole(DEFAULT_ADMIN_ROLE)"}
    found: contracts/TantinBridge.sol lines 262-262: ) public onlyRole(DEFAULT_ADMIN_ROLE) {
- [ok] admin-gated: adminSetEnv, adminAddBlacklist and adminRemoveBlacklist require ADMIN_ROLE
    {"source": "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4", "file": "contracts/TantinBridge.sol", "lines": [50, 102], "has": "external onlyRole(ADMIN_ROLE)"}
    found: contracts/TantinBridge.sol lines 50-102: function adminSetEnv( address feeAddress_, address serverAddress_, address bridgeAddress_, bytes memory signature_ ) ext
- [ok] getfee-view: getFee is a view function
    {"source": "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4", "file": "contracts/TantinBridge.sol", "lines": [246, 251], "has": "external view returns (uint256)"}
    found: contracts/TantinBridge.sol lines 246-251: function getFee( bytes32 resourceId, uint256 destinationChainId ) external view returns (uint256) { return Bridge.getFee
- [ok] init-fn: initialize is a one-shot initializer, not a deposit path
    {"source": "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4", "file": "contracts/TantinBridge.sol", "lines": [38, 41], "has": "function initialize() public initializer"}
    found: contracts/TantinBridge.sol lines 38-41: function initialize() public initializer { _grantRole(DEFAULT_ADMIN_ROLE, msg.sender); superAdminAddress = 0x0Be3957E303
