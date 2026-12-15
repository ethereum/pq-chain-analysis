# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
AlbaCodeStore upload signers must rotate their keys before moving to real code

Contract: AlbaCodeStore 0x2945789507265d2b08319b3e4aa87a1c71d96645
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2945789507265d2b08319b3e4aa87a1c71d96645#code)

Why this severity: Dormant and uninitialized; nothing breaks unless a signer's account takes real code, and its key can be replaced first.

What happens: The signed upload path is dormant: this uninitialized implementation has no upload signers. Anyone can initialize it, become manager and set upload signers. Uploads need a signer's ECDSA signature; a signer whose account takes real code is refused until replaced; EIP-7702 delegations still work.

What the team can do: Initialize it with a manager you control and replace any upload signer's key with changeSigners before that signer takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x2945789507265d2b08319b3e4aa87a1c71d96645#code) checks uploads with ECDSA against the upload signers set, and changeSigners replaces the set.
- The initializer slot is 0 and [initialize](https://etherscan.io/address/0x2945789507265d2b08319b3e4aa87a1c71d96645#code) succeeds from any address, granting manager and admin roles.
- The EIP-1967 proxy [0xa596abad907afd1424c83bfb4475e9aa4bce3d24](https://etherscan.io/address/0xa596abad907afd1424c83bfb4475e9aa4bce3d24#code) runs this code and holds the initialized state; it is the address in use.

# Sentences of What happens

- what-1: The signed upload path is dormant: this uninitialized implementation has no upload signers.  (checks: impl-slot2, impl-signers-empty, impl-contentstore, proxy-impl, upload-path, validate-sig, ecdsa-recover)
- what-2: Anyone can initialize it, become manager and set upload signers.  (checks: impl-init-open, impl-slot2, init-grants-roles, change-signers-guard, change-signers-add)
- what-3: Uploads need a signer's ECDSA signature; a signer whose account takes real code is refused until replaced; EIP-7702 delegations still work.  (checks: upload-path, validate-sig, ecdsa-recover, ecdsa-revert, ecdsa-throw, change-signers-guard, change-signers-add)

# Other parts and their checks

- evidence-1: checks upload-path, validate-sig, ecdsa-recover, change-signers-guard, change-signers-add
- evidence-2: checks impl-slot2, impl-init-open, init-grants-roles
- evidence-3: checks proxy-impl, proxy-slot2, proxy-contentstore, proxy-manager
- justification: checks impl-slot2, impl-signers-empty, impl-init-open, ecdsa-recover, ecdsa-revert, change-signers-guard, change-signers-add
- action: checks impl-init-open, init-grants-roles, change-signers-guard, change-signers-add
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] impl-code: this address holds the 17,506-byte AlbaCodeStore implementation code
    {"code": "0x2945789507265d2b08319b3e4aa87a1c71d96645", "is": "contract", "bytes": 17506}
    found: contract, 17,506 bytes
- [ok] impl-not-proxy: the EIP-1967 implementation slot at this address is zero, so it is not a proxy
    {"storage": "0x2945789507265d2b08319b3e4aa87a1c71d96645", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] impl-slot2: the initializer flag in slot 2 is zero, so initialize has not run here
    {"storage": "0x2945789507265d2b08319b3e4aa87a1c71d96645", "slot": "0x2", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] impl-no-admin: no account holds the default admin role at this address
    {"call": "0x2945789507265d2b08319b3e4aa87a1c71d96645", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000"], "is": 0}
    found: 0
- [ok] impl-no-manager: no account holds the manager role at this address
    {"call": "0x2945789507265d2b08319b3e4aa87a1c71d96645", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08"], "is": 0}
    found: 0
- [ok] impl-signers-empty: the upload signer set array in slot 3 is empty at this address
    {"storage": "0x2945789507265d2b08319b3e4aa87a1c71d96645", "slot": "0x3", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] impl-contentstore: contentStore is zero, so initialize has not run here
    {"call": "0x2945789507265d2b08319b3e4aa87a1c71d96645", "fn": "contentStore()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] impl-eth: this address holds 0 ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x2945789507265d2b08319b3e4aa87a1c71d96645"], "is": 0}
    found: 0
- [ok] impl-init-open: initialize(address,address,address) succeeds from an arbitrary address at the block
    {"call": "0x2945789507265d2b08319b3e4aa87a1c71d96645", "data": "0xc0c53b8b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000dead", "from": "0x000000000000000000000000000000000000dead", "is": "0x"}
    found: 0x
- [ok] proxy-impl: the EIP-1967 proxy 0xa596abad907afd1424c83bfb4475e9aa4bce3d24 has this address as its implementation
    {"storage": "0xa596abad907afd1424c83bfb4475e9aa4bce3d24", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x2945789507265d2b08319b3e4aa87a1c71d96645"}
    found: 0x0000000000000000000000002945789507265d2b08319b3e4aa87a1c71d96645
- [ok] proxy-slot2: the proxy's initializer flag is 1, so its state is initialized
    {"storage": "0xa596abad907afd1424c83bfb4475e9aa4bce3d24", "slot": "0x2", "is": 1}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] proxy-contentstore: the proxy's contentStore is set
    {"call": "0xa596abad907afd1424c83bfb4475e9aa4bce3d24", "fn": "contentStore()(address)", "is": "0xc6806fd75745bb5f5b32ada19963898155f9db91"}
    found: 0xc6806fd75745bb5f5b32ada19963898155f9db91
- [ok] proxy-manager: an account holds the manager role in the proxy's state
    {"call": "0xa596abad907afd1424c83bfb4475e9aa4bce3d24", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08", 0], "is": "0x86efa9310e6f91bf2e97d7bdf29b0378eb173dff"}
    found: 0x86efa9310e6f91bf2e97d7bdf29b0378eb173dff
- [ok] proxy-init-reverts: the same initialize call on the proxy reverts as already initialized
    {"call": "0xa596abad907afd1424c83bfb4475e9aa4bce3d24", "data": "0xc0c53b8b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000dead", "from": "0x000000000000000000000000000000000000dead", "reverts_with": "Initializable: contract is already initialized"}
    found: reverted (eth_call: {'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002e49)
- [ok] init-grants-roles: initialize grants the default admin and manager roles to its manager argument
    {"source": "0x2945789507265d2b08319b3e4aa87a1c71d96645", "file": "src/storage/AlbaCodeStore.sol", "lines": [66, 67], "has": "_setupRole(DEFAULT_ADMIN_ROLE, manager); _setupRole(MANAGER_ROLE, manager);"}
    found: src/storage/AlbaCodeStore.sol lines 66-67: _setupRole(DEFAULT_ADMIN_ROLE, manager); _setupRole(MANAGER_ROLE, manager);
- [ok] change-signers-guard: changeSigners is callable only with the manager role
    {"source": "0x2945789507265d2b08319b3e4aa87a1c71d96645", "file": "src/storage/AlbaCodeStore.sol", "lines": [189, 192], "has": "external onlyRole(MANAGER_ROLE)"}
    found: src/storage/AlbaCodeStore.sol lines 189-192: function changeSigners( address[] calldata delSigners, address[] calldata addSigners ) external onlyRole(MANAGER_ROLE) {
- [ok] change-signers-add: changeSigners adds addresses to the upload signers set
    {"source": "0x2945789507265d2b08319b3e4aa87a1c71d96645", "file": "src/storage/AlbaCodeStore.sol", "lines": [193, 198], "has": "uploadSigners.add(addSigners[idx]);"}
    found: src/storage/AlbaCodeStore.sol lines 193-198: for (uint256 idx; idx < delSigners.length; ++idx) { uploadSigners.remove(delSigners[idx]); } for (uint256 idx; idx < add
- [ok] upload-path: the public upload functions check the uploader's signature
    {"source": "0x2945789507265d2b08319b3e4aa87a1c71d96645", "file": "src/storage/AlbaCodeStore.sol", "lines": [117, 146], "has": "validateUploadSignature(uuid, signature);"}
    found: src/storage/AlbaCodeStore.sol lines 117-146: function addCollectionScript( bytes16 uuid, bytes calldata script, uint256 wrappedBufferSize, bytes calldata signature )
- [ok] validate-sig: validateUploadSignature checks the uploader's signature against uploadSigners
    {"source": "0x2945789507265d2b08319b3e4aa87a1c71d96645", "file": "src/storage/AlbaCodeStore.sol", "lines": [148, 151], "has": "uploadSigners.requireValidSignature(message, signature);"}
    found: src/storage/AlbaCodeStore.sol lines 148-151: function validateUploadSignature(bytes16 uuid, bytes calldata signature) internal view { bytes32 message = ECDSA.toEthSi
- [ok] upload-writes: the upload functions create collection files and record buffer sizes
    {"source": "0x2945789507265d2b08319b3e4aa87a1c71d96645", "file": "src/storage/AlbaCodeStore.sol", "lines": [117, 146], "has": "collectionFileStore.createFile(uuid.toHexString(), checksums);"}
    found: src/storage/AlbaCodeStore.sol lines 117-146: function addCollectionScript( bytes16 uuid, bytes calldata script, uint256 wrappedBufferSize, bytes calldata signature )
- [ok] ecdsa-recover: the recovered ECDSA signer must be in the upload signers set
    {"source": "0x2945789507265d2b08319b3e4aa87a1c71d96645", "file": "lib/ethier/contracts/crypto/SignatureChecker.sol", "line": 78, "has": "return signers.contains(ECDSA.recover(message, signature));"}
    found: lib/ethier/contracts/crypto/SignatureChecker.sol lines 78-78: return signers.contains(ECDSA.recover(message, signature));
- [ok] ecdsa-revert: ecrecover returning the zero address is treated as an invalid signature
    {"source": "0x2945789507265d2b08319b3e4aa87a1c71d96645", "file": "lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol", "lines": [152, 155], "has": "if (signer == address(0))"}
    found: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol lines 152-155: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] ecdsa-throw: an invalid signature reverts the call
    {"source": "0x2945789507265d2b08319b3e4aa87a1c71d96645", "file": "lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol", "line": 27, "has": "revert(\"ECDSA: invalid signature\");"}
    found: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol lines 27-27: revert("ECDSA: invalid signature");
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x2945789507265d2b08319b3e4aa87a1c71d96645", "has": "1626ba7e", "absent": true}
    found: absent in 17,506 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0x2945789507265d2b08319b3e4aa87a1c71d96645", "has": "20c13b0b", "absent": true}
    found: absent in 17,506 bytes
