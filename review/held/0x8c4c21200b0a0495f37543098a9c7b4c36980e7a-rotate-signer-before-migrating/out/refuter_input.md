# The author proposes: not-affected

Not affected under the lead's 2026-12-13 ruling (#1030): a checker that tries ECDSA first and then ERC-1271 with the full signature is not affected by EIP-8151. createProxy (MoonThatCommunityLaunchFactory.sol lines 41-62) calls checkValidSignedMessage (OracleSigned.sol lines 31-40), which calls SignatureChecker.isValidSignatureNow(_oracle, signedMessageHash, messageSignature_) (OracleSigned.sol lines 98-104). SignatureChecker tries ECDSA.tryRecover first (SignatureChecker.sol lines 22-26) and then asks the oracle's code through ERC-1271 isValidSignature(hash, signature) with the full signature (lines 41-46, magic value checked at lines 44-46). A migrated oracle's ECDSA attempt fails and its account's ERC-1271 answer decides, as in PQ-13; an oracle whose new code does not answer ERC-1271 loses the path as on any PQ-13 contract, and an EIP-7702 delegation still recovers. A state-override call proves the full signature reaches ERC-1271: with ERC-1271 stub code at the oracle that accepts only a 100-byte signature, createProxy with a 100-byte signature succeeds and returns a proxy address, while a 64-byte signature reverts InvalidOracleSignature. At the block the oracle 0xDfe7... has no code, the factory is not paused or decommissioned, and a platform admin can set a new oracle with setOracle.

# The author's checks, as run

