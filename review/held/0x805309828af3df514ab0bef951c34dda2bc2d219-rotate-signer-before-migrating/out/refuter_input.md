# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
ATTN launchpad signer must rotate its key before moving to real code

Contract: ATTNLaunchpad 0x805309828af3df514ab0bef951c34dda2bc2d219
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x805309828af3df514ab0bef951c34dda2bc2d219#code)

Why this severity: Purchases stop if the signer's account takes real code; the admin can grant the role to a new key.

What happens: This token sale sells only to buyers who bring an ECDSA signature from an account holding the signer role. If that account takes real code, purchases fail; an EIP-7702 delegation keeps working. Its one known round, a test, ended in March 2026 with nothing sold; the admin can open new rounds.

What the team can do: Grant the signer role to a new key with grantRole before the current signer's account moves to real code.

Evidence:
- [_getSigner and _verifyAndConsumeNonce](https://etherscan.io/address/0x805309828af3df514ab0bef951c34dda2bc2d219#code) recover the buyer's signature with ECDSA and require the signer role.
- [Setup transaction](https://etherscan.io/tx/0xac345c09f76e0ba2933885e803d275897a318a85d10967f77fd0e856448ed1a2) grants the signer and admin roles to the same account, which still holds them.

# Sentences of What happens

- what-1: This token sale sells only to buyers who bring an ECDSA signature from an account holding the signer role.  (checks: recover, role, buy, bridge)
- what-2: If that account takes real code, purchases fail; an EIP-7702 delegation keeps working.  (checks: recover, ecrecover, eoa)
- what-3: Its one known round, a test, ended in March 2026 with nothing sold; the admin can open new rounds.  (checks: round, roundlog, newround, adminhas)

# Other parts and their checks

- evidence-1: checks recover, role
- evidence-2: checks setup, signerlog, signerhas, adminhas
- justification: checks recover, role, grant, roleadmin, adminhas
- action: checks grant, roleadmin, adminhas, signerhas, live
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: the buyer's EIP-712 signature is recovered with ECDSA from (v, r, s)
    {"source": "0x805309828af3df514ab0bef951c34dda2bc2d219", "file": "contracts/ATTNLaunchpad.sol", "line": 791, "has": "return ECDSA.recover(hash, v, r, s);"}
    found: contracts/ATTNLaunchpad.sol lines 791-791: return ECDSA.recover(hash, v, r, s);
- [ok] role: the recovered address must hold the signer role, else the call reverts
    {"source": "0x805309828af3df514ab0bef951c34dda2bc2d219", "file": "contracts/ATTNLaunchpad.sol", "lines": [743, 744], "has": "if (!hasRole(SIGNER_ROLE, signer)) revert Launchpad_InvalidSignature();"}
    found: contracts/ATTNLaunchpad.sol lines 743-744: address signer = _getSigner(roundId, stablecoin, account, amount, _useNonce(account), v, r, s); if (!hasRole(SIGNER_ROLE
- [ok] buy: purchaseTokens checks the signature first
    {"source": "0x805309828af3df514ab0bef951c34dda2bc2d219", "file": "contracts/ATTNLaunchpad.sol", "line": 301, "has": "_verifyAndConsumeNonce(roundId, paymentToken, msg.sender, amount, v, r, s);"}
    found: contracts/ATTNLaunchpad.sol lines 301-301: _verifyAndConsumeNonce(roundId, paymentToken, msg.sender, amount, v, r, s);
- [ok] bridge: the cross-chain purchase entry checks the same signature
    {"source": "0x805309828af3df514ab0bef951c34dda2bc2d219", "file": "contracts/ATTNLaunchpad.sol", "line": 336, "has": "_verifyAndConsumeNonce(roundId, paymentToken, buyer, amount, v, r, s);"}
    found: contracts/ATTNLaunchpad.sol lines 336-336: _verifyAndConsumeNonce(roundId, paymentToken, buyer, amount, v, r, s);
- [ok] ecrecover: the library recovers with the ecrecover precompile only
    {"source": "0x805309828af3df514ab0bef951c34dda2bc2d219", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 148, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 148-148: address signer = ecrecover(hash, v, r, s);
- [ok] grant: the role's admin grants and revokes a role by a direct call
    {"source": "0x805309828af3df514ab0bef951c34dda2bc2d219", "file": "@openzeppelin/contracts/access/AccessControl.sol", "lines": [120, 137], "has": "function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {"}
    found: @openzeppelin/contracts/access/AccessControl.sol lines 120-137: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) { _grantRole(role, account
- [ok] roleadmin: the signer role's admin is DEFAULT_ADMIN_ROLE
    {"call": "0x805309828af3df514ab0bef951c34dda2bc2d219", "fn": "getRoleAdmin(bytes32)(bytes32)", "args": ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70"], "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] adminhas: 0x7a7d...75ff holds DEFAULT_ADMIN_ROLE
    {"call": "0x805309828af3df514ab0bef951c34dda2bc2d219", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x7a7dd8ed65b6e0f0474c5c842a7aa6debd4c75ff"], "is": true}
    found: True
- [ok] newround: 0x7a7d...75ff holds ADMIN_ROLE, which initializeRound requires
    {"call": "0x805309828af3df514ab0bef951c34dda2bc2d219", "fn": "hasRole(bytes32,address)(bool)", "args": ["0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775", "0x7a7dd8ed65b6e0f0474c5c842a7aa6debd4c75ff"], "is": true}
    found: True
- [ok] signerhas: 0x7a7d...75ff holds SIGNER_ROLE
    {"call": "0x805309828af3df514ab0bef951c34dda2bc2d219", "fn": "hasRole(bytes32,address)(bool)", "args": ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70", "0x7a7dd8ed65b6e0f0474c5c842a7aa6debd4c75ff"], "is": true}
    found: True
- [ok] eoa: the signer's account has no code yet
    {"code": "0x7a7dd8ed65b6e0f0474c5c842a7aa6debd4c75ff", "is": "empty"}
    found: empty, 0 bytes
- [ok] live: the signer and admin account has sent transactions, so its key is live
    {"nonce": "0x7a7dd8ed65b6e0f0474c5c842a7aa6debd4c75ff", "min": 210}
    found: 210
- [ok] setup: the setup transaction succeeded through the deployer contract
    {"tx": "0xac345c09f76e0ba2933885e803d275897a318a85d10967f77fd0e856448ed1a2", "to": "0xedfeb770a46f4a5d739a679d1bc0fe2f768ea50d", "ok": true}
    found: block 24,698,963, to 0xedfeb770a46f4a5d739a679d1bc0fe2f768ea50d, succeeded
- [ok] signerlog: the setup block grants the signer role once, to 0x7a7d...75ff
    {"logs": "0x805309828af3df514ab0bef951c34dda2bc2d219", "topic": "0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d", "topics": ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70"], "from": 24698963, "to": 24698963, "count": 1, "has": "0x0000000000000000000000007a7dd8ed65b6e0f0474c5c842a7aa6debd4c75ff"}
    found: 1 logs in blocks 24,698,963 to 24,698,963, the last in block 24,698,963
- [ok] roundlog: the setup transaction initialized round TEST_1774012685297
    {"logs": "0x805309828af3df514ab0bef951c34dda2bc2d219", "topic": "0x3a82016b6af4ec3d4e18ff7878c30b4ef230440e0979423a35998fe3c8e620ce", "from": 24698963, "to": 24698963, "count": 1, "has": "544553545f31373734303132363835323937"}
    found: 1 logs in blocks 24,698,963 to 24,698,963, the last in block 24,698,963
- [ok] round: getRound(TEST_1774012685297), decoded with its ABI: start 1774016285 (2026-03-20), duration 3600 s, sold 0, not paused, not refunded
    {"call": "0x805309828af3df514ab0bef951c34dda2bc2d219", "data": "0xdd2be61d544553545f313737343031323638353239370000000000000000000000000000", "is": "0x0000000000000000000000000000000000000000000000000000000000000020544553545f31373734303132363835323937000000000000000000000000000000000000000000000000000000000000000000000000003635c9adc5dea0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000069bd571d0000000000000000000000000000000000000000000000000000000000000e100000000000000000000000000000000000000000000000000000000069bd652d00000000000000000000000000000000000000000000000000000000000151800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000015180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000020544553545f31373734303132363835323937000000000000000000000000000000000000000000000000000000000000000000000000003635c9adc5dea0000000000000
