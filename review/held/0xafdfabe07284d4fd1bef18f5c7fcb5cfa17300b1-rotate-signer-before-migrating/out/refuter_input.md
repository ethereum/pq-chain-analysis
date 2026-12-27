# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
QUTIE pack mint signer key must be replaced before it moves to real code

Contract: QUTIEPacks 0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1#code)

Why this severity: Signed mints and pack opening break only if the signer key moves to real code; the owner can replace it.

What happens: This pack NFT accepts its signed mint, and opens packs, only with a backend signature that must recover to one stored signer key. If that key's account takes real code, both are refused until the owner sets a new key; an EIP-7702 delegation keeps working. Minting is closed today and no pack exists.

What the team can do: Set a new signer with updateSigner before moving the owner and signer account to real code.

Evidence:
- [mintPack and revealPackOpening](https://etherscan.io/address/0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1#code) recover the signature with ECDSA and require it to equal signerAddress.
- [updateSigner](https://etherscan.io/address/0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1#code) lets the owner replace the key; the owner and the signer are the same account without code.
- At the block the [contract](https://etherscan.io/address/0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1#code) is in its closed phase with no pack minted; the owner can open it with setMintPhase.

# Sentences of What happens

- what-1: This pack NFT accepts its signed mint, and opens packs, only with a backend signature that must recover to one stored signer key.  (checks: recover-mint, recover-open, signer)
- what-2: If that key's account takes real code, both are refused until the owner sets a new key; an EIP-7702 delegation keeps working. Minting is closed today and no pack exists.  (checks: recover-mint, setter, phase, minted)

# Other parts and their checks

- evidence-1: checks recover-mint, recover-open
- evidence-2: checks setter, owner, signer, signercode
- evidence-3: checks phase, minted, setphase, owner
- justification: checks recover-mint, recover-open, setter, owner
- action: checks setter, owner, signer
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover-mint: mintPack recovers the signature with ECDSA and requires it to equal the stored signerAddress
    {"source": "0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1", "file": "contracts/QUTIEPacks.sol", "lines": [303, 304], "has": "require(recoveredSigner == signerAddress, \"Invalid signature\");"}
    found: contracts/QUTIEPacks.sol lines 303-304 (the run's source cache): address recoveredSigner = ethSignedHash.recover(signature); require(recoveredSigner == signerAddress, "Invalid signature
- [ok] recover-open: revealPackOpening recovers the signature with ECDSA and compares it with signerAddress
    {"source": "0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1", "file": "contracts/QUTIEPacks.sol", "lines": [411, 412], "has": "address recoveredSigner = ethSignedHash.recover(signature);"}
    found: contracts/QUTIEPacks.sol lines 411-412 (the run's source cache): address recoveredSigner = ethSignedHash.recover(signature); require(recoveredSigner == signerAddress, "Invalid signature
- [ok] setter: updateSigner, owner-only, replaces the stored signer key
    {"source": "0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1", "file": "contracts/QUTIEPacks.sol", "lines": [622, 627], "has": "function updateSigner(address _newSigner) external onlyOwner {"}
    found: contracts/QUTIEPacks.sol lines 622-627 (the run's source cache): function updateSigner(address _newSigner) external onlyOwner { require(_newSigner != address(0), "Invalid signer"); addr
- [ok] setphase: the owner can change the mint phase
    {"source": "0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1", "file": "contracts/QUTIEPacks.sol", "lines": [583, 587], "has": "function setMintPhase(MintPhase _newPhase) external onlyOwner {"}
    found: contracts/QUTIEPacks.sol lines 583-587 (the run's source cache): function setMintPhase(MintPhase _newPhase) external onlyOwner { MintPhase oldPhase = currentPhase; currentPhase = _newPh
- [ok] signer: the signer key at the block
    {"call": "0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1", "fn": "signerAddress()(address)", "is": "0x69f0554e003526d90b3927f52625f70f599d4a20"}
    found: 0x69f0554e003526d90b3927f52625f70f599d4a20
- [ok] owner: the owner is the same account as the signer
    {"call": "0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1", "fn": "owner()(address)", "is": "0x69f0554e003526d90b3927f52625f70f599d4a20"}
    found: 0x69f0554e003526d90b3927f52625f70f599d4a20
- [ok] signercode: the signer and owner account has no code at the block
    {"code": "0x69f0554e003526d90b3927f52625f70f599d4a20", "is": "empty"}
    found: empty, 0 bytes
- [ok] signernonce: the owner account has sent 33 transactions, so it is live
    {"nonce": "0x69f0554e003526d90b3927f52625f70f599d4a20", "is": 33}
    found: 33
- [ok] phase: the mint phase is CLOSED at the block
    {"call": "0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1", "fn": "currentPhase()(uint8)", "is": "0"}
    found: 0
- [ok] minted: no pack has been minted at the block
    {"call": "0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1", "fn": "totalPacksMinted()(uint256)", "is": "0"}
    found: 0
- [ok] eth: the contract holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1"], "is": "0"}
    found: 0
- [ok] pams-claim: claimPamsHolderPack is gated only by phase and PaM ownership
    {"source": "0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1", "file": "contracts/QUTIEPacks.sol", "lines": [181, 187], "has": "require(pamsNFT.ownerOf(pamsTokenId) == msg.sender, \"Not PaM owner\");"}
    found: contracts/QUTIEPacks.sol lines 181-187 (the run's source cache): function claimPamsHolderPack(uint256 pamsTokenId) external nonReentrant { require(currentPhase == MintPhase.PAMS_HOLDER,
- [ok] pams-mint: the PaMs claim mints a pack with no signature check
    {"source": "0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1", "file": "contracts/QUTIEPacks.sol", "lines": [196, 200], "has": "_safeMint(msg.sender, packId);"}
    found: contracts/QUTIEPacks.sol lines 196-200 (the run's source cache): uint256 packId = _nextPackId++; _safeMint(msg.sender, packId); pamsPacksClaimed[msg.sender]++; // Track PaMs claims sepa
