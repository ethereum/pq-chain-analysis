# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Rewards signer must rotate its key before moving its account to real code

Contract: NinjaShrimpToken 0x929569e849324907151d002f07439169a1d02357
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x929569e849324907151d002f07439169a1d02357#code)

Why this severity: Nothing breaks until the signing key's account takes real code, and the owner can replace the key first.

What happens: NinjaShrimpToken's registerForRewards accepts an ECDSA signature from a stored signing key and requires the recovered address to equal it. If that key's account takes real code, signed registration fails until the owner replaces the key with setSigningAddress; an EIP-7702 delegation keeps working.

What the team can do: Replace the signing key with setSigningAddress before its account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x929569e849324907151d002f07439169a1d02357#code) recovers each signature with ECDSA and requires the result to equal the stored signing key.
- The [owner](https://etherscan.io/address/0xc14a001cec6fb67aa0dc64eb83d15a691f96fea4) can replace the signing key at any time with setSigningAddress.
- The [signing key](https://etherscan.io/address/0x24e8ce2800a67fcec46cefaf159e628fe29d7b02) is a separate account with no code at the block.

# Sentences of What happens

- what-1: NinjaShrimpToken's registerForRewards accepts an ECDSA signature from a stored signing key and requires the recovered address to equal it.  (checks: recover, compare, entry, key)
- what-2: If that key's account takes real code, signed registration fails until the owner replaces the key with setSigningAddress; an EIP-7702 delegation keeps working.  (checks: ecrecover, compare, rotate, owner, owner-live, signer-empty, key)

# Other parts and their checks

- evidence-1: checks recover, compare, entry
- evidence-2: checks rotate, owner, owner-live
- evidence-3: checks key, signer-empty, signer-live
- justification: checks key, rotate, owner, owner-live
- action: checks rotate, owner, owner-live, signer-empty, key
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: each signature is recovered with ECDSA
    {"source": "0x929569e849324907151d002f07439169a1d02357", "file": "contracts/NST.sol", "line": 185, "has": "address recoveredAddress = digest.recover(signature);"}
    found: contracts/NST.sol lines 185-185: address recoveredAddress = digest.recover(signature);
- [ok] compare: the recovered address must equal the stored signing key
    {"source": "0x929569e849324907151d002f07439169a1d02357", "file": "contracts/NST.sol", "line": 186, "has": "require(recoveredAddress == signingKey, \"Invalid Signature\");"}
    found: contracts/NST.sol lines 186-186: require(recoveredAddress == signingKey, "Invalid Signature");
- [ok] ecrecover: the recovery uses the ecrecover precompile
    {"source": "0x929569e849324907151d002f07439169a1d02357", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 157, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 157-157: address signer = ecrecover(hash, v, r, s);
- [ok] zero-key: the signed path requires a signing key to be set
    {"source": "0x929569e849324907151d002f07439169a1d02357", "file": "contracts/NST.sol", "line": 168, "has": "require(signingKey != address(0), \"rewards not enabled\");"}
    found: contracts/NST.sol lines 168-168: require(signingKey != address(0), "rewards not enabled");
- [ok] entry: registerForRewards is the entry point gated by that signature check
    {"source": "0x929569e849324907151d002f07439169a1d02357", "file": "contracts/NST.sol", "line": 190, "has": "function registerForRewards(bytes calldata signature, uint256 _tokenId, uint256 _rarity) public withValidSignature(signature, _tokenId, _rarity) {"}
    found: contracts/NST.sol lines 190-190: function registerForRewards(bytes calldata signature, uint256 _tokenId, uint256 _rarity) public withValidSignature(signa
- [ok] credit: on a valid signature it credits a rewards balance to the caller
    {"source": "0x929569e849324907151d002f07439169a1d02357", "file": "contracts/NST.sol", "line": 195, "has": "rewards[_msgSender()][_tokenId] = rewards[_msgSender()][_tokenId] + INITIAL_ISSUANCE;"}
    found: contracts/NST.sol lines 195-195: rewards[_msgSender()][_tokenId] = rewards[_msgSender()][_tokenId] + INITIAL_ISSUANCE;
- [ok] rotate: the owner can replace the signing key with setSigningAddress
    {"source": "0x929569e849324907151d002f07439169a1d02357", "file": "contracts/NST.sol", "lines": [86, 88], "has": "function setSigningAddress(address newSigningKey) public onlyOwner { signingKey = newSigningKey; }"}
    found: contracts/NST.sol lines 86-88: function setSigningAddress(address newSigningKey) public onlyOwner { signingKey = newSigningKey; }
- [ok] owner-admin: the owner can also register a rarity and grant rewards directly without a signature
    {"source": "0x929569e849324907151d002f07439169a1d02357", "file": "contracts/NST.sol", "line": 199, "has": "function adminRarityRegistration(uint256 _tokenId, uint256 _rarity, address _tokenOwner) public onlyOwner {"}
    found: contracts/NST.sol lines 199-199: function adminRarityRegistration(uint256 _tokenId, uint256 _rarity, address _tokenOwner) public onlyOwner {
- [ok] key: the signing key at the block is 0x24e8...7b02
    {"call": "0x929569e849324907151d002f07439169a1d02357", "fn": "signingKey()(address)", "is": "0x24e8ce2800a67fcec46cefaf159e628fe29d7b02"}
    found: 0x24e8ce2800a67fcec46cefaf159e628fe29d7b02
- [ok] owner: the owner that can call setSigningAddress
    {"call": "0x929569e849324907151d002f07439169a1d02357", "fn": "owner()(address)", "is": "0xc14a001cec6fb67aa0dc64eb83d15a691f96fea4"}
    found: 0xc14a001cec6fb67aa0dc64eb83d15a691f96fea4
- [ok] owner-live: the owner account has sent transactions (nonce 13), so it is a live key
    {"nonce": "0xc14a001cec6fb67aa0dc64eb83d15a691f96fea4", "is": 13}
    found: 13
- [ok] signer-empty: the signing key's account has no code at the block
    {"code": "0x24e8ce2800a67fcec46cefaf159e628fe29d7b02", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-live: the signing key's account has sent transactions (nonce 3)
    {"nonce": "0x24e8ce2800a67fcec46cefaf159e628fe29d7b02", "is": 3}
    found: 3
