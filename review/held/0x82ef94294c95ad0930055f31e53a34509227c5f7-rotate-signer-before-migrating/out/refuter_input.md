# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Signed name actions stop for signers whose accounts take real code

Contract: SignatureController 0x82ef94294c95ad0930055f31e53a34509227c5f7
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x82ef94294c95ad0930055f31e53a34509227c5f7#code)

Why this severity: No funds lock: an owner whose account takes real code loses the relayed path but can still call the Registry directly.

What happens: This contract relays .crypto name actions with an ECDSA signature from the token's owner or approved operator. If the signer's account takes real code, recovery returns no address and the call reverts; an EIP-7702 delegation still works. The owner or operator can still act directly on the Registry.

What the team can do: Tell token owners whose accounts take real code to call the Registry directly for transfers, burns, mints and resolver changes.

Evidence:
- The [verified source](https://etherscan.io/address/0x82ef94294c95ad0930055f31e53a34509227c5f7#code) recovers the signer with ECDSA and requires the Registry to list it as the token's owner or an approved address or operator.
- The same [Registry](https://etherscan.io/address/0xd1e5b0ff1287aa9f9a268759062e4ab08b9dacbe#code) lets the owner or operator transfer, burn, mint or resolve a name by calling it directly.
- The [.crypto Registry](https://etherscan.io/address/0xd1e5b0ff1287aa9f9a268759062e4ab08b9dacbe#code) accepts this contract as a controller, so the relay can act on names.

# Sentences of What happens

- what-1: This contract relays .crypto name actions with an ECDSA signature from the token's owner or approved operator.  (checks: ecdsa, approved, owner-check, registry, controller, registry-name)
- what-2: If the signer's account takes real code, recovery returns no address and the call reverts; an EIP-7702 delegation still works.  (checks: ecdsa, precompile, approved, eip)
- what-3: The owner or operator can still act directly on the Registry.  (checks: direct-transfer, direct-burn, direct-mint, direct-resolve, owner-check)

# Other parts and their checks

- evidence-1: checks ecdsa, precompile, approved, owner-check
- evidence-2: checks direct-transfer, direct-burn, direct-mint, direct-resolve
- evidence-3: checks registry, controller, registry-name
- justification: checks ecdsa, approved, direct-transfer, eip
- action: checks ecdsa, direct-transfer, direct-burn, direct-mint, direct-resolve
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: every entry point recovers the signer from an ECDSA signature
    {"source": "0x82ef94294c95ad0930055f31e53a34509227c5f7", "file": "SignatureController.sol", "line": 1328, "has": "address signer = keccak256(abi.encodePacked(hash, address(this), nonce)).toEthSignedMessageHash().recover(signature);"}
    found: SignatureController.sol lines 1328-1328: address signer = keccak256(abi.encodePacked(hash, address(this), nonce)).toEthSignedMessageHash().recover(signature);
- [ok] precompile: ECDSA.recover calls the ecrecover precompile
    {"source": "0x82ef94294c95ad0930055f31e53a34509227c5f7", "file": "SignatureController.sol", "line": 126, "has": "return ecrecover(hash, v, r, s);"}
    found: SignatureController.sol lines 126-126: return ecrecover(hash, v, r, s);
- [ok] approved: the recovered signer must be nonzero and approved or owner in the Registry
    {"source": "0x82ef94294c95ad0930055f31e53a34509227c5f7", "file": "SignatureController.sol", "lines": [1329, 1335], "has": "signer != address(0) && _registry.isApprovedOrOwner( signer, tokenId )"}
    found: SignatureController.sol lines 1329-1335: require( signer != address(0) && _registry.isApprovedOrOwner( signer, tokenId ) );
- [ok] owner-check: the Registry counts the token owner, approved address or operator
    {"source": "0x82ef94294c95ad0930055f31e53a34509227c5f7", "file": "SignatureController.sol", "lines": [845, 849], "has": "return (spender == owner || getApproved(tokenId) == spender || isApprovedForAll(owner, spender));"}
    found: SignatureController.sol lines 845-849: function _isApprovedOrOwner(address spender, uint256 tokenId) internal view returns (bool) { require(_exists(tokenId), "
- [ok] direct-transfer: the owner or operator can transfer a token by calling the Registry directly
    {"source": "0x82ef94294c95ad0930055f31e53a34509227c5f7", "file": "SignatureController.sol", "lines": [789, 794], "has": "require(_isApprovedOrOwner(msg.sender, tokenId), \"ERC721: transfer caller is not owner nor approved\"); _transferFrom(from, to, tokenId);"}
    found: SignatureController.sol lines 789-794: function transferFrom(address from, address to, uint256 tokenId) public { //solhint-disable-next-line max-line-length re
- [ok] direct-burn: the owner or operator can burn a token by calling the Registry directly
    {"source": "0x82ef94294c95ad0930055f31e53a34509227c5f7", "file": "SignatureController.sol", "lines": [962, 966], "has": "require(_isApprovedOrOwner(msg.sender, tokenId), \"ERC721Burnable: caller is not owner nor approved\"); _burn(tokenId);"}
    found: SignatureController.sol lines 962-966: function burn(uint256 tokenId) public { //solhint-disable-next-line max-line-length require(_isApprovedOrOwner(msg.sende
- [ok] direct-mint: mintChild is callable directly by the token owner or approved operator
    {"source": "0x82ef94294c95ad0930055f31e53a34509227c5f7", "file": "SignatureController.sol", "lines": [1141, 1143], "has": "function mintChild(address to, uint256 tokenId, string calldata label) external onlyApprovedOrOwner(tokenId)"}
    found: SignatureController.sol lines 1141-1143: function mintChild(address to, uint256 tokenId, string calldata label) external onlyApprovedOrOwner(tokenId) { _mintChil
- [ok] direct-resolve: resolveTo is callable directly by the token owner or approved operator
    {"source": "0x82ef94294c95ad0930055f31e53a34509227c5f7", "file": "SignatureController.sol", "lines": [1226, 1228], "has": "function resolveTo(address to, uint256 tokenId) external onlyApprovedOrOwner(tokenId)"}
    found: SignatureController.sol lines 1226-1228: function resolveTo(address to, uint256 tokenId) external onlyApprovedOrOwner(tokenId) { _resolveTo(to, tokenId); }
- [ok] registry: the Registry this contract acts on
    {"call": "0x82ef94294c95ad0930055f31e53a34509227c5f7", "fn": "registry()(address)", "is": "0xd1e5b0ff1287aa9f9a268759062e4ab08b9dacbe"}
    found: 0xd1e5b0ff1287aa9f9a268759062e4ab08b9dacbe
- [ok] controller: the Registry lists this contract as a controller
    {"call": "0xd1e5b0ff1287aa9f9a268759062e4ab08b9dacbe", "fn": "isController(address)(bool)", "args": ["0x82ef94294c95ad0930055f31e53a34509227c5f7"], "is": true}
    found: True
- [ok] registry-name: the registry calls itself .crypto
    {"call": "0xd1e5b0ff1287aa9f9a268759062e4ab08b9dacbe", "fn": "name()(string)", "is": ".crypto"}
    found: .crypto
- [ok] no-1271: the contract has no ERC-1271 signature check
    {"selector": "0x82ef94294c95ad0930055f31e53a34509227c5f7", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no-1271-legacy: the contract has no legacy ERC-1271 signature check
    {"selector": "0x82ef94294c95ad0930055f31e53a34509227c5f7", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [skip] eip: EIP-8151 makes ecrecover return nothing for an account with real code; a 7702 delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
