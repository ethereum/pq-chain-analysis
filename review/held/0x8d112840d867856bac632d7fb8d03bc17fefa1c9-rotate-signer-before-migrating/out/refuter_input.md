# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Whitelist minting stops if the signer's account takes real code

Contract: HyewonNft 0x8d112840d867856bac632d7fb8d03bc17fefa1c9
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x8d112840d867856bac632d7fb8d03bc17fefa1c9#code)

Why this severity: Breaks only if the signer's account takes real code, and the owner can replace the key with updateSigner first.

What happens: Whitelist minting checks an ECDSA signature against the stored signer key. It is paused, the signer is unset and its last round ended in 2022; the owner can reopen it. If the signer's account takes real code, whitelist minting reverts until the owner replaces it; an EIP-7702 delegation still works.

What the team can do: Replace the signer key with updateSigner as the contract owner before that signer's account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x8d112840d867856bac632d7fb8d03bc17fefa1c9#code) recovers whitelist signatures with ecrecover against the stored signer and reverts on a mismatch.
- `updateSigner` replaces the signer key and only the [owner](https://etherscan.io/address/0x457Cb106060EA01e996f85c1AC7e8612c74433E1) can call it.
- The [contract](https://etherscan.io/address/0x8d112840d867856bac632d7fb8d03bc17fefa1c9#code) is paused, its signer key is unset and its current round ended in 2022.

# Sentences of What happens

- what-1: Whitelist minting checks an ECDSA signature against the stored signer key.  (checks: entry, checkcall, ecdsa, setter, owner)
- what-2: It is paused, the signer is unset and its last round ended in 2022; the owner can reopen it.  (checks: paused, closed, signer, round, state, unpause, newround, owner, ownercode, ownernonce)
- what-3: If the signer's account takes real code, whitelist minting reverts until the owner replaces it; an EIP-7702 delegation still works.  (checks: ecdsa, reject, setter, owner, ownernonce)

# Other parts and their checks

- evidence-1: checks ecdsa, reject, entry, checkcall
- evidence-2: checks setter, owner, ownercode, ownernonce
- evidence-3: checks paused, signer, round, state
- justification: checks ecdsa, reject, setter, owner
- action: checks setter, owner, ownercode, ownernonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] entry: whitelistMint is the signed mint entry point and is disabled while the contract is paused
    {"source": "0x8d112840d867856bac632d7fb8d03bc17fefa1c9", "file": "contracts/HyewonNft.sol", "lines": [141, 146], "has": "uint16 quantity ) external payable nonReentrant whenNotPaused {"}
    found: contracts/HyewonNft.sol lines 141-146: function whitelistMint( uint8 v, bytes32 r, bytes32 s, uint16 quantity ) external payable nonReentrant whenNotPaused {
- [ok] checkcall: whitelistMint runs the signature check before minting
    {"source": "0x8d112840d867856bac632d7fb8d03bc17fefa1c9", "file": "contracts/HyewonNft.sol", "line": 164, "has": "_updateWhitelistUsed(currentRoundNumber, quantity, v, r, s);"}
    found: contracts/HyewonNft.sol lines 164-164: _updateWhitelistUsed(currentRoundNumber, quantity, v, r, s);
- [ok] ecdsa: whitelist signatures are recovered with ECDSA and compared with the stored signer key
    {"source": "0x8d112840d867856bac632d7fb8d03bc17fefa1c9", "file": "contracts/HyewonNft.sol", "line": 879, "has": "return ecrecover(hash, v, r, s) == _signer;"}
    found: contracts/HyewonNft.sol lines 879-879: return ecrecover(hash, v, r, s) == _signer;
- [ok] reject: a signature that does not match the signer rejects the mint
    {"source": "0x8d112840d867856bac632d7fb8d03bc17fefa1c9", "file": "contracts/HyewonNft.sol", "lines": [847, 858], "has": "if (!_verifySig(hash, v, r, s)) { revert SignatureNotMatch(); }"}
    found: contracts/HyewonNft.sol lines 847-858: function _updateWhitelistUsed( uint16 round, uint16 quantity, uint8 v, bytes32 r, bytes32 s ) private { // verify the si
- [ok] setter: only the owner can replace the signer key with updateSigner
    {"source": "0x8d112840d867856bac632d7fb8d03bc17fefa1c9", "file": "contracts/HyewonNft.sol", "lines": [761, 763], "has": "function updateSigner(address newSigner) external onlyOwner {"}
    found: contracts/HyewonNft.sol lines 761-763: function updateSigner(address newSigner) external onlyOwner { _signer = newSigner; }
- [ok] unpause: the owner can unpause the contract
    {"source": "0x8d112840d867856bac632d7fb8d03bc17fefa1c9", "file": "contracts/HyewonNft.sol", "lines": [712, 714], "has": "function unpause() external onlyOwner {"}
    found: contracts/HyewonNft.sol lines 712-714: function unpause() external onlyOwner { _unpause(); }
- [ok] newround: the owner can open a new minting round
    {"source": "0x8d112840d867856bac632d7fb8d03bc17fefa1c9", "file": "contracts/HyewonNft.sol", "lines": [282, 292], "has": "address admin // admin for the round ) external onlyOwner {"}
    found: contracts/HyewonNft.sol lines 282-292: function newRound( uint256 maxMintingId, // largest minting id for the round uint256 mintingFee, // minting fee uint16 m
- [ok] whitelistonly: mint() rejects a whitelist-only round
    {"source": "0x8d112840d867856bac632d7fb8d03bc17fefa1c9", "file": "contracts/HyewonNft.sol", "lines": [129, 131], "has": "revert WhitelistOnlyRound();"}
    found: contracts/HyewonNft.sol lines 129-131: if (currentRound.whitelisted) { revert WhitelistOnlyRound(); }
- [ok] adminonly: adminMint is restricted to the owner or the round admin and adminMintTo to the owner
    {"source": "0x8d112840d867856bac632d7fb8d03bc17fefa1c9", "file": "contracts/HyewonNft.sol", "lines": [180, 202], "has": "onlyOwnerOrAdmin(currentRoundNumber)"}
    found: contracts/HyewonNft.sol lines 180-202: function adminMint(uint256 quantity) external onlyOwnerOrAdmin(currentRoundNumber) nonReentrant { Round memory currentRo
- [ok] owner: the owner is 0x457Cb106060EA01e996f85c1AC7e8612c74433E1
    {"call": "0x8d112840d867856bac632d7fb8d03bc17fefa1c9", "fn": "owner()(address)", "is": "0x457cb106060ea01e996f85c1ac7e8612c74433e1"}
    found: 0x457cb106060ea01e996f85c1ac7e8612c74433e1
- [ok] ownercode: the owner is an externally owned account, not a contract
    {"code": "0x457cb106060ea01e996f85c1ac7e8612c74433e1", "is": "empty"}
    found: empty, 0 bytes
- [ok] ownernonce: the owner has sent transactions and is a live key
    {"nonce": "0x457cb106060ea01e996f85c1ac7e8612c74433e1", "min": 1}
    found: 34
- [ok] signer: the signer key in slot 17 is unset at the block
    {"storage": "0x8d112840d867856bac632d7fb8d03bc17fefa1c9", "slot": 17, "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] paused: the contract is paused at the block
    {"call": "0x8d112840d867856bac632d7fb8d03bc17fefa1c9", "fn": "paused()(bool)", "is": true}
    found: True
- [ok] state: getState reports END_MINTING (3) at the block
    {"call": "0x8d112840d867856bac632d7fb8d03bc17fefa1c9", "fn": "getState()(uint8)", "is": 3}
    found: 3
- [ok] round: the current round is round 2, ended 2022-06-10 (timestamp 1654873199), and is not a whitelist round
    {"call": "0x8d112840d867856bac632d7fb8d03bc17fefa1c9", "fn": "getCurrentRound()((uint16,uint256,uint256,uint256,string,uint256,uint16,bool,bool,uint256,uint256,uint256,uint256,bool,address))", "is": [2, 414, 60, 0, "", 80000000000000000, 20, false, false, 0, 0, 1654261200, 1654873199, false, "0x457cb106060ea01e996f85c1ac7e8612c74433e1"]}
    found: (2, 414, 60, 0, '', 80000000000000000, 20, False, False, 0, 0, 1654261200, 1654873199, False, '0x457cb106060ea01e996f85c1ac7e8612c74433e1')
- [ok] closed: whitelistMint reverts while the contract is paused
    {"call": "0x8d112840d867856bac632d7fb8d03bc17fefa1c9", "fn": "whitelistMint(uint8,bytes32,bytes32,uint16)", "args": [0, "0x0000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000", 1], "from": "0x0000000000000000000000000000000000000001", "reverts_with": "Pausable: paused"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Pausable: paused', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000)
