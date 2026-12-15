# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
FlashMillionaire NFT approval key must rotate before moving to real code

Contract: FlashMillionaireRegistry 0xa5725d976cd13af882bc4e7f415b70f9eab079c4
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x1a008c38ce995af954b32c57a6482d672a2eb93a#code)

Why this severity: Nothing breaks unless the approval key moves to real code; the admin can replace that key first.

What happens: This NFT contract mints a token, or changes its link, only with an ECDSA signature from a stored approval key. If that key's account takes real code, new signatures stop counting; an EIP-7702 delegation keeps working. The admin, the same address as the key, can set a new approval key.

What the team can do: Set a new approval key with setApprovalAddress before moving the current key's account to real code.

Evidence:
- [checkSignatureMatch](https://etherscan.io/address/0x1a008c38ce995af954b32c57a6482d672a2eb93a#code) recovers the signer with ecrecover and requires it to equal the stored approval address.
- [setApprovalAddress](https://etherscan.io/address/0x1a008c38ce995af954b32c57a6482d672a2eb93a#code) lets the admin replace the approval address.

# Sentences of What happens

- what-1: This NFT contract mints a token, or changes its link, only with an ECDSA signature from a stored approval key.  (checks: ecdsa, recover, issue)
- what-2: If that key's account takes real code, new signatures stop counting; an EIP-7702 delegation keeps working.  (checks: ecdsa, recover)
- what-3: The admin, the same address as the key, can set a new approval key.  (checks: setter, onlyadmin, admin, approval)

# Other parts and their checks

- evidence-1: checks ecdsa, recover
- evidence-2: checks setter, onlyadmin, admin
- justification: checks ecdsa, setter, admin
- action: checks setter, admin, approval
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: the recovered signer must equal the stored approval address
    {"source": "0x1a008c38ce995af954b32c57a6482d672a2eb93a", "file": "contracts/FlashMillionaireRegistry.sol", "line": 207, "has": "recoverSigner(hash, signature) == approvalAddress,"}
    found: contracts/FlashMillionaireRegistry.sol lines 207-207: recoverSigner(hash, signature) == approvalAddress,
- [ok] recover: the signer is recovered with ecrecover
    {"source": "0x1a008c38ce995af954b32c57a6482d672a2eb93a", "file": "contracts/FlashMillionaireRegistry.sol", "line": 250, "has": "return ecrecover(_uriHash, v, r, s);"}
    found: contracts/FlashMillionaireRegistry.sol lines 250-250: return ecrecover(_uriHash, v, r, s);
- [ok] issue: issueToken mints the token after the signature check
    {"source": "0x1a008c38ce995af954b32c57a6482d672a2eb93a", "file": "contracts/FlashMillionaireRegistry.sol", "lines": [151, 162], "has": "_mint(msg.sender, millionaireId);"}
    found: contracts/FlashMillionaireRegistry.sol lines 151-162: function issueToken( string memory uri, bytes memory signature, uint256 millionaireId ) external { // Checking whether t
- [ok] setter: setApprovalAddress replaces the approval address, admin only
    {"source": "0x1a008c38ce995af954b32c57a6482d672a2eb93a", "file": "contracts/FlashMillionaireRegistry.sol", "lines": [279, 281], "has": "approvalAddress = newApprovalAddress;"}
    found: contracts/FlashMillionaireRegistry.sol lines 279-281: function setApprovalAddress(address newApprovalAddress) external onlyAdmin { approvalAddress = newApprovalAddress; }
- [ok] onlyadmin: onlyAdmin requires the caller to be the stored admin
    {"source": "0x1a008c38ce995af954b32c57a6482d672a2eb93a", "file": "contracts/FlashMillionaireRegistry.sol", "line": 339, "has": "require(msg.sender == admin,"}
    found: contracts/FlashMillionaireRegistry.sol lines 339-339: require(msg.sender == admin, "Only Admin can call this function.");
- [ok] admin: the contract's admin at the block
    {"call": "0xa5725d976cd13af882bc4e7f415b70f9eab079c4", "fn": "admin()(address)", "is": "0x0f2459046323955ea7a72d9460271dee59ef5e54"}
    found: 0x0f2459046323955ea7a72d9460271dee59ef5e54
- [ok] approval: the approval key at the block is the same address as the admin
    {"call": "0xa5725d976cd13af882bc4e7f415b70f9eab079c4", "fn": "approvalAddress()(address)", "is": "0x0f2459046323955ea7a72d9460271dee59ef5e54"}
    found: 0x0f2459046323955ea7a72d9460271dee59ef5e54
- [ok] keycode: the key's account has no code at the block
    {"code": "0x0f2459046323955ea7a72d9460271dee59ef5e54", "is": "empty"}
    found: empty, 0 bytes
- [ok] keynonce: the key's account has sent transactions
    {"nonce": "0x0f2459046323955ea7a72d9460271dee59ef5e54", "is": 13}
    found: 13
