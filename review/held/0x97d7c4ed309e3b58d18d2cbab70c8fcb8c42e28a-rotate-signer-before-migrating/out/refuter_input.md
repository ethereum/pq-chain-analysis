# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Offchain resolver refuses a signer whose account takes real code

Contract: OffchainResolver 0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a#code)

Why this severity: Nothing breaks unless a stored signer's account takes real code; the owner Safe can replace that signer first.

What happens: This ENS resolver, set to the development environment, sends lookups to its gateway URL and accepts answers only when ECDSA recovers a signer in its stored set. If a stored signer's account takes real code, its answers fail until the owner replaces it; an EIP-7702 delegation keeps working.

What the team can do: Replace any stored signer with setSigners and removeSigner before that signer's account takes real code.

Evidence:
- [resolveWithProof](https://etherscan.io/address/0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a#code) recovers the gateway signature with ECDSA and reverts unless it is a stored signer.
- [setSigners and removeSigner](https://etherscan.io/address/0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a#code) let the owner, a 3-of-5 Safe, replace a signer.
- The stored signer [0xd0e0…2115](https://etherscan.io/address/0xd0e06f86f772262f957f5c89bdaff419461d2115) is listed at the block and holds no code.

# Sentences of What happens

- what-1: This ENS resolver, set to the development environment, sends lookups to its gateway URL and accepts answers only when ECDSA recovers a signer in its stored set.  (checks: ens-src, env, env-src, lookup-src, callback-src, recover-src, require-signer, ecrecover-src)
- what-2: If a stored signer's account takes real code, its answers fail until the owner replaces it; an EIP-7702 delegation keeps working.  (checks: ecrecover-src, zero-revert, require-signer, setsigners-src, removesigner-src, onlyowner-src, owner, owner-threshold, owner-owners, set-by-owner, signer-listed, signer-eoa)

# Other parts and their checks

- evidence-1: checks callback-src, recover-src, require-signer, ecrecover-src, zero-revert
- evidence-2: checks setsigners-src, removesigner-src, onlyowner-src, owner, owner-threshold, owner-owners, set-by-owner
- evidence-3: checks signer-listed, signer-eoa, signer-added
- justification: checks recover-src, require-signer, ecrecover-src, zero-revert, setsigners-src, removesigner-src, owner, owner-threshold, owner-owners, set-by-owner
- action: checks setsigners-src, removesigner-src, onlyowner-src, owner, owner-threshold, owner-owners, set-by-owner, set-by-other
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ens-src: the contract describes itself as an ENS resolver that directs queries to a CCIP read gateway
    {"source": "0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a", "file": "contracts/OffChainResolver.sol", "line": 17, "has": "Implements an ENS resolver that directs all queries to a CCIP read gateway."}
    found: contracts/OffChainResolver.sol lines 17-17: * Implements an ENS resolver that directs all queries to a CCIP read gateway.
- [ok] lookup-src: resolve reverts with OffchainLookup, sending clients to the stored url and naming resolveWithProof as the callback
    {"source": "0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a", "file": "contracts/OffChainResolver.sol", "lines": [81, 92], "has": "revert OffchainLookup("}
    found: contracts/OffChainResolver.sol lines 81-92: function resolve(bytes calldata name, bytes calldata data) external override view returns(bytes memory) { bytes memory c
- [ok] callback-src: resolveWithProof obtains the signer and result from SignatureVerifier.verify
    {"source": "0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a", "file": "contracts/OffChainResolver.sol", "line": 98, "has": "(address signer, bytes memory result) = SignatureVerifier.verify(extraData, response);"}
    found: contracts/OffChainResolver.sol lines 98-98: (address signer, bytes memory result) = SignatureVerifier.verify(extraData, response);
- [ok] require-signer: resolveWithProof requires the recovered signer to be in the stored signers mapping
    {"source": "0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a", "file": "contracts/OffChainResolver.sol", "lines": [99, 101], "has": "require( signers[signer], \"SignatureVerifier: Invalid sigature\");"}
    found: contracts/OffChainResolver.sol lines 99-101: require( signers[signer], "SignatureVerifier: Invalid sigature");
- [ok] recover-src: the gateway response signature is recovered with OpenZeppelin ECDSA over a hash bound to this address, expiry, request and result
    {"source": "0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a", "file": "contracts/SignatureVerifier.sol", "line": 27, "has": "address signer = ECDSA.recover(makeSignatureHash(address(this), expires, request, result), sig);"}
    found: contracts/SignatureVerifier.sol lines 27-27: address signer = ECDSA.recover(makeSignatureHash(address(this), expires, request, result), sig);
- [ok] ecrecover-src: recovery uses the ecrecover precompile and a zero result is treated as an invalid signature
    {"source": "0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [142, 145], "has": "address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0)); }"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 142-145: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] zero-revert: an invalid or zero recovery reverts, so resolveWithProof returns nothing for it
    {"source": "0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 167, "has": "revert ECDSAInvalidSignature();"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 167-167: revert ECDSAInvalidSignature();
- [ok] setsigners-src: setSigners adds signer addresses and only the owner can call it
    {"source": "0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a", "file": "contracts/OffChainResolver.sol", "lines": [128, 133], "has": "function setSigners(address[] calldata _signers) external onlyOwner {"}
    found: contracts/OffChainResolver.sol lines 128-133: function setSigners(address[] calldata _signers) external onlyOwner { for(uint i = 0; i < _signers.length; i++) { signer
- [ok] removesigner-src: removeSigner unmarks a signer and only the owner can call it
    {"source": "0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a", "file": "contracts/OffChainResolver.sol", "lines": [140, 143], "has": "function removeSigner(address _signer) external onlyOwner {"}
    found: contracts/OffChainResolver.sol lines 140-143: function removeSigner(address _signer) external onlyOwner { signers[_signer] = false; emit RemovedSigner(_signer); }
- [ok] onlyowner-src: onlyOwner compares the caller with owner() and reverts for any other account
    {"source": "0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a", "file": "@openzeppelin/contracts/access/Ownable.sol", "lines": [63, 66], "has": "if (owner() != _msgSender()) { revert OwnableUnauthorizedAccount(_msgSender()); }"}
    found: @openzeppelin/contracts/access/Ownable.sol lines 63-66: function _checkOwner() internal view virtual { if (owner() != _msgSender()) { revert OwnableUnauthorizedAccount(_msgSend
- [ok] env-src: the source defines ENV 1 as development
    {"source": "0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a", "file": "contracts/OffChainResolver.sol", "lines": [31, 32], "has": "The environment of the resolver. 0 for production - 1 for development."}
    found: contracts/OffChainResolver.sol lines 31-32: * The environment of the resolver. 0 for production - 1 for development. Others might be identified in the future. */
- [ok] owner: the owner that can call setSigners and removeSigner
    {"call": "0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a", "fn": "owner()(address)", "is": "0xdcc34c0da55cef7aed38bb749ad97dac12a9936c"}
    found: 0xdcc34c0da55cef7aed38bb749ad97dac12a9936c
- [ok] owner-threshold: the owner is a Safe that needs 3 of its owners' signatures
    {"call": "0xdcc34c0da55cef7aed38bb749ad97dac12a9936c", "fn": "getThreshold()(uint256)", "is": 3}
    found: 3
- [ok] owner-owners: the owner Safe has five owner keys
    {"call": "0xdcc34c0da55cef7aed38bb749ad97dac12a9936c", "fn": "getOwners()(address[])", "is": ["0xa13EFDd0d500cB9DA8140842cf624f1D5e273E10", "0xB9e7de28c2e6C8F3C29Fc0e061485A34C5864614", "0x5a655820821bf7af7B23566b34ce0CcBd9c9a37f", "0x74C19105f358BAb85f8E9FDA9202A1326A714d89", "0xFE972D3976F7cc5ba1C9b471D48362B82C6c5fDd"]}
    found: ('0xa13efdd0d500cb9da8140842cf624f1d5e273e10', '0xb9e7de28c2e6c8f3c29fc0e061485a34c5864614', '0x5a655820821bf7af7b23566b34ce0ccbd9c9a37f', '0x74c19105f358bab85f8e9fda9202a1326a714d89', '0xfe972d3976f7
- [ok] owner-nonce: the owner Safe has executed 14 transactions
    {"call": "0xdcc34c0da55cef7aed38bb749ad97dac12a9936c", "fn": "nonce()(uint256)", "is": 14}
    found: 14
- [ok] owner-version: the owner is a Safe version 1.3.0
    {"call": "0xdcc34c0da55cef7aed38bb749ad97dac12a9936c", "fn": "VERSION()(string)", "is": "1.3.0"}
    found: 1.3.0
- [ok] set-by-owner: setSigners simulated from the owner passes, so the owner can add a signer
    {"call": "0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a", "data": "0xa377266200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d0e06f86f772262f957f5c89bdaff419461d2115", "from": "0xdcc34c0da55cef7aed38bb749ad97dac12a9936c", "is": "0x"}
    found: 0x
- [ok] set-by-other: the same setSigners call reverts OwnableUnauthorizedAccount for a non-owner
    {"call": "0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a", "data": "0xa377266200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d0e06f86f772262f957f5c89bdaff419461d2115", "from": "0x0000000000000000000000000000000000000001", "reverts_with": "0x118cdaa7"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x118cdaa70000000000000000000000000000000000000000000000000000000000000001'})
- [ok] signer-listed: 0xd0e06f86f772262f957f5c89bdaff419461d2115 is in the stored signer set at the block
    {"call": "0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a", "fn": "signers(address)(bool)", "args": ["0xd0e06f86f772262f957f5c89bdaff419461d2115"], "is": true}
    found: True
- [ok] signer-eoa: that signer account holds no code at the block
    {"code": "0xd0e06f86f772262f957f5c89bdaff419461d2115", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-nonce: the signer account has sent no transaction; it signs answers off chain
    {"nonce": "0xd0e06f86f772262f957f5c89bdaff419461d2115", "is": 0}
    found: 0
- [ok] signer-added: NewSigners at block 19,061,951 added 0xd0e06f86f772262f957f5c89bdaff419461d2115
    {"logs": "0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a", "topic": "0xab0b9cc3a46b568cb08d985497cde8ab7e18892d01f58db7dc7f0d2af859b2d7", "from": 19061951, "to": 19061951, "has": "d0e06f86f772262f957f5c89bdaff419461d2115"}
    found: 1 logs in blocks 19,061,951 to 19,061,951, the last in block 19,061,951
- [ok] deploy-signers: NewSigners at deployment, block 19,061,708, names 0x2748bdb378aae458f322d17e0a0851c921d466e3
    {"logs": "0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a", "topic": "0xab0b9cc3a46b568cb08d985497cde8ab7e18892d01f58db7dc7f0d2af859b2d7", "from": 19061708, "to": 19061708, "has": "2748bdb378aae458f322d17e0a0851c921d466e3"}
    found: 1 logs in blocks 19,061,708 to 19,061,708, the last in block 19,061,708
- [ok] signer-removed: RemovedSigner at block 19,061,952 removes 0x2748bdb378aae458f322d17e0a0851c921d466e3
    {"logs": "0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a", "topic": "0xb0073c14ccc2332b5b461c0d2fb94366f38d3954a82745e74827aa0811c9f981", "from": 19061952, "to": 19061952, "has": "2748bdb378aae458f322d17e0a0851c921d466e3"}
    found: 1 logs in blocks 19,061,952 to 19,061,952, the last in block 19,061,952
- [ok] owner-transfer: OwnershipTransferred at block 19,325,970 moves the owner to the Safe 0xdcc34c0da55cef7aed38bb749ad97dac12a9936c
    {"logs": "0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a", "topic": "0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0", "from": 19325970, "to": 19325970, "has": "dcc34c0da55cef7aed38bb749ad97dac12a9936c"}
    found: 1 logs in blocks 19,325,970 to 19,325,970, the last in block 19,325,970
- [ok] no-1271: the runtime code has no ERC-1271 isValidSignature selector
    {"bytecode": "0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a", "has": "1626ba7e", "absent": true}
    found: absent in 4,387 bytes
- [ok] no-1271-legacy: the runtime code has no legacy ERC-1271 selector
    {"bytecode": "0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a", "has": "20c13b0b", "absent": true}
    found: absent in 4,387 bytes
- [ok] env: the resolver is set to the development environment
    {"call": "0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a", "fn": "ENV()(uint256)", "is": 1}
    found: 1
- [ok] eth-balance: the resolver holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a"], "is": 0}
    found: 0
- [ok] code-here: this address runs the deployed contract code itself, not a proxy
    {"code": "0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a", "is": "contract", "bytes": 4387}
    found: contract, 4,387 bytes
- [ok] impl-slot: the EIP-1967 implementation slot is empty, so this is not a proxy
    {"storage": "0x97d7c4ed309e3b58d18d2cbab70c8fcb8c42e28a", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
