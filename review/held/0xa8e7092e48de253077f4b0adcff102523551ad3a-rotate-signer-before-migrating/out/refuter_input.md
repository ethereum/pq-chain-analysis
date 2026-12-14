# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Deadly Ducks mint signers must rotate their keys before taking real code

Contract: ERC721RandomizedCollectionV2 0xa8e7092e48de253077f4b0adcff102523551ad3a
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489#code)

Why this severity: Works until a signing account takes real code; the owner can replace the mint signer, but not the upgrade's key.

What happens: Deadly Ducks mints against an ECDSA signature from its owner or a stored alternate signer the owner can replace; 19 of 3,333 minted, none revealed. A signer with real code is refused; an EIP-7702 delegation keeps working. That key also signs the proxy's upgrades, its address fixed in code.

What the team can do: Replace the alternate signer before it takes real code, and keep that key code-free: the proxy's upgrade needs its signature.

Evidence:
- [mint and mintAllow](https://etherscan.io/address/0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489#code) recover the signer with ECDSA and accept only the owner or the stored alternate signer.
- [setAltSigner](https://etherscan.io/address/0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489#code) replaces the alternate signer; only the owner, an account without code that has sent transactions, can call it.
- The alternate signer at the block is [0x1BAA…6c52](https://etherscan.io/address/0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52), an account without code, and the proxy's upgrade needs its signature.

# Sentences of What happens

- what-1: Deadly Ducks mints against an ECDSA signature from its owner or a stored alternate signer the owner can replace; 19 of 3,333 minted, none revealed.  (checks: name, recover-mint, valid-signer, alt, set-alt, minted, cap, revealed, version, mint-live)
- what-2: A signer with real code is refused; an EIP-7702 delegation keeps working.  (checks: recover-mint, zero-reverts, throws, no-1271)
- what-3: That key also signs the proxy's upgrades, its address fixed in code.  (checks: alt, upgrade-key, upgrade-const)

# Other parts and their checks

- evidence-1: checks recover-mint, recover-allow, valid-signer
- evidence-2: checks set-alt, owner, owner-code, owner-nonce
- evidence-3: checks alt, alt-code, upgrade-key
- justification: checks valid-signer, set-alt, upgrade-key, upgrade-const
- action: checks alt, set-alt, upgrade-key, upgrade-const
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"upgradeable": "yes"}

# The author's checks, as run

- [ok] proxy-code: this address is a 1,608-byte contract, the collection's proxy
    {"code": "0xa8e7092e48de253077f4b0adcff102523551ad3a", "is": "contract", "bytes": 1608}
    found: contract, 1,608 bytes
- [ok] name: the collection answers the name Deadly Ducks
    {"call": "0xa8e7092e48de253077f4b0adcff102523551ad3a", "fn": "name()(string)", "is": "Deadly Ducks"}
    found: Deadly Ducks
- [ok] recover-mint: mint recovers the signer from the signature and passes it to _checkValidSigner
    {"source": "0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489", "file": "ERC721RandomizedCollectionV2.sol", "lines": [2376, 2377], "has": "hash.recover(signature);"}
    found: ERC721RandomizedCollectionV2.sol lines 2376-2377: address signer = hash.recover(signature); _checkValidSigner(signer);
- [ok] recover-allow: mintAllow recovers the signer the same way before minting
    {"source": "0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489", "file": "ERC721RandomizedCollectionV2.sol", "lines": [2302, 2303], "has": "hash.recover(signature);"}
    found: ERC721RandomizedCollectionV2.sol lines 2302-2303: address signer = hash.recover(signature); _checkValidSigner(signer);
- [ok] valid-signer: a recovered signer counts only as the owner or the stored alternate signer
    {"source": "0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489", "file": "ERC721RandomizedCollectionV2.sol", "lines": [1974, 1978], "has": "signer == owner() || signer == alternateSignerAddress"}
    found: ERC721RandomizedCollectionV2.sol lines 1974-1978: function _checkValidSigner(address signer) internal view { require( signer == owner() || signer == alternateSignerAddres
- [ok] zero-reverts: a recovery that returns no address is an invalid signature
    {"source": "0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489", "file": "ERC721RandomizedCollectionV2.sol", "lines": [1528, 1531], "has": "return (address(0), RecoverError.InvalidSignature);"}
    found: ERC721RandomizedCollectionV2.sol lines 1528-1531: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] throws: recover reverts on that error, so the mint call reverts
    {"source": "0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489", "file": "ERC721RandomizedCollectionV2.sol", "lines": [1540, 1549], "has": "_throwError(error);"}
    found: ERC721RandomizedCollectionV2.sol lines 1540-1549: function recover( bytes32 hash, uint8 v, bytes32 r, bytes32 s ) internal pure returns (address) { (address recovered, Re
- [ok] set-alt: setAltSigner, owner only, replaces the stored alternate signer
    {"source": "0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489", "file": "ERC721RandomizedCollectionV2.sol", "lines": [1747, 1750], "has": "alternateSignerAddress = alt;"}
    found: ERC721RandomizedCollectionV2.sol lines 1747-1750: function setAltSigner(address alt) external onlyOwner { alternateSignerAddress = alt; emit AltSignerChanged(alt); }
- [ok] owner: the collection's owner at the block
    {"call": "0xa8e7092e48de253077f4b0adcff102523551ad3a", "fn": "owner()(address)", "is": "0x1445050598d6aeb9737787459daa704e78a8869e"}
    found: 0x1445050598d6aeb9737787459daa704e78a8869e
- [ok] owner-code: the owner's account holds no code at the block
    {"code": "0x1445050598d6aeb9737787459daa704e78a8869e", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner has sent four transactions, so its key is in use
    {"nonce": "0x1445050598d6aeb9737787459daa704e78a8869e", "is": 4}
    found: 4
- [ok] alt: the stored alternate signer at the block is 0x1BAA…6c52
    {"call": "0xa8e7092e48de253077f4b0adcff102523551ad3a", "fn": "alternateSignerAddress()(address)", "is": "0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52"}
    found: 0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52
- [ok] alt-code: the alternate signer's account holds no code at the block
    {"code": "0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52", "is": "empty"}
    found: empty, 0 bytes
- [ok] alt-nonce: the alternate signer has never sent a transaction, so its key is presumed live
    {"nonce": "0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52", "is": 0}
    found: 0
- [ok] minted: 19 tokens are minted at the block
    {"call": "0xa8e7092e48de253077f4b0adcff102523551ad3a", "fn": "totalMinted()(uint256)", "is": 19}
    found: 19
- [ok] cap: the supply cap is 3,333 tokens
    {"call": "0xa8e7092e48de253077f4b0adcff102523551ad3a", "fn": "maxSupply()(uint256)", "is": 3333}
    found: 3333
- [ok] revealed: the collection is not revealed, so minting still runs in sequence
    {"call": "0xa8e7092e48de253077f4b0adcff102523551ad3a", "fn": "isRevealed()(bool)", "is": false}
    found: False
- [ok] version: the owner's active signature version is 0, which a mint signature carries
    {"call": "0xa8e7092e48de253077f4b0adcff102523551ad3a", "fn": "getActiveVersion(address)(uint256)", "args": ["0x1445050598d6aeb9737787459daa704e78a8869e"], "is": 0}
    found: 0
- [ok] mint-live: a mint with version 0 passes the supply, limit and price gates and fails only at the signature
    {"call": "0xa8e7092e48de253077f4b0adcff102523551ad3a", "fn": "mint(uint256,uint256,uint256,uint256[4],bytes)", "args": [0, 0, 1, [0, 0, 1, 2], "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"], "from": "0x25b54d8fc7a9bd3c3f11a974981add1aee2611f8", "reverts_with": "ECDSA: invalid signature 'v' value"}
    found: reverted (eth_call: {'code': 3, 'message': "execution reverted: ECDSA: invalid signature 'v' value", 'data': '0x08c379a000000000000000000000000000000000000000000000000000)
- [ok] init-locked: init cannot run again, so owner and alternate signer change only through their setters
    {"call": "0xa8e7092e48de253077f4b0adcff102523551ad3a", "fn": "init(bool[2],address[3],uint256[6],string[3])", "args": [[false, false], ["0x0000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000"], [0, 0, 0, 0, 0, 0], ["", "", ""]], "from": "0x25b54d8fc7a9bd3c3f11a974981add1aee2611f8", "reverts_with": "Already has be initiated"}
    found: reverted (eth_call: {'message': 'execution reverted: Already has be initiated', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000)
- [ok] upgrade: upgradeTo writes the implementation slot, so the proxy can be upgraded
    {"source": "0xa8e7092e48de253077f4b0adcff102523551ad3a", "file": "DeadlyDucks.sol", "lines": [426, 445], "has": "StorageSlot.getAddressSlot(_IMPLEMENTATION_SLOT).value = newImplementation;"}
    found: DeadlyDucks.sol lines 426-445: function upgradeTo( address newImplementation, bytes memory data, bool forceCall, uint8 v, bytes32 r, bytes32 s ) extern
- [ok] upgrade-key: the upgrade needs a signature by the alternate signer's address, a literal in the code
    {"source": "0xa8e7092e48de253077f4b0adcff102523551ad3a", "file": "DeadlyDucks.sol", "lines": [433, 438], "has": "require(ecrecover(hash, v, r, s) == 0x1BAAd9BFa20Eb279d2E3f3e859e3ae9ddE666c52);"}
    found: DeadlyDucks.sol lines 433-438: ) external { require(msg.sender == 0x1445050598d6Aeb9737787459DaA704e78A8869e); bytes32 base = keccak256(abi.encode(addr
- [ok] upgrade-sender: the upgrade must come from the owner's address, a literal in the code
    {"source": "0xa8e7092e48de253077f4b0adcff102523551ad3a", "file": "DeadlyDucks.sol", "line": 434, "has": "require(msg.sender == 0x1445050598d6Aeb9737787459DaA704e78A8869e);"}
    found: DeadlyDucks.sol lines 434-434: require(msg.sender == 0x1445050598d6Aeb9737787459DaA704e78A8869e);
- [ok] upgrade-const: the upgrade key's address is a constant in the proxy's own runtime code
    {"bytecode": "0xa8e7092e48de253077f4b0adcff102523551ad3a", "has": "1baad9bfa20eb279d2e3f3e859e3ae9dde666c52"}
    found: present in 1,608 bytes
- [ok] no-1271: the implementation holds no final ERC-1271 selector, so a signer with real code has no other path
    {"bytecode": "0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489", "has": "1626ba7e", "absent": true}
    found: absent in 19,615 bytes
- [ok] no-1271-legacy: the implementation holds no legacy isValidSignature selector either
    {"bytecode": "0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489", "has": "20c13b0b", "absent": true}
    found: absent in 19,615 bytes
- [ok] bal: the collection holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xa8e7092e48de253077f4b0adcff102523551ad3a"], "is": 0}
    found: 0
