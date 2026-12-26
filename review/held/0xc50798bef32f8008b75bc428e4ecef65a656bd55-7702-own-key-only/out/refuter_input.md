# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Buyers whose accounts take real code cannot use ANONmode's allowlist mints

Contract: ANONMODE 0xc50798bef32f8008b75bc428e4ecef65a656bd55
Found by: eip-8151-impact · Joining or registering needs the account's own signature; an account with real code can no longer join.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xc50798bef32f8008b75bc428e4ecef65a656bd55#code)

Why this severity: Breaks only for a buyer that moves its account to real code; tokens already minted are not affected.

What happens: ANONmode's three allowlist mints require a typed-data signature that recovers to the buyer itself. A buyer whose account takes real code can no longer use them; an EIP-7702 delegation keeps working. All four sales are closed at the block, and the owner can reopen them.

What the team can do: Mint before moving an account to real code, or keep an EIP-7702 delegation, which still recovers.

Evidence:
- [mintWhitelist1](https://etherscan.io/address/0xc50798bef32f8008b75bc428e4ecef65a656bd55#code) requires the signer recovered from the buyer's signature to equal the caller; the other two allowlist mints do the same.

# Sentences of What happens

- what-1: ANONmode's three allowlist mints require a typed-data signature that recovers to the buyer itself.  (checks: wl1, wl2, wl3, verify, ecr)
- what-2: A buyer whose account takes real code can no longer use them; an EIP-7702 delegation keeps working.  (checks: wl1, ecr)
- what-3: All four sales are closed at the block, and the owner can reopen them.  (checks: s1, s2, s3, sp, setwl, owner, ownercode, ownernonce)

# Other parts and their checks

- evidence-1: checks wl1, wl2, wl3, verify
- justification: checks wl1, verify, ecr
- action: checks wl1, verify, ecr
- pattern PQ-21, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] wl1: mintWhitelist1 requires the recovered signer to be the caller
    {"source": "0xc50798bef32f8008b75bc428e4ecef65a656bd55", "file": "ANONmode.sol", "line": 68, "has": "require(check(name, signature) == msg.sender, \"Signature Invalid\");"}
    found: ANONmode.sol lines 68-68 (the run's source cache): require(check(name, signature) == msg.sender, "Signature Invalid"); //server side signature
- [ok] wl2: mintWhitelist2 requires the recovered signer to be the caller
    {"source": "0xc50798bef32f8008b75bc428e4ecef65a656bd55", "file": "ANONmode.sol", "line": 82, "has": "require(check(name, signature) == msg.sender, \"Signature Invalid\");"}
    found: ANONmode.sol lines 82-82 (the run's source cache): require(check(name, signature) == msg.sender, "Signature Invalid"); //server side signature
- [ok] wl3: mintWhitelist3 requires the recovered signer to be the caller
    {"source": "0xc50798bef32f8008b75bc428e4ecef65a656bd55", "file": "ANONmode.sol", "line": 98, "has": "require(check(name, signature) == msg.sender, \"Signature Invalid\");"}
    found: ANONmode.sol lines 98-98 (the run's source cache): require(check(name, signature) == msg.sender, "Signature Invalid"); //server side signature
- [ok] verify: the signer is recovered with ECDSA from an EIP-712 digest of the name
    {"source": "0xc50798bef32f8008b75bc428e4ecef65a656bd55", "file": "ANONmode.sol", "lines": [147, 150], "has": "return ECDSA.recover(digest, signature);"}
    found: ANONmode.sol lines 147-150 (the run's source cache): function _verify(string memory name, bytes memory signature) internal view returns (address) { bytes32 digest = _hash(na
- [ok] ecr: ECDSA.recover uses the ecrecover precompile
    {"source": "0xc50798bef32f8008b75bc428e4ecef65a656bd55", "file": "ECDSA.sol", "line": 169, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: ECDSA.sol lines 169-169 (the run's source cache): address signer = ecrecover(hash, v, r, s);
- [ok] s1: the first allowlist sale is closed
    {"call": "0xc50798bef32f8008b75bc428e4ecef65a656bd55", "fn": "whitelist1Status()(bool)", "is": "false"}
    found: False
- [ok] s2: the second allowlist sale is closed
    {"call": "0xc50798bef32f8008b75bc428e4ecef65a656bd55", "fn": "whitelist2Status()(bool)", "is": "false"}
    found: False
- [ok] s3: the third allowlist sale is closed
    {"call": "0xc50798bef32f8008b75bc428e4ecef65a656bd55", "fn": "whitelist3Status()(bool)", "is": "false"}
    found: False
- [ok] sp: the public sale is closed
    {"call": "0xc50798bef32f8008b75bc428e4ecef65a656bd55", "fn": "publicStatus()(bool)", "is": "false"}
    found: False
- [ok] setwl: the owner sets each sale's status flag
    {"source": "0xc50798bef32f8008b75bc428e4ecef65a656bd55", "file": "ANONmode.sol", "lines": [231, 242], "has": "function setWhitelist1(bool _wlstatus) public onlyOwner {"}
    found: ANONmode.sol lines 231-242 (the run's source cache): function setWhitelist1(bool _wlstatus) public onlyOwner { whitelist1Status = _wlstatus; } function setWhitelist2(bool _w
- [ok] owner: the owner at the block
    {"call": "0xc50798bef32f8008b75bc428e4ecef65a656bd55", "fn": "owner()(address)", "is": "0xc69e18207b9e099788b82d153f2ae176533adcd5"}
    found: 0xc69e18207b9e099788b82d153f2ae176533adcd5
- [ok] ownercode: the owner is an account without code
    {"code": "0xc69e18207b9e099788b82d153f2ae176533adcd5", "is": "empty"}
    found: empty, 0 bytes
- [ok] ownernonce: the owner has sent transactions
    {"nonce": "0xc69e18207b9e099788b82d153f2ae176533adcd5", "min": 46}
    found: 46
- [ok] bal: the contract holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xc50798bef32f8008b75bc428e4ecef65a656bd55"], "is": "0"}
    found: 0
