# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Sacrifice claim stops accepting signatures if the signing key takes real code

Contract: GGSacrifice 0x8cf70100ee87a3105a4db1b5a941e3e43b004a94
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x8cf70100ee87a3105a4db1b5a941e3e43b004a94#code)

Why this severity: Nothing breaks unless the signing key moves its account to real code, and the owner can replace it first.

What happens: The claim is closed at the block; the owner can reopen it. Seekers holders then send their NFTs to a dead address with a signature from the stored signer. If that signer takes real code, sacrifice reverts for every signature until the owner replaces the key; an EIP-7702 delegation keeps working.

What the team can do: Replace the signing key with setSigner before that key's account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x8cf70100ee87a3105a4db1b5a941e3e43b004a94#code) recovers the signature with ECDSA and requires it to match the stored signer in sacrifice.
- The [owner](https://etherscan.io/address/0x8a02bef07e96b9a89cdd5870b550f158835cdfe5) can replace the signer with setSigner and reopen the closed claim with setOpen.
- The stored [signer](https://etherscan.io/address/0xbead558c7ed28278b2113e3bfb7811029647ccaa) is an account without code at the block.

# Sentences of What happens

- what-1: The claim is closed at the block; the owner can reopen it. Seekers holders then send their NFTs to a dead address with a signature from the stored signer.  (checks: state, open, open-require, owner, owner-code, owner-nonce, seekers, seekers-name, burn, dead, recover, usesigner, signer)
- what-2: If that signer takes real code, sacrifice reverts for every signature until the owner replaces the key; an EIP-7702 delegation keeps working.  (checks: recover, usesigner, empty, revert, setter, signer-code)

# Other parts and their checks

- evidence-1: checks recover, usesigner, no-1271, no-1271-legacy
- evidence-2: checks setter, open, owner, owner-code, owner-nonce, state
- evidence-3: checks signer, signer-code
- justification: checks recover, usesigner, setter, owner-nonce, signer-code
- action: checks setter, owner, owner-nonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: _verify recovers the signature with ECDSA and compares the recovered address with the account it is given
    {"source": "0x8cf70100ee87a3105a4db1b5a941e3e43b004a94", "file": "contracts/GGSacrifice.sol", "lines": [69, 75], "has": "return keccak256(message).toEthSignedMessageHash().recover(signature) == account;"}
    found: contracts/GGSacrifice.sol lines 69-75: function _verify( bytes memory message, bytes calldata signature, address account ) internal pure returns (bool) { retur
- [ok] usesigner: sacrifice requires the signature to recover to the stored signer
    {"source": "0x8cf70100ee87a3105a4db1b5a941e3e43b004a94", "file": "contracts/GGSacrifice.sol", "line": 96, "has": "require(_verify(encoded, token, signer), \"invalid token\");"}
    found: contracts/GGSacrifice.sol lines 96-96: require(_verify(encoded, token, signer), "invalid token");
- [ok] setter: the owner can replace the signer with setSigner
    {"source": "0x8cf70100ee87a3105a4db1b5a941e3e43b004a94", "file": "contracts/GGSacrifice.sol", "lines": [51, 53], "has": "function setSigner(address _signer) external onlyOwner { signer = _signer; }"}
    found: contracts/GGSacrifice.sol lines 51-53: function setSigner(address _signer) external onlyOwner { signer = _signer; }
- [ok] open: the owner can reopen the claim with setOpen
    {"source": "0x8cf70100ee87a3105a4db1b5a941e3e43b004a94", "file": "contracts/GGSacrifice.sol", "lines": [57, 60], "has": "function setOpen() external onlyOwner { state = State.Open;"}
    found: contracts/GGSacrifice.sol lines 57-60: function setOpen() external onlyOwner { state = State.Open; emit ClaimOpen(); }
- [ok] open-require: sacrifice only runs while the claim is open
    {"source": "0x8cf70100ee87a3105a4db1b5a941e3e43b004a94", "file": "contracts/GGSacrifice.sol", "line": 85, "has": "require(state == State.Open, \"sacrifice not open\");"}
    found: contracts/GGSacrifice.sol lines 85-85: require(state == State.Open, "sacrifice not open");
- [ok] burn: sacrifice transfers the caller's Seekers tokens to the dead address
    {"source": "0x8cf70100ee87a3105a4db1b5a941e3e43b004a94", "file": "contracts/GGSacrifice.sol", "lines": [100, 102], "has": "seekers.safeTransferFrom(msg.sender, deadAddress, tokenIds[i]);"}
    found: contracts/GGSacrifice.sol lines 100-102: for (uint256 i = 0; i < tokenIds.length; i++) { seekers.safeTransferFrom(msg.sender, deadAddress, tokenIds[i]); }
- [ok] seekers: the Seekers NFT contract is 0xaaf03a65cbd8f01b512cd8d530a675b3963de255
    {"call": "0x8cf70100ee87a3105a4db1b5a941e3e43b004a94", "fn": "seekers()(address)", "is": "0xaaf03a65cbd8f01b512cd8d530a675b3963de255"}
    found: 0xaaf03a65cbd8f01b512cd8d530a675b3963de255
- [ok] seekers-name: the NFT contract is named Seekers
    {"call": "0xaaf03a65cbd8f01b512cd8d530a675b3963de255", "fn": "name()(string)", "is": "Seekers"}
    found: Seekers
- [ok] dead: deadAddress is 0x000000000000000000000000000000000000dEaD
    {"call": "0x8cf70100ee87a3105a4db1b5a941e3e43b004a94", "fn": "deadAddress()(address)", "is": "0x000000000000000000000000000000000000dead"}
    found: 0x000000000000000000000000000000000000dead
- [ok] state: the claim is closed at the block
    {"call": "0x8cf70100ee87a3105a4db1b5a941e3e43b004a94", "fn": "state()(uint8)", "is": 0}
    found: 0
- [ok] owner: the owner is 0x8a02bef07e96b9a89cdd5870b550f158835cdfe5
    {"call": "0x8cf70100ee87a3105a4db1b5a941e3e43b004a94", "fn": "owner()(address)", "is": "0x8a02bef07e96b9a89cdd5870b550f158835cdfe5"}
    found: 0x8a02bef07e96b9a89cdd5870b550f158835cdfe5
- [ok] owner-code: the owner is an ordinary account, not a contract
    {"code": "0x8a02bef07e96b9a89cdd5870b550f158835cdfe5", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner has sent 6 transactions by the block, so it is a live account
    {"nonce": "0x8a02bef07e96b9a89cdd5870b550f158835cdfe5", "is": 6}
    found: 6
- [ok] signer: the signer stored in slot 3 is 0xbead558c7ed28278b2113e3bfb7811029647ccaa
    {"storage": "0x8cf70100ee87a3105a4db1b5a941e3e43b004a94", "slot": "0x3", "is": "0xbead558c7ed28278b2113e3bfb7811029647ccaa"}
    found: 0x000000000000000000000000bead558c7ed28278b2113e3bfb7811029647ccaa
- [ok] signer-code: the stored signer's account has no code at the block
    {"code": "0xbead558c7ed28278b2113e3bfb7811029647ccaa", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-nonce: the stored signer has sent no transaction by the block
    {"nonce": "0xbead558c7ed28278b2113e3bfb7811029647ccaa", "is": 0}
    found: 0
- [ok] no-1271: the runtime code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x8cf70100ee87a3105a4db1b5a941e3e43b004a94", "has": "1626ba7e", "absent": true}
    found: absent in 7,298 bytes
- [ok] no-1271-legacy: the runtime code holds no legacy isValidSignature selector
    {"bytecode": "0x8cf70100ee87a3105a4db1b5a941e3e43b004a94", "has": "20c13b0b", "absent": true}
    found: absent in 7,298 bytes
- [ok] empty: an empty recovery from ecrecover is treated as an invalid signature
    {"source": "0x8cf70100ee87a3105a4db1b5a941e3e43b004a94", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [171, 174], "has": "address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 171-174: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] revert: recover reverts with ECDSA: invalid signature on an empty recovery
    {"source": "0x8cf70100ee87a3105a4db1b5a941e3e43b004a94", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 27, "has": "revert(\"ECDSA: invalid signature\");"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 27-27: revert("ECDSA: invalid signature");