- [ok] create: createProxy is the function that creates a launch proxy
    {"source": "0x8c4c21200b0a0495f37543098a9c7b4c36980e7a", "file": "contracts/launch/MoonThatCommunityLaunchFactory.sol", "line": 41, "has": "function createProxy("}
    found: contracts/launch/MoonThatCommunityLaunchFactory.sol lines 41-41: function createProxy(
- [ok] create-sig: createProxy checks the oracle's signed message before cloning
    {"source": "0x8c4c21200b0a0495f37543098a9c7b4c36980e7a", "file": "contracts/launch/MoonThatCommunityLaunchFactory.sol", "lines": [57, 62], "has": "checkValidSignedMessage( derivedMessageHash, messageHash_, messageSignature_, messageTimestamp_ );"}
    found: contracts/launch/MoonThatCommunityLaunchFactory.sol lines 57-62: checkValidSignedMessage( derivedMessageHash, messageHash_, messageSignature_, messageTimestamp_ );
- [ok] clone: createProxy clones a new launch proxy
    {"source": "0x8c4c21200b0a0495f37543098a9c7b4c36980e7a", "file": "contracts/launch/MoonThatCommunityLaunchFactory.sol", "line": 73, "has": "proxy = Clones.clone(_singleton);"}
    found: contracts/launch/MoonThatCommunityLaunchFactory.sol lines 73-73: proxy = Clones.clone(_singleton);
- [ok] msg-check: checkValidSignedMessage validates the signature first
    {"source": "0x8c4c21200b0a0495f37543098a9c7b4c36980e7a", "file": "contracts/lib/OracleSigned.sol", "lines": [31, 40], "has": "_checkValidSignature(derivedMessageHash_, messageSignature_);"}
    found: contracts/lib/OracleSigned.sol lines 31-40: function checkValidSignedMessage( bytes32 derivedMessageHash_, bytes32 providedMessageHash_, bytes memory messageSignatu
- [ok] oracle-stored: the trusted oracle address is kept in storage
    {"source": "0x8c4c21200b0a0495f37543098a9c7b4c36980e7a", "file": "contracts/lib/OracleSigned.sol", "line": 16, "has": "address private _oracle;"}
    found: contracts/lib/OracleSigned.sol lines 16-16: address private _oracle;
- [ok] oracle-check: the signature is checked against the stored oracle with SignatureChecker
    {"source": "0x8c4c21200b0a0495f37543098a9c7b4c36980e7a", "file": "contracts/lib/OracleSigned.sol", "lines": [98, 104], "has": "SignatureChecker.isValidSignatureNow( _oracle, signedMessageHash, messageSignature_"}
    found: contracts/lib/OracleSigned.sol lines 98-104: return ( SignatureChecker.isValidSignatureNow( _oracle, signedMessageHash, messageSignature_ ) );
- [ok] revert: a failed oracle signature check reverts, so no proxy is created
    {"source": "0x8c4c21200b0a0495f37543098a9c7b4c36980e7a", "file": "contracts/lib/OracleSigned.sol", "lines": [111, 113], "has": "if (!_isValidSignature(messageHash_, messageSignature_)) { revert InvalidOracleSignature(); }"}
    found: contracts/lib/OracleSigned.sol lines 111-113: if (!_isValidSignature(messageHash_, messageSignature_)) { revert InvalidOracleSignature(); }
- [ok] sigcheck-ecdsa: SignatureChecker tries ECDSA recovery first
    {"source": "0x8c4c21200b0a0495f37543098a9c7b4c36980e7a", "file": "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol", "lines": [22, 26], "has": "(address recovered, ECDSA.RecoverError error, ) = ECDSA.tryRecover(hash, signature);"}
    found: @openzeppelin/contracts/utils/cryptography/SignatureChecker.sol lines 22-26: function isValidSignatureNow(address signer, bytes32 hash, bytes memory signature) internal view returns (bool) { (addre
- [ok] sigcheck-1271: after ECDSA it asks the signer through ERC-1271 with the full signature
    {"source": "0x8c4c21200b0a0495f37543098a9c7b4c36980e7a", "file": "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol", "lines": [41, 46], "has": "abi.encodeCall(IERC1271.isValidSignature, (hash, signature))"}
    found: @openzeppelin/contracts/utils/cryptography/SignatureChecker.sol lines 41-46: (bool success, bytes memory result) = signer.staticcall( abi.encodeCall(IERC1271.isValidSignature, (hash, signature)) );
- [ok] sigcheck-magic: the ERC-1271 answer must be the magic selector
    {"source": "0x8c4c21200b0a0495f37543098a9c7b4c36980e7a", "file": "@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol", "lines": [44, 46], "has": "abi.decode(result, (bytes32)) == bytes32(IERC1271.isValidSignature.selector)"}
    found: @openzeppelin/contracts/utils/cryptography/SignatureChecker.sol lines 44-46: return (success && result.length >= 32 && abi.decode(result, (bytes32)) == bytes32(IERC1271.isValidSignature.selector));
- [ok] ecdsa-recover: the recovery calls ecrecover directly with all gas
    {"source": "0x8c4c21200b0a0495f37543098a9c7b4c36980e7a", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 142, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 142-142: address signer = ecrecover(hash, v, r, s);
- [ok] ecdsa-zero: a zero recovery, what EIP-8151 returns for real code, is an error
    {"source": "0x8c4c21200b0a0495f37543098a9c7b4c36980e7a", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [142, 145], "has": "if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0)); }"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 142-145: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] oracle-write: _setOracle writes the stored oracle address
    {"source": "0x8c4c21200b0a0495f37543098a9c7b4c36980e7a", "file": "contracts/lib/OracleSigned.sol", "line": 60, "has": "_oracle = newOracle_;"}
    found: contracts/lib/OracleSigned.sol lines 60-60: _oracle = newOracle_;
- [ok] set-oracle: a platform admin replaces the oracle with setOracle
    {"source": "0x8c4c21200b0a0495f37543098a9c7b4c36980e7a", "file": "contracts/launch/MoonThatCommunityLaunchFactory.sol", "lines": [111, 113], "has": "function setOracle(address oracle_) external onlyPlatformAdmin { _setOracle(oracle_); }"}
    found: contracts/launch/MoonThatCommunityLaunchFactory.sol lines 111-113: function setOracle(address oracle_) external onlyPlatformAdmin { _setOracle(oracle_); }
- [ok] only-platform: onlyPlatformAdmin checks the PLATFORM_ADMIN_ROLE
    {"source": "0x8c4c21200b0a0495f37543098a9c7b4c36980e7a", "file": "contracts/lib/AuthorityModel.sol", "lines": [26, 29], "has": "_checkRole(PLATFORM_ADMIN_ROLE);"}
    found: contracts/lib/AuthorityModel.sol lines 26-29: modifier onlyPlatformAdmin() { _checkRole(PLATFORM_ADMIN_ROLE); _; }
- [skip] eip8151: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
- [ok] oracle: the oracle set at the block
    {"call": "0x8c4c21200b0a0495f37543098a9c7b4c36980e7a", "fn": "oracle()(address)", "is": "0xdfe71f2ed588e0e585081f7f1a858e2d106cef98"}
    found: 0xdfe71f2ed588e0e585081f7f1a858e2d106cef98
- [ok] oracle-code: the oracle account has no code at the block
    {"code": "0xdfe71f2ed588e0e585081f7f1a858e2d106cef98", "is": "empty"}
    found: empty, 0 bytes
- [ok] oracle-nonce: the oracle has never sent a transaction
    {"nonce": "0xdfe71f2ed588e0e585081f7f1a858e2d106cef98", "is": 0}
    found: 0
- [ok] paused: the factory is not paused at the block
    {"call": "0x8c4c21200b0a0495f37543098a9c7b4c36980e7a", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] decommissioned: the factory is not decommissioned at the block
    {"call": "0x8c4c21200b0a0495f37543098a9c7b4c36980e7a", "fn": "isDecommissioned()(bool)", "is": false}
    found: False
- [ok] factory-nonce: the factory has created 15 launch proxies
    {"nonce": "0x8c4c21200b0a0495f37543098a9c7b4c36980e7a", "is": 16}
    found: 16
- [ok] admin: the default admin at the block
    {"call": "0x8c4c21200b0a0495f37543098a9c7b4c36980e7a", "fn": "defaultAdmin()(address)", "is": "0x5a5f5f188d6ad8e7868923100eb95c2122841434"}
    found: 0x5a5f5f188d6ad8e7868923100eb95c2122841434
- [ok] owner: owner() returns the same default admin
    {"call": "0x8c4c21200b0a0495f37543098a9c7b4c36980e7a", "fn": "owner()(address)", "is": "0x5a5f5f188d6ad8e7868923100eb95c2122841434"}
    found: 0x5a5f5f188d6ad8e7868923100eb95c2122841434
- [ok] admin-code: the default admin is a contract at the block
    {"code": "0x5a5f5f188d6ad8e7868923100eb95c2122841434", "is": "contract"}
    found: contract, 171 bytes
- [ok] default-role: the default admin holds DEFAULT_ADMIN_ROLE
    {"call": "0x8c4c21200b0a0495f37543098a9c7b4c36980e7a", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x5a5f5f188d6ad8e7868923100eb95c2122841434"], "is": true}
    found: True
- [ok] grant-role: the default admin can grant itself PLATFORM_ADMIN_ROLE at the block
    {"call": "0x8c4c21200b0a0495f37543098a9c7b4c36980e7a", "fn": "grantRole(bytes32,address)()", "args": ["0x5246556c0ab216b5b325ad7c539bfbd1a07c768773cdf810fecd3c3375c27407", "0x5a5f5f188d6ad8e7868923100eb95c2122841434"], "from": "0x5a5f5f188d6ad8e7868923100eb95c2122841434", "is": ""}
    found: 
- [ok] setoracle-direct: setOracle from the default admin reverts until it grants itself the platform-admin role
    {"call": "0x8c4c21200b0a0495f37543098a9c7b4c36980e7a", "fn": "setOracle(address)()", "args": ["0x000000000000000000000000000000000000dead"], "from": "0x5a5f5f188d6ad8e7868923100eb95c2122841434", "reverts_with": "0xe2517d3f"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xe2517d3f0000000000000000000000005a5f5f188d6ad8e7868923100eb95c21228414345246556c0ab216b5b325ad)
- [ok] erc1271-full-sig: with ERC-1271 stub code at the oracle that accepts only a 100-byte signature, createProxy with a 100-byte signature succeeds: the full signature reaches ERC-1271
    {"call": "0x8c4c21200b0a0495f37543098a9c7b4c36980e7a", "data": "0x116dda4e00000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000006afd0f878c152b0680a688138035888a5afec33796e4b0293d9cf3eee25f0db177e4de86000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000014100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000142000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000064abababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababab00000000000000000000000000000000000000000000000000000000", "from": "0x0000000000000000000000000000000000001234", "override": {"0xdfe71f2ed588e0e585081f7f1a858e2d106cef98": {"code": "0x608060405234801561000f575f5ffd5b5060043610610029575f3560e01c80631626ba7e1461002d575b5f5ffd5b61004760048036038101906100429190610126565b61005d565b60405161005491906101bd565b60405180910390f35b5f6064838390500361007857631626ba7e60e01b9050610083565b63ffffffff60e01b90505b9392505050565b5f5ffd5b5f5ffd5b5f819050919050565b6100a481610092565b81146100ae575f5ffd5b50565b5f813590506100bf8161009b565b92915050565b5f5ffd5b5f5ffd5b5f5ffd5b5f5f83601f8401126100e6576100e56100c5565b5b8235905067ffffffffffffffff811115610103576101026100c9565b5b60208301915083600182028301111561011f5761011e6100cd565b5b9250929050565b5f5f5f6040848603121561013d5761013c61008a565b5b5f61014a868287016100b1565b935050602084013567ffffffffffffffff81111561016b5761016a61008e565b5b610177868287016100d1565b92509250509250925092565b5f7fffffffff0000000000000000000000000000000000000000000000000000000082169050919050565b6101b781610183565b82525050565b5f6020820190506101d05f8301846101ae565b9291505056fea2646970667358221220d648882dd2d25617ef216983bd2c8f5847b6824774380538be0eee691549cf6d64736f6c634300081b0033"}}, "is": "0x000000000000000000000000a06f1111284487e92d778b84e7d679d4fcd1e10b"}
    found: 0x000000000000000000000000a06f1111284487e92d778b84e7d679d4fcd1e10b
- [ok] erc1271-short-sig: the same call with a 64-byte signature reverts: the ERC-1271 call gets the signature bytes themselves
    {"call": "0x8c4c21200b0a0495f37543098a9c7b4c36980e7a", "data": "0x116dda4e00000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000006afd0f878c152b0680a688138035888a5afec33796e4b0293d9cf3eee25f0db177e4de86000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000014100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000142000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040abababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababab", "from": "0x0000000000000000000000000000000000001234", "override": {"0xdfe71f2ed588e0e585081f7f1a858e2d106cef98": {"code": "0x608060405234801561000f575f5ffd5b5060043610610029575f3560e01c80631626ba7e1461002d575b5f5ffd5b61004760048036038101906100429190610126565b61005d565b60405161005491906101bd565b60405180910390f35b5f6064838390500361007857631626ba7e60e01b9050610083565b63ffffffff60e01b90505b9392505050565b5f5ffd5b5f5ffd5b5f819050919050565b6100a481610092565b81146100ae575f5ffd5b50565b5f813590506100bf8161009b565b92915050565b5f5ffd5b5f5ffd5b5f5ffd5b5f5f83601f8401126100e6576100e56100c5565b5b8235905067ffffffffffffffff811115610103576101026100c9565b5b60208301915083600182028301111561011f5761011e6100cd565b5b9250929050565b5f5f5f6040848603121561013d5761013c61008a565b5b5f61014a868287016100b1565b935050602084013567ffffffffffffffff81111561016b5761016a61008e565b5b610177868287016100d1565b92509250509250925092565b5f7fffffffff0000000000000000000000000000000000000000000000000000000082169050919050565b6101b781610183565b82525050565b5f6020820190506101d05f8301846101ae565b9291505056fea2646970667358221220d648882dd2d25617ef216983bd2c8f5847b6824774380538be0eee691549cf6d64736f6c634300081b0033"}}, "reverts_with": "0x2f58c7cd"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x2f58c7cd'})
