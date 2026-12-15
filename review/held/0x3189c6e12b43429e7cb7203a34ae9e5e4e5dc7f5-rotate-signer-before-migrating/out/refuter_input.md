# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Safe owner loses off-chain signing if its account takes real code

Contract: GnosisSafeProxy 0x3189c6e12b43429e7cb7203a34ae9e5e4e5dc7f5
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5#code)

Why this severity: Off-chain owner signatures stop counting once the owner's account has real code; on-chain approval still works.

What happens: This Safe 1.3.0 wallet has one owner, an ordinary account, and a threshold of one; it has executed no transaction yet. It accepts the owner's ECDSA signature, which stops counting if that account takes real code; an EIP-7702 delegation keeps working, and the owner can still approve on chain.

What the team can do: Before moving the owner account to real code, approve Safe transactions on chain with approveHash or by sending them yourself.

Evidence:
- [checkNSignatures](https://etherscan.io/address/0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5#code) recovers the signer with ecrecover and requires it to be a stored owner.
- [The same function](https://etherscan.io/address/0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5#code) accepts an owner that sent the transaction itself or approved its hash with approveHash.

# Sentences of What happens

- what-1: This Safe 1.3.0 wallet has one owner, an ordinary account, and a threshold of one; it has executed no transaction yet.  (checks: slot0, fallback, version, owners, threshold, nonce, owner-eoa)
- what-2: It accepts the owner's ECDSA signature, which stops counting if that account takes real code; an EIP-7702 delegation keeps working, and the owner can still approve on chain.  (checks: ecrecover, owner-match, approved, approvehash)

# Other parts and their checks

- evidence-1: checks ecrecover, owner-match
- evidence-2: checks approved, approvehash
- justification: checks ecrecover, owner-match, approved
- action: checks approved, approvehash
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"proxy_of": "0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5"}

# The author's checks, as run

- [ok] slot0: the proxy's slot 0 holds master copy 0x0f32883d
    {"storage": "0x3189c6e12b43429e7cb7203a34ae9e5e4e5dc7f5", "slot": 0, "is": "0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5"}
    found: 0x0000000000000000000000000f32883dd425225fe8a262c92f11b9eb77cbc5e5
- [ok] fallback: the proxy delegates every call to the master copy in slot 0
    {"source": "0x3189c6e12b43429e7cb7203a34ae9e5e4e5dc7f5", "file": "GnosisSafeProxy.sol", "line": 36, "has": "delegatecall(gas(), _singleton, 0, calldatasize(), 0, 0)"}
    found: GnosisSafeProxy.sol lines 36-36: let success := delegatecall(gas(), _singleton, 0, calldatasize(), 0, 0)
- [ok] version: the Safe runs version 1.3.0
    {"call": "0x3189c6e12b43429e7cb7203a34ae9e5e4e5dc7f5", "fn": "VERSION()(string)", "is": "1.3.0"}
    found: 1.3.0
- [ok] owners: the Safe has one owner
    {"call": "0x3189c6e12b43429e7cb7203a34ae9e5e4e5dc7f5", "fn": "getOwners()(address[])", "is": ["0x398cc2b77c2abdeb9a2eda9ef6848f5b1521ac0b"]}
    found: ('0x398cc2b77c2abdeb9a2eda9ef6848f5b1521ac0b',)
- [ok] threshold: one owner signature is enough
    {"call": "0x3189c6e12b43429e7cb7203a34ae9e5e4e5dc7f5", "fn": "getThreshold()(uint256)", "is": 1}
    found: 1
- [ok] nonce: the Safe has executed no transaction
    {"call": "0x3189c6e12b43429e7cb7203a34ae9e5e4e5dc7f5", "fn": "nonce()(uint256)", "is": 0}
    found: 0
- [ok] owner-eoa: the owner is an account without code
    {"code": "0x398cc2b77c2abdeb9a2eda9ef6848f5b1521ac0b", "is": "empty"}
    found: empty, 0 bytes
- [ok] ecrecover: an ECDSA signature is recovered with ecrecover
    {"source": "0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5", "file": "contracts/GnosisSafe.sol", "line": 299, "has": "currentOwner = ecrecover(dataHash, v, r, s);"}
    found: verified-sources/0xd9Db270c1B5E3Bd161E8c8503c55cEABeE709552/sources/contracts/GnosisSafe.sol lines 299-299: currentOwner = ecrecover(dataHash, v, r, s);
- [ok] owner-match: the recovered address must be a stored owner
    {"source": "0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5", "file": "contracts/GnosisSafe.sol", "line": 301, "has": "owners[currentOwner] != address(0)"}
    found: verified-sources/0xd9Db270c1B5E3Bd161E8c8503c55cEABeE709552/sources/contracts/GnosisSafe.sol lines 301-301: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS, "GS026");
- [ok] approved: an owner that sends the transaction or approved its hash counts without a signature
    {"source": "0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5", "file": "contracts/GnosisSafe.sol", "line": 291, "has": "require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, \"GS025\");"}
    found: verified-sources/0xd9Db270c1B5E3Bd161E8c8503c55cEABeE709552/sources/contracts/GnosisSafe.sol lines 291-291: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
- [ok] approvehash: an owner approves a hash on chain with approveHash
    {"source": "0x0f32883dd425225fe8a262c92f11b9eb77cbc5e5", "file": "contracts/GnosisSafe.sol", "lines": [333, 335], "has": "approvedHashes[msg.sender][hashToApprove] = 1;"}
    found: verified-sources/0xd9Db270c1B5E3Bd161E8c8503c55cEABeE709552/sources/contracts/GnosisSafe.sol lines 333-335: function approveHash(bytes32 hashToApprove) external { require(owners[msg.sender] != address(0), "GS030"); approvedHashe
