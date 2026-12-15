# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
uBTC bridge executors must rotate their keys before moving to real code

Contract: AtomicMintContract 0xcbabb5687a96bd5b5dd99243c47fc1b65ac5675a
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773#code)

Why this severity: Nothing breaks unless executors move to real code; they can sign in a new executor set first.

What happens: This bridge mints and burns tokens when two of its three executors sign a request with ECDSA. An executor whose account takes real code stops counting; an EIP-7702 delegation keeps working. No token is registered, so nothing can be minted or burned until the admin adds one.

What the team can do: Replace any executor key with updateExecutors at least 1.5 days before moving that executor's account to real code.

Evidence:
- [The verified code](https://etherscan.io/address/0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773#code) recovers each executor's signature with ECDSA and needs the threshold, two at the block.
- [updateExecutors](https://etherscan.io/address/0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773#code) installs a set signed by the current executors, active 1.5 to 5 days later; the admin can also upgrade.

# Sentences of What happens

- what-1: This bridge mints and burns tokens when two of its three executors sign a request with ECDSA.  (checks: ecdsa, threshold, member, execmint, executors)
- what-2: An executor whose account takes real code stops counting; an EIP-7702 delegation keeps working.  (checks: ecdsa)
- what-3: No token is registered, so nothing can be minted or burned until the admin adds one.  (checks: tokens, tokenreq, addtoken, admin, admin-nonce)

# Other parts and their checks

- evidence-1: checks ecdsa, threshold, member, executors
- evidence-2: checks rotate, delay, upgrade, admin
- justification: checks ecdsa, rotate
- action: checks rotate, delay
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"admin": "0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1"}

# The author's checks, as run

- [ok] ecdsa: each executor's signature is recovered with ecrecover and must match the executor named
    {"source": "0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773", "file": "contracts/Permissions.sol", "line": 300, "has": "require(signer == ecrecover(digest, v, r, s), \"Invalid signature\");"}
    found: contracts/Permissions.sol lines 300-300: require(signer == ecrecover(digest, v, r, s), "Invalid signature");
- [ok] threshold: at least the threshold of executors must sign
    {"source": "0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773", "file": "contracts/Permissions.sol", "line": 265, "has": "require(executors.length >= $._exeThresholdForIndex[exeIndex], \"Does not meet threshold\");"}
    found: contracts/Permissions.sol lines 265-265: require(executors.length >= $._exeThresholdForIndex[exeIndex], "Does not meet threshold");
- [ok] member: each signer must be in the stored executor set
    {"source": "0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773", "file": "contracts/Permissions.sol", "line": 290, "has": "require(isExecutor, \"Non-executor\");"}
    found: contracts/Permissions.sol lines 290-290: require(isExecutor, "Non-executor");
- [ok] execmint: executeMint checks the executors' signatures and then mints
    {"source": "0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773", "file": "contracts/mint/AtomicMintContract.sol", "lines": [73, 84], "has": "MintableERC20(tokenAddr).mint(recipient, amount);"}
    found: contracts/mint/AtomicMintContract.sol lines 73-84: _checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex); proposedMint[reqId] = address(1); uint256 amount = _
- [ok] executors: three executors, threshold two, at index 0
    {"call": "0xcbabb5687a96bd5b5dd99243c47fc1b65ac5675a", "fn": "getActiveExecutors()(address[],uint256,uint256,uint256)", "is": [["0xf860b08ca3ee77c6c9ef5a08aa7636aa37963153", "0x8f3c6735152074e4ce2b31bba8b48f128998d76d", "0xc7f261b3660ce3d052f27a55f8c81dc67d841ed2"], 2, 1, 0]}
    found: ('0xf860b08ca3ee77c6c9ef5a08aa7636aa37963153', '0x8f3c6735152074e4ce2b31bba8b48f128998d76d', '0xc7f261b3660ce3d052f27a55f8c81dc67d841ed2'), 2, 1, 0
