# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Native router swaps fail once its fee signer's account takes real code

Contract: NativeRouter 0x9139872806ce414f4a563c07f7edeab984a9db75
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x95d90e8e8a05f4125e84018b685e95484fab8152#code)

Why this severity: Swaps stop when the fee signer's account takes real code; the owner can replace that signer first.

What happens: Native router swaps require a widget-fee signature recovered by ECDSA to its stored fee signer. The owner can replace the signer with setWidgetFeeSigner; the owner account has no code and has sent transactions. If the signer's account takes real code, recovery fails and swaps revert until replaced.

What the team can do: Call setWidgetFeeSigner to replace the fee signer with a key whose account has no code before that signer's account takes real code.

Evidence:
- [verifyWidgetFeeSignature](https://etherscan.io/address/0x95d90e8e8a05f4125e84018b685e95484fab8152#code) requires the stored signer and recovers with ECDSA; both swap functions require it.
- [setWidgetFeeSigner](https://etherscan.io/address/0x95d90e8e8a05f4125e84018b685e95484fab8152#code) is owner-only and replaces the signer; the owner account has no code and has sent transactions.
- [The proxy](https://etherscan.io/address/0x9139872806ce414f4a563c07f7edeab984a9db75#code) is initialized and runs NativeRouter; the stored fee signer account holds no code at the block.

# Sentences of What happens

- what-1: Native router swaps require a widget-fee signature recovered by ECDSA to its stored fee signer.  (checks: wfs-cmp, wfs-rec, single-check, input-check, ecdsa, signer)
- what-2: The owner can replace the signer with setWidgetFeeSigner; the owner account has no code and has sent transactions.  (checks: set-fn, set-write, only-owner, owner, owner-code, owner-nonce)
- what-3: If the signer's account takes real code, recovery fails and swaps revert until replaced.  (checks: ecdsa, ecdsa-throw, ecdsa-recover, single-check, input-check, signer-code, set-fn, only-owner, owner, owner-nonce)

# Other parts and their checks

- evidence-1: checks wfs-cmp, wfs-rec, single-check, input-check, ecdsa
- evidence-2: checks set-fn, set-write, only-owner, owner, owner-code, owner-nonce
- evidence-3: checks code-proxy, impl-slot, signer, signer-code, owner
- justification: checks wfs-cmp, wfs-rec, single-check, input-check, ecdsa, ecdsa-throw, set-fn, only-owner, owner, owner-code, owner-nonce, signer, signer-code
- action: checks set-fn, set-write, only-owner, owner, owner-code, owner-nonce, wfs-cmp, wfs-rec, single-check, input-check, ecdsa, ecdsa-throw, signer, signer-code
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] wfs-cmp: the widget-fee signer in the call must equal the stored widgetFeeSigner
    {"source": "0x95d90e8e8a05f4125e84018b685e95484fab8152", "file": "contracts/NativeRouter.sol", "line": 237, "has": "require(widgetFeeData.signer == widgetFeeSigner, \"Signer is invalid\");"}
    found: contracts/NativeRouter.sol lines 237-237: require(widgetFeeData.signer == widgetFeeSigner, "Signer is invalid");
- [ok] wfs-rec: the signature is recovered with ECDSA and must recover to that signer
    {"source": "0x95d90e8e8a05f4125e84018b685e95484fab8152", "file": "contracts/NativeRouter.sol", "lines": [240, 241], "has": "address recoveredSigner = ECDSAUpgradeable.recover(digest, signature); return widgetFeeData.signer == recoveredSigner;"}
    found: contracts/NativeRouter.sol lines 240-241: address recoveredSigner = ECDSAUpgradeable.recover(digest, signature); return widgetFeeData.signer == recoveredSigner;
- [ok] single-check: exactInputSingle requires a valid widget-fee signature
    {"source": "0x95d90e8e8a05f4125e84018b685e95484fab8152", "file": "contracts/NativeRouter.sol", "lines": [82, 85], "has": "verifyWidgetFeeSignature(params.widgetFee, params.widgetFeeSignature), \"widget fee signature is invalid\""}
    found: contracts/NativeRouter.sol lines 82-85: require( verifyWidgetFeeSignature(params.widgetFee, params.widgetFeeSignature), "widget fee signature is invalid" );
- [ok] input-check: exactInput requires a valid widget-fee signature
    {"source": "0x95d90e8e8a05f4125e84018b685e95484fab8152", "file": "contracts/NativeRouter.sol", "lines": [130, 133], "has": "verifyWidgetFeeSignature(params.widgetFee, params.widgetFeeSignature), \"widget fee signature is invalid\""}
    found: contracts/NativeRouter.sol lines 130-133: require( verifyWidgetFeeSignature(params.widgetFee, params.widgetFeeSignature), "widget fee signature is invalid" );
- [ok] ecdsa: recovery calls ecrecover and treats an empty recovery as invalid
    {"source": "0x95d90e8e8a05f4125e84018b685e95484fab8152", "file": "@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol", "lines": [152, 155], "has": "address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }"}
    found: @openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol lines 152-155: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] ecdsa-throw: an invalid recovery reverts with ECDSA: invalid signature
    {"source": "0x95d90e8e8a05f4125e84018b685e95484fab8152", "file": "@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol", "line": 27, "has": "revert(\"ECDSA: invalid signature\");"}
    found: @openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol lines 27-27: revert("ECDSA: invalid signature");
- [ok] ecdsa-recover: recover calls tryRecover and then throws the recovery error
    {"source": "0x95d90e8e8a05f4125e84018b685e95484fab8152", "file": "@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol", "lines": [88, 92], "has": "(address recovered, RecoverError error) = tryRecover(hash, signature); _throwError(error); return recovered;"}
    found: @openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol lines 88-92: function recover(bytes32 hash, bytes memory signature) internal pure returns (address) { (address recovered, RecoverErro
- [ok] set-fn: setWidgetFeeSigner replaces the stored signer and is restricted to the owner
    {"source": "0x95d90e8e8a05f4125e84018b685e95484fab8152", "file": "contracts/NativeRouter.sol", "line": 189, "has": "function setWidgetFeeSigner(address _widgetFeeSigner) public onlyOwner {"}
    found: contracts/NativeRouter.sol lines 189-189: function setWidgetFeeSigner(address _widgetFeeSigner) public onlyOwner {
- [ok] set-write: setWidgetFeeSigner writes the stored widgetFeeSigner
    {"source": "0x95d90e8e8a05f4125e84018b685e95484fab8152", "file": "contracts/NativeRouter.sol", "line": 194, "has": "widgetFeeSigner = _widgetFeeSigner;"}
    found: contracts/NativeRouter.sol lines 194-194: widgetFeeSigner = _widgetFeeSigner;
- [ok] only-owner: onlyOwner requires the caller to be owner()
    {"source": "0x95d90e8e8a05f4125e84018b685e95484fab8152", "file": "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol", "lines": [55, 56], "has": "require(owner() == _msgSender(), \"Ownable: caller is not the owner\");"}
    found: @openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol lines 55-56: function _checkOwner() internal view virtual { require(owner() == _msgSender(), "Ownable: caller is not the owner");
- [ok] signer: the stored widgetFeeSigner is set at the block
    {"call": "0x9139872806ce414f4a563c07f7edeab984a9db75", "fn": "widgetFeeSigner()(address)", "is": "0xB863aD417c08A4aB95220C9d1833Eac7a9B50592"}
    found: 0xb863ad417c08a4ab95220c9d1833eac7a9b50592
- [ok] signer-code: the stored signer account holds no code at the block
    {"code": "0xb863ad417c08a4ab95220c9d1833eac7a9b50592", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner: owner() is a live non-zero account at the block
    {"call": "0x9139872806ce414f4a563c07f7edeab984a9db75", "fn": "owner()(address)", "is": "0x3765a689117961ac38a7257234c59dac55d29e72"}
    found: 0x3765a689117961ac38a7257234c59dac55d29e72
- [ok] owner-code: the owner account holds no code at the block
    {"code": "0x3765a689117961ac38a7257234c59dac55d29e72", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner account has sent transactions, so it is a live key
    {"nonce": "0x3765a689117961ac38a7257234c59dac55d29e72", "min": 1}
    found: 13
- [ok] code-proxy: this address holds the 680-byte proxy code
    {"code": "0x9139872806ce414f4a563c07f7edeab984a9db75", "is": "contract", "bytes": 680}
    found: contract, 680 bytes
- [ok] impl-slot: the EIP-1967 implementation slot points to NativeRouter
    {"storage": "0x9139872806ce414f4a563c07f7edeab984a9db75", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000095d90e8e8a05f4125e84018b685e95484fab8152"}
    found: 0x00000000000000000000000095d90e8e8a05f4125e84018b685e95484fab8152
- [ok] getimpl: getImplementation() returns the NativeRouter implementation
    {"call": "0x9139872806ce414f4a563c07f7edeab984a9db75", "fn": "getImplementation()(address)", "is": "0x95d90e8e8a05f4125e84018b685e95484fab8152"}
    found: 0x95d90e8e8a05f4125e84018b685e95484fab8152
- [ok] impl-code: the implementation holds the 15,339-byte NativeRouter code
    {"code": "0x95d90e8e8a05f4125e84018b685e95484fab8152", "is": "contract", "bytes": 15339}
    found: contract, 15,339 bytes
- [ok] factory: factory is set, so the proxy is initialized
    {"call": "0x9139872806ce414f4a563c07f7edeab984a9db75", "fn": "factory()(address)", "is": "0x227843EcF024ff13D3D986c226200285C2A9C468"}
    found: 0x227843ecf024ff13d3d986c226200285c2a9c468
- [ok] weth: WETH9 is set, so the proxy is initialized
    {"call": "0x9139872806ce414f4a563c07f7edeab984a9db75", "fn": "WETH9()(address)", "is": "0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2"}
    found: 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2
- [ok] no-1271: the implementation runtime code has no ERC-1271 selector
    {"bytecode": "0x95d90e8e8a05f4125e84018b685e95484fab8152", "has": "1626ba7e", "absent": true}
    found: absent in 15,339 bytes
