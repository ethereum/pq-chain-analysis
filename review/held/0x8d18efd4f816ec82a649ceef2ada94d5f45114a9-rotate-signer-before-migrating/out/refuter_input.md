# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Collection loses its upgrades if the alternate signer takes real code

Contract: ERC721RandomizedCollectionV2 0x8d18efd4f816ec82a649ceef2ada94d5f45114a9
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489#code)

Why this severity: Breaks only if the alternate signer's account takes real code; the owner can replace it for mints but not for upgrades.

What happens: Mints need an ECDSA signature from the owner or a stored alternate signer the owner can replace; a signer with real code is refused, an EIP-7702 delegation still signs. All 2,556 tokens are minted, so minting reverts today. The same key also signs the proxy's upgrades, where nothing can replace it.

What the team can do: Keep the alternate signer's account free of real code: the proxy's upgrade needs its signature and nothing can replace it.

Evidence:
- [mint and mintAllow](https://etherscan.io/address/0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489#code) accept only the owner or the stored alternate signer, recovered with ECDSA.
- [setAltSigner](https://etherscan.io/address/0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489#code) replaces the alternate signer; only the owner 0xa2eB…11b3, an account without code, can call it.
- All 2,556 tokens are minted. [The proxy](https://etherscan.io/address/0x8d18efd4f816ec82a649ceef2ada94d5f45114a9#code) needs the same signer's signature to upgrade and cannot replace it.

# Sentences of What happens

- what-1: Mints need an ECDSA signature from the owner or a stored alternate signer the owner can replace; a signer with real code is refused, an EIP-7702 delegation still signs.  (checks: recover-mint, recover-allow, valid-signer, setter, owner-transfer, zero-reverts, throw-error)
- what-2: All 2,556 tokens are minted, so minting reverts today.  (checks: minted, supply, mint-closed, mintallow-closed, revealed, init-once, cap-set, lock-guard, lock-reverts)
- what-3: The same key also signs the proxy's upgrades, where nothing can replace it.  (checks: upgrade-fn, upgrade-key, upgrade-sender, upgrade-writes, impl-slot)

# Other parts and their checks

- evidence-1: checks recover-mint, recover-allow, valid-signer
- evidence-2: checks setter, owner, owner-code, owner-nonce, owner-can-set, only-owner-reverts, only-owner
- evidence-3: checks minted, supply, upgrade-fn, upgrade-key
- justification: checks setter, owner-transfer, upgrade-key, zero-reverts
- action: checks upgrade-key, upgrade-sender, alt-code, alt, alt-nonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"upgradeable": "yes"}

# The author's checks, as run

- [ok] recover-mint: mint recovers the signer with ECDSA and checks it against the owner or the alternate signer
    {"source": "0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489", "file": "ERC721RandomizedCollectionV2.sol", "lines": [2376, 2377], "has": "address signer = hash.recover(signature); _checkValidSigner(signer);"}
    found: ERC721RandomizedCollectionV2.sol lines 2376-2377: address signer = hash.recover(signature); _checkValidSigner(signer);
- [ok] recover-allow: mintAllow recovers the signer with ECDSA and checks it the same way
    {"source": "0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489", "file": "ERC721RandomizedCollectionV2.sol", "lines": [2302, 2303], "has": "address signer = hash.recover(signature); _checkValidSigner(signer);"}
    found: ERC721RandomizedCollectionV2.sol lines 2302-2303: address signer = hash.recover(signature); _checkValidSigner(signer);
- [ok] valid-signer: only the owner or the stored alternate signer is accepted
    {"source": "0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489", "file": "ERC721RandomizedCollectionV2.sol", "lines": [1974, 1978], "has": "signer == owner() || signer == alternateSignerAddress"}
    found: ERC721RandomizedCollectionV2.sol lines 1974-1978: function _checkValidSigner(address signer) internal view { require( signer == owner() || signer == alternateSignerAddres
- [ok] zero-reverts: a recovery that returns no address is an error
    {"source": "0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489", "file": "ERC721RandomizedCollectionV2.sol", "lines": [1528, 1530], "has": "if (signer == address(0)) {"}
    found: ERC721RandomizedCollectionV2.sol lines 1528-1530: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] throw-error: that error reverts the call, so a signer the precompile skips cannot mint
    {"source": "0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489", "file": "ERC721RandomizedCollectionV2.sol", "line": 1368, "has": "revert(\"ECDSA: invalid signature\");"}
    found: ERC721RandomizedCollectionV2.sol lines 1368-1368: revert("ECDSA: invalid signature");
- [ok] setter: setAltSigner, callable by the owner only, replaces the stored alternate signer
    {"source": "0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489", "file": "ERC721RandomizedCollectionV2.sol", "lines": [1747, 1748], "has": "function setAltSigner(address alt) external onlyOwner {"}
    found: ERC721RandomizedCollectionV2.sol lines 1747-1748: function setAltSigner(address alt) external onlyOwner { alternateSignerAddress = alt;
- [ok] owner-transfer: the owner's own key can be replaced too, by the owner
    {"source": "0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489", "file": "ERC721RandomizedCollectionV2.sol", "line": 358, "has": "function transferOwnership(address newOwner) public virtual onlyOwner {"}
    found: ERC721RandomizedCollectionV2.sol lines 358-358: function transferOwnership(address newOwner) public virtual onlyOwner {
- [ok] only-owner: onlyOwner compares the caller with owner()
    {"source": "0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489", "file": "ERC721RandomizedCollectionV2.sol", "line": 339, "has": "require(owner() == _msgSender(), \"Ownable: caller is not the owner\");"}
    found: ERC721RandomizedCollectionV2.sol lines 339-339: require(owner() == _msgSender(), "Ownable: caller is not the owner");
- [ok] owner: the owner at the block
    {"call": "0x8d18efd4f816ec82a649ceef2ada94d5f45114a9", "fn": "owner()(address)", "is": "0xa2ebc24f7b49e9feeba0716a9a4b0b0b402411b3"}
    found: 0xa2ebc24f7b49e9feeba0716a9a4b0b0b402411b3
- [ok] owner-code: the owner's account has no code, so it can sign and send
    {"code": "0xa2ebc24f7b49e9feeba0716a9a4b0b0b402411b3", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner has sent at least 321 transactions
    {"nonce": "0xa2ebc24f7b49e9feeba0716a9a4b0b0b402411b3", "min": 321}
    found: 321
- [ok] owner-can-set: a setAltSigner call sent by the owner succeeds
    {"call": "0x8d18efd4f816ec82a649ceef2ada94d5f45114a9", "data": "0x17b0ba720000000000000000000000000000000000000000000000000000000000000002", "from": "0xa2ebc24f7b49e9feeba0716a9a4b0b0b402411b3", "is": "0x"}
    found: 0x
- [ok] only-owner-reverts: a caller that is not the owner cannot replace the alternate signer
    {"call": "0x8d18efd4f816ec82a649ceef2ada94d5f45114a9", "data": "0x17b0ba720000000000000000000000000000000000000000000000000000000000000002", "from": "0x0000000000000000000000000000000000000003", "reverts_with": "Ownable: caller is not the owner"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Ownable: caller is not the owner', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000)
- [ok] alt: the alternate signer at the block
    {"call": "0x8d18efd4f816ec82a649ceef2ada94d5f45114a9", "fn": "alternateSignerAddress()(address)", "is": "0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52"}
    found: 0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52
- [ok] alt-code: the alternate signer's account has no code
    {"code": "0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52", "is": "empty"}
    found: empty, 0 bytes
- [ok] alt-nonce: the alternate signer has sent no transaction: presumed live
    {"nonce": "0x1baad9bfa20eb279d2e3f3e859e3ae9dde666c52", "is": 0}
    found: 0
- [ok] minted: every token the collection can hold has been minted
    {"call": "0x8d18efd4f816ec82a649ceef2ada94d5f45114a9", "fn": "totalMinted()(uint256)", "is": 2556}
    found: 2556
- [ok] supply: the cap is 2,556 tokens
    {"call": "0x8d18efd4f816ec82a649ceef2ada94d5f45114a9", "fn": "maxSupply()(uint256)", "is": 2556}
    found: 2556
- [ok] revealed: the collection is revealed
    {"call": "0x8d18efd4f816ec82a649ceef2ada94d5f45114a9", "fn": "isRevealed()(bool)", "is": true}
    found: True
- [ok] mint-closed: a mint of one token reverts at the supply check
    {"call": "0x8d18efd4f816ec82a649ceef2ada94d5f45114a9", "fn": "mint(uint256,uint256,uint256,uint256[4],bytes)", "args": [0, 1, 1, [0, 0, 0, 0], "0x"], "reverts_with": "Over token supply limit"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Over token supply limit', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000)
- [ok] mintallow-closed: an allow-list mint of one token reverts at the supply check
    {"call": "0x8d18efd4f816ec82a649ceef2ada94d5f45114a9", "fn": "mintAllow(address,uint256,uint256,uint256,uint256,uint256,bytes)", "args": ["0x0000000000000000000000000000000000000001", 0, 0, 0, 1, 1, "0x"], "reverts_with": "Over token supply limit"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Over token supply limit', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000)
- [ok] init-once: init refuses a second call, so the cap is set only once
    {"source": "0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489", "file": "ERC721RandomizedCollectionV2.sol", "line": 2130, "has": "require(!hasInit, \"Already has be initiated\");"}
    found: ERC721RandomizedCollectionV2.sol lines 2130-2130: require(!hasInit, "Already has be initiated");
- [ok] cap-set: the cap is set in init
    {"source": "0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489", "file": "ERC721RandomizedCollectionV2.sol", "line": 2142, "has": "maxSupply = uints[3];"}
    found: ERC721RandomizedCollectionV2.sol lines 2142-2142: maxSupply = uints[3];
- [ok] lock-guard: the only other write of the cap runs before the reveal only
    {"source": "0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489", "file": "ERC721RandomizedCollectionV2.sol", "line": 2187, "has": "require(!_notSequentialMint, \"The token URI has already been set\");"}
    found: ERC721RandomizedCollectionV2.sol lines 2187-2187: require(!_notSequentialMint, "The token URI has already been set");
- [ok] lock-reverts: the reveal call cannot run again, even from the owner
    {"call": "0x8d18efd4f816ec82a649ceef2ada94d5f45114a9", "fn": "lockTokenURI(string,bool)", "args": ["x", false], "reverts_with": "The token URI has already been set", "from": "0xa2ebc24f7b49e9feeba0716a9a4b0b0b402411b3"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: The token URI has already been set', 'data': '0x08c379a000000000000000000000000000000000000000000000000000)
- [ok] upgrade-fn: the proxy has its own upgrade function
    {"selector": "0x8d18efd4f816ec82a649ceef2ada94d5f45114a9", "fn": "upgradeTo(address,bytes,bool,uint8,bytes32,bytes32)"}
    found: 0x2909643d present
- [ok] upgrade-sender: an upgrade must be sent by the owner's account
    {"source": "0x8d18efd4f816ec82a649ceef2ada94d5f45114a9", "file": "PugzNotDrugzEpilogue.sol", "line": 510, "has": "require(msg.sender == 0xa2eBc24F7B49E9Feeba0716a9a4B0B0B402411b3);"}
    found: PugzNotDrugzEpilogue.sol lines 510-510: require(msg.sender == 0xa2eBc24F7B49E9Feeba0716a9a4B0B0B402411b3);
- [ok] upgrade-key: an upgrade also needs a signature by the alternate signer, a key fixed in the proxy's code
    {"source": "0x8d18efd4f816ec82a649ceef2ada94d5f45114a9", "file": "PugzNotDrugzEpilogue.sol", "line": 514, "has": "require(ecrecover(hash, v, r, s) == 0x1BAAd9BFa20Eb279d2E3f3e859e3ae9ddE666c52);"}
    found: PugzNotDrugzEpilogue.sol lines 514-514: require(ecrecover(hash, v, r, s) == 0x1BAAd9BFa20Eb279d2E3f3e859e3ae9ddE666c52);
- [ok] upgrade-writes: upgradeTo is what replaces the implementation
    {"source": "0x8d18efd4f816ec82a649ceef2ada94d5f45114a9", "file": "PugzNotDrugzEpilogue.sol", "line": 516, "has": "StorageSlot.getAddressSlot(_IMPLEMENTATION_SLOT).value = newImplementation;"}
    found: PugzNotDrugzEpilogue.sol lines 516-516: StorageSlot.getAddressSlot(_IMPLEMENTATION_SLOT).value = newImplementation;
- [ok] impl-slot: the proxy runs the implementation's code
    {"storage": "0x8d18efd4f816ec82a649ceef2ada94d5f45114a9", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489"}
    found: 0x0000000000000000000000003191c486a8caa79d1be3e694ef84e3c7c9c9d489
- [ok] no-1271: the implementation holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489", "has": "1626ba7e", "absent": true}
    found: absent in 19,615 bytes
- [ok] no-1271-legacy: no legacy isValidSignature selector either
    {"bytecode": "0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489", "has": "20c13b0b", "absent": true}
    found: absent in 19,615 bytes
- [ok] seller-sig: the resale path checks the seller's own signature, not the stored signer
    {"source": "0x3191c486a8caa79d1be3e694ef84e3c7c9c9d489", "file": "ERC721RandomizedCollectionV2.sol", "line": 2004, "has": "hash.recover(signature) == seller,"}
    found: ERC721RandomizedCollectionV2.sol lines 2004-2004: hash.recover(signature) == seller,
- [ok] eth-balance: the address holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x8d18efd4f816ec82a649ceef2ada94d5f45114a9"], "is": "0"}
    found: 0