- [ok] exe1: executor 1 has no code
    {"code": "0xf860b08ca3ee77c6c9ef5a08aa7636aa37963153", "is": "empty"}
    found: empty, 0 bytes
- [ok] exe2: executor 2 has no code
    {"code": "0x8f3c6735152074e4ce2b31bba8b48f128998d76d", "is": "empty"}
    found: empty, 0 bytes
- [ok] exe3: executor 3 has no code
    {"code": "0xc7f261b3660ce3d052f27a55f8c81dc67d841ed2", "is": "empty"}
    found: empty, 0 bytes
- [ok] rotate: updateExecutors installs a new executor set signed by the current executors
    {"source": "0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773", "file": "contracts/Permissions.sol", "lines": [180, 212], "has": "_checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);"}
    found: contracts/Permissions.sol lines 180-212: function updateExecutors( address[] calldata newExecutors, uint256 threshold, uint256 activeSince, bytes32[] calldata r,
- [ok] delay: a new set takes effect no sooner than 36 hours later
    {"source": "0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773", "file": "contracts/Permissions.sol", "line": 187, "has": "require(activeSince > block.timestamp + 36 hours"}
    found: contracts/Permissions.sol lines 187-187: require(activeSince > block.timestamp + 36 hours, "The activeSince should be after 1.5 days from now");
- [ok] upgrade: the admin can upgrade the code
    {"source": "0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773", "file": "contracts/mint/AtomicMintContract.sol", "line": 27, "has": "function _authorizeUpgrade(address newImplementation) internal override onlyAdmin {}"}
    found: contracts/mint/AtomicMintContract.sol lines 27-27: function _authorizeUpgrade(address newImplementation) internal override onlyAdmin {}
- [ok] admin: the admin at the block
    {"call": "0xcbabb5687a96bd5b5dd99243c47fc1b65ac5675a", "fn": "getAdmin()(address)", "is": "0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1"}
    found: 0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1
- [ok] admin-nonce: the admin has sent transactions
    {"nonce": "0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1", "is": 237}
    found: 237
- [ok] tokens: no token is registered at the block
    {"call": "0xcbabb5687a96bd5b5dd99243c47fc1b65ac5675a", "fn": "getSupportedTokens()(address[],uint8[],uint8[])", "is": [[], [], []]}
    found: (), (), ()
- [ok] tokenreq: a request for an unregistered token reverts
    {"source": "0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773", "file": "contracts/ReqHelpers.sol", "line": 168, "has": "require(tokenAddr != address(0), \"Invalid tokenIndex\");"}
    found: contracts/ReqHelpers.sol lines 168-168: require(tokenAddr != address(0), "Invalid tokenIndex");
- [ok] addtoken: the admin can register a token
    {"source": "0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773", "file": "contracts/mint/AtomicMintContract.sol", "line": 29, "has": "function addToken(uint8 tokenIndex, address tokenAddr) external onlyAdmin {"}
    found: contracts/mint/AtomicMintContract.sol lines 29-29: function addToken(uint8 tokenIndex, address tokenAddr) external onlyAdmin {
- [ok] impl: the proxy runs the implementation 0x18bc68fc
    {"storage": "0xcbabb5687a96bd5b5dd99243c47fc1b65ac5675a", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000018bc68fc6037bf46c197f4ea44e0c0fb5177e773"}
    found: 0x00000000000000000000000018bc68fc6037bf46c197f4ea44e0c0fb5177e773
- [ok] eth: the proxy holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xcbabb5687a96bd5b5dd99243c47fc1b65ac5675a"], "is": 0}
    found: 0
- [ok] ubtc-supply: the uBTC token it created has no supply
    {"call": "0x160025ea66a26eca9ea4042b22f618381fcb86cb", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] ubtc-minter: the uBTC token's minter is this proxy
    {"call": "0x160025ea66a26eca9ea4042b22f618381fcb86cb", "fn": "minter()(address)", "is": "0xcbabb5687a96bd5b5dd99243c47fc1b65ac5675a"}
    found: 0xcbabb5687a96bd5b5dd99243c47fc1b65ac5675a
