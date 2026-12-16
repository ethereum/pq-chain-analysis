# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Engram minting stops if its signer's account takes real code

Contract: Engram 0x8520f3c6aa3e19e87245fd251aa63b7bb8436a5a
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xae91d99b99ea686897676c6fe10b15f73e848f8f#code)

Why this severity: Nothing breaks unless the stored signer moves its account to real code, and the owner can replace the key first.

What happens: Engram mints soulbound tokens; minting or claiming a username needs a stored key's signature. It is unpaused with five tokens minted, and its owner can replace the key. If the key's account takes real code, recovery fails and both calls revert until rotated; an EIP-7702 delegation keeps working.

What the team can do: Replace the stored signature verifier key with setSignatureVerifier before the signer's account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0xae91d99b99ea686897676c6fe10b15f73e848f8f#code) checks mint and claimUsername with ECDSA, comparing the recovered address with the stored signature verifier.
- [setSignatureVerifier](https://etherscan.io/address/0xae91d99b99ea686897676c6fe10b15f73e848f8f#code) replaces the stored key and is restricted to the [owner](https://etherscan.io/address/0xee14107e368df062d2111f7e819a61646359d2f0#code).
- The contract is unpaused with five tokens minted, and the stored signer [0xa172...a779](https://etherscan.io/address/0xa17271ea81c8362cbf5061aa86106fb747eca779) has no code.

# Sentences of What happens

- what-1: Engram mints soulbound tokens; minting or claiming a username needs a stored key's signature.  (checks: soulbound-transfer, soulbound-safe, soulbound-safe-data, mint-token, ecdsa, mint, claim, signer, verifier-slot)
- what-2: It is unpaused with five tokens minted, and its owner can replace the key.  (checks: paused, tokens, setter, owner, owner-code, owner-nonce)
- what-3: If the key's account takes real code, recovery fails and both calls revert until rotated; an EIP-7702 delegation keeps working.  (checks: ecdsa, zero, throw, signer-code, setter)

# Other parts and their checks

- evidence-1: checks ecdsa, mint, claim, verifier-slot
- evidence-2: checks setter, owner
- evidence-3: checks paused, tokens, signer, signer-code
- justification: checks ecdsa, signer-code, setter, owner
- action: checks setter, owner, owner-code, owner-nonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: hasValidSignature recovers with ECDSA and compares with the stored signatureVerifier
    {"source": "0xae91d99b99ea686897676c6fe10b15f73e848f8f", "file": "contracts/Engram.sol", "lines": [35, 40], "has": "if(messageHash.recover(_signature) != signatureVerifier) revert UnrecognizableHash();"}
    found: contracts/Engram.sol lines 35-40: modifier hasValidSignature(bytes memory _signature, bytes memory message) { bytes32 messageHash = ECDSAUpgradeable.toEth
- [ok] mint: mint requires a signature over the caller's address
    {"source": "0xae91d99b99ea686897676c6fe10b15f73e848f8f", "file": "contracts/Engram.sol", "lines": [43, 46], "has": "hasValidSignature(_signature, abi.encodePacked(msg.sender))"}
    found: contracts/Engram.sol lines 43-46: function mint(bytes memory _signature, bytes memory _encryptedEncryptedPrivateIdentifier, string memory _username) publi
- [ok] mint-token: mint creates an ERC-721 token for the caller
    {"source": "0xae91d99b99ea686897676c6fe10b15f73e848f8f", "file": "contracts/Engram.sol", "line": 57, "has": "_mint(msg.sender, tokenCount);"}
    found: contracts/Engram.sol lines 57-57: _mint(msg.sender, tokenCount);
- [ok] soulbound-transfer: transferFrom always reverts with TokenTransferDisabled
    {"source": "0xae91d99b99ea686897676c6fe10b15f73e848f8f", "file": "contracts/ERC721NonTransferrableUpgradeable.sol", "lines": [14, 20], "has": "revert TokenTransferDisabled();"}
    found: contracts/ERC721NonTransferrableUpgradeable.sol lines 14-20: function transferFrom( address from, address to, uint256 tokenId ) public virtual override { revert TokenTransferDisable
- [ok] soulbound-safe: safeTransferFrom always reverts with TokenTransferDisabled
    {"source": "0xae91d99b99ea686897676c6fe10b15f73e848f8f", "file": "contracts/ERC721NonTransferrableUpgradeable.sol", "lines": [25, 31], "has": "revert TokenTransferDisabled();"}
    found: contracts/ERC721NonTransferrableUpgradeable.sol lines 25-31: function safeTransferFrom( address from, address to, uint256 tokenId ) public virtual override { revert TokenTransferDis
- [ok] soulbound-safe-data: safeTransferFrom with data always reverts with TokenTransferDisabled
    {"source": "0xae91d99b99ea686897676c6fe10b15f73e848f8f", "file": "contracts/ERC721NonTransferrableUpgradeable.sol", "lines": [33, 40], "has": "revert TokenTransferDisabled();"}
    found: contracts/ERC721NonTransferrableUpgradeable.sol lines 33-40: function safeTransferFrom( address from, address to, uint256 id, bytes calldata data ) public virtual override { revert 
- [ok] claim: claimUsername requires a signature over the caller, token and username
    {"source": "0xae91d99b99ea686897676c6fe10b15f73e848f8f", "file": "contracts/Engram.sol", "lines": [62, 65], "has": "hasValidSignature(_signature, abi.encodePacked(msg.sender, _tokenId, _username))"}
    found: contracts/Engram.sol lines 62-65: function claimUsername(bytes memory _signature, uint256 _tokenId, string memory _username) public whenNotPaused hasValid
- [ok] setter: setSignatureVerifier replaces the stored key and only the owner can call it
    {"source": "0xae91d99b99ea686897676c6fe10b15f73e848f8f", "file": "contracts/Engram.sol", "lines": [84, 89], "has": "function setSignatureVerifier(address _signatureVerifier) external onlyOwner"}
    found: contracts/Engram.sol lines 84-89: function setSignatureVerifier(address _signatureVerifier) external onlyOwner { signatureVerifier = _signatureVerifier; }
- [ok] upgrade: the owner can also upgrade the implementation
    {"source": "0xae91d99b99ea686897676c6fe10b15f73e848f8f", "file": "contracts/Engram.sol", "line": 99, "has": "function _authorizeUpgrade(address) internal override onlyOwner {}"}
    found: contracts/Engram.sol lines 99-99: function _authorizeUpgrade(address) internal override onlyOwner {}
- [ok] zero: a zero ecrecover result is treated as an invalid signature
    {"source": "0xae91d99b99ea686897676c6fe10b15f73e848f8f", "file": "@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol", "lines": [157, 160], "has": "if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }"}
    found: @openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol lines 157-160: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] throw: recover reverts when tryRecover reports an error
    {"source": "0xae91d99b99ea686897676c6fe10b15f73e848f8f", "file": "@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol", "lines": [90, 94], "has": "_throwError(error);"}
    found: @openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol lines 90-94: function recover(bytes32 hash, bytes memory signature) internal pure returns (address) { (address recovered, RecoverErro
- [ok] owner: the owner at the block is 0xee14107e368df062d2111f7e819a61646359d2f0
    {"call": "0x8520f3c6aa3e19e87245fd251aa63b7bb8436a5a", "fn": "owner()(address)", "is": "0xee14107e368df062d2111f7e819a61646359d2f0"}
    found: 0xee14107e368df062d2111f7e819a61646359d2f0
- [ok] owner-code: the owner account has no code at the block
    {"code": "0xee14107e368df062d2111f7e819a61646359d2f0", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner has sent transactions and is a live key at the block
    {"nonce": "0xee14107e368df062d2111f7e819a61646359d2f0", "min": 1}
    found: 13
- [ok] paused: the contract is not paused at the block
    {"call": "0x8520f3c6aa3e19e87245fd251aa63b7bb8436a5a", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] tokens: tokenCount is 5, so five tokens have been minted
    {"storage": "0x8520f3c6aa3e19e87245fd251aa63b7bb8436a5a", "slot": "0x103", "is": "0x5"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000005
- [ok] signer: the stored signatureVerifier is 0xa17271ea81c8362cbf5061aa86106fb747eca779
    {"storage": "0x8520f3c6aa3e19e87245fd251aa63b7bb8436a5a", "slot": "0x102", "is": "0x000000000000000000000000a17271ea81c8362cbf5061aa86106fb747eca779"}
    found: 0x000000000000000000000000a17271ea81c8362cbf5061aa86106fb747eca779
- [ok] verifier-slot: replacing slot 258 with a fresh signer lets its signature mint; the same call reverts UnrecognizableHash without it
    {"call": "0x8520f3c6aa3e19e87245fd251aa63b7bb8436a5a", "fn": "mint(bytes,bytes,string)()", "args": ["0xb6a29ea281e5a1d968c9864d342c219913fd25250a7b855a478d7b70a0162c2f11c33b531b0c57f2c2ffb445e9b4d06ad9ef7240bd88c848c3961da2d666d7e11c", "0x", ""], "from": "0x70997970c51812dc3a010c7d01b50e0d17dc79c8", "override": {"0x8520f3c6aa3e19e87245fd251aa63b7bb8436a5a": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000102": "0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8"}}}, "is": "0x"}
    found: 
- [ok] signer-code: the stored signer account has no code at the block
    {"code": "0xa17271ea81c8362cbf5061aa86106fb747eca779", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-nonce: the stored signer has sent no transaction
    {"nonce": "0xa17271ea81c8362cbf5061aa86106fb747eca779", "is": 0}
    found: 0
- [ok] initialized: the proxy is already initialized and in use
    {"call": "0x8520f3c6aa3e19e87245fd251aa63b7bb8436a5a", "fn": "initialize()", "reverts_with": "Initializable: contract is already initialized"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Initializable: contract is already initialized', 'data': '0x08c379a000000000000000000000000000000000000000)
