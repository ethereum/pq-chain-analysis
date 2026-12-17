# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
TapTapSwap claim signers must be replaced before moving to real code

Contract: TapTapSwap 0x86b738d26d791c76411bd32935416a5a37078abd
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x86b738d26d791c76411bd32935416a5a37078abd#code)

Why this severity: Claims stop when a signer's account takes real code; the admin can grant the role to a new key first.

What happens: TapTapSwap pays its base token, TAP, to a caller who shows a claim signed with ECDSA by a holder of its signer role. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. It holds no TAP at this block, so claims cannot pay until it is refilled.

What the team can do: Grant SIGNER_ROLE to a new key and revoke the old one before a signer's account moves to real code.

Evidence:
- [claim](https://etherscan.io/address/0x86b738d26d791c76411bd32935416a5a37078abd#code) recovers the signer with ecrecover and requires it to hold SIGNER_ROLE before paying.
- [Two accounts](https://etherscan.io/address/0x86b738d26d791c76411bd32935416a5a37078abd#readContract) hold the signer role; one of them is also the only admin.

# Sentences of What happens

- what-1: TapTapSwap pays its base token, TAP, to a caller who shows a claim signed with ECDSA by a holder of its signer role.  (checks: ecdsa, role, claim-transfer, base)
- what-2: A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.  (checks: ecdsa, role)
- what-3: It holds no TAP at this block, so claims cannot pay until it is refilled.  (checks: base, bal)

# Other parts and their checks

- evidence-1: checks ecdsa, role, claim-transfer
- evidence-2: checks signers, signer0, signer1, admin-member
- justification: checks ecdsa, role, grant, admin-member, admin-eoa
- action: checks grant, revoke, admin-member, admin-eoa
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: claim recovers the signer with plain ecrecover
    {"source": "0x86b738d26d791c76411bd32935416a5a37078abd", "file": "/Users/tholder/Documents/web3/taptapswap/contracts/TapTapSwap.sol", "line": 36, "has": "address signer = ecrecover(message, v, r, s);"}
    found: /Users/tholder/Documents/web3/taptapswap/contracts/TapTapSwap.sol lines 36-36: address signer = ecrecover(message, v, r, s);
- [ok] role: the recovered address must hold SIGNER_ROLE
    {"source": "0x86b738d26d791c76411bd32935416a5a37078abd", "file": "/Users/tholder/Documents/web3/taptapswap/contracts/TapTapSwap.sol", "line": 37, "has": "require(hasRole(SIGNER_ROLE, signer), \"Invalid signer\");"}
    found: /Users/tholder/Documents/web3/taptapswap/contracts/TapTapSwap.sol lines 37-37: require(hasRole(SIGNER_ROLE, signer), "Invalid signer");
- [ok] claim-transfer: a valid claim pays the base token to the caller
    {"source": "0x86b738d26d791c76411bd32935416a5a37078abd", "file": "/Users/tholder/Documents/web3/taptapswap/contracts/TapTapSwap.sol", "line": 39, "has": "require(baseToken.transfer(msg.sender, amount));"}
    found: /Users/tholder/Documents/web3/taptapswap/contracts/TapTapSwap.sol lines 39-39: require(baseToken.transfer(msg.sender, amount));
- [ok] grant: the role's admin can grant the signer role to a new key
    {"source": "0x86b738d26d791c76411bd32935416a5a37078abd", "file": "@openzeppelin/contracts/access/AccessControl.sol", "lines": [135, 139], "has": "function grantRole(bytes32 role, address account) public virtual {"}
    found: @openzeppelin/contracts/access/AccessControl.sol lines 135-139: function grantRole(bytes32 role, address account) public virtual { require(hasRole(_roles[role].adminRole, _msgSender())
- [ok] revoke: the role's admin can revoke a signer key
    {"source": "0x86b738d26d791c76411bd32935416a5a37078abd", "file": "@openzeppelin/contracts/access/AccessControl.sol", "lines": [150, 154], "has": "function revokeRole(bytes32 role, address account) public virtual {"}
    found: @openzeppelin/contracts/access/AccessControl.sol lines 150-154: function revokeRole(bytes32 role, address account) public virtual { require(hasRole(_roles[role].adminRole, _msgSender()
- [ok] roleadmin: SIGNER_ROLE is administered by DEFAULT_ADMIN_ROLE
    {"call": "0x86b738d26d791c76411bd32935416a5a37078abd", "fn": "getRoleAdmin(bytes32)(bytes32)", "args": ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70"], "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] admin-count: one account holds DEFAULT_ADMIN_ROLE
    {"call": "0x86b738d26d791c76411bd32935416a5a37078abd", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000"], "is": "1"}
    found: 1
- [ok] admin-member: the admin is 0xcb0510d1…
    {"call": "0x86b738d26d791c76411bd32935416a5a37078abd", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0"], "is": "0xcb0510D1c4eA88CcD1F2395D075Af9e831C2F15d"}
    found: 0xcb0510d1c4ea88ccd1f2395d075af9e831c2f15d
- [ok] admin-eoa: the admin account has no code
    {"code": "0xcb0510d1c4ea88ccd1f2395d075af9e831c2f15d", "is": "empty"}
    found: empty, 0 bytes
- [ok] admin-nonce: the admin account has sent 200 transactions
    {"nonce": "0xcb0510d1c4ea88ccd1f2395d075af9e831c2f15d", "is": 200}
    found: 200
- [ok] signers: two accounts hold SIGNER_ROLE
    {"call": "0x86b738d26d791c76411bd32935416a5a37078abd", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70"], "is": "2"}
    found: 2
- [ok] signer0: the first signer is the admin
    {"call": "0x86b738d26d791c76411bd32935416a5a37078abd", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70", "0"], "is": "0xcb0510D1c4eA88CcD1F2395D075Af9e831C2F15d"}
    found: 0xcb0510d1c4ea88ccd1f2395d075af9e831c2f15d
- [ok] signer1: the second signer is 0x7d93d4cf…
    {"call": "0x86b738d26d791c76411bd32935416a5a37078abd", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70", "1"], "is": "0x7D93D4CF3BEac27f1D84587f22925003FF753Fa1"}
    found: 0x7d93d4cf3beac27f1d84587f22925003ff753fa1
- [ok] signer1-eoa: the second signer has no code
    {"code": "0x7d93d4cf3beac27f1d84587f22925003ff753fa1", "is": "empty"}
    found: empty, 0 bytes
- [ok] zero: the zero address is not a signer
    {"call": "0x86b738d26d791c76411bd32935416a5a37078abd", "fn": "hasRole(bytes32,address)(bool)", "args": ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70", "0x0000000000000000000000000000000000000000"], "is": "false"}
    found: False
- [ok] base: the base token is 0x7f1f2d3d…
    {"call": "0x86b738d26d791c76411bd32935416a5a37078abd", "fn": "getBaseToken()(address)", "is": "0x7f1F2D3dFa99678675ECE1C243d3f7bC3746db5D"}
    found: 0x7f1f2d3dfa99678675ece1c243d3f7bc3746db5d
- [ok] base-sym: the base token's symbol is TAP
    {"call": "0x7f1f2d3dfa99678675ece1c243d3f7bc3746db5d", "fn": "symbol()(string)", "is": "TAP"}
    found: TAP
- [ok] bal: the contract holds no TAP
    {"call": "0x7f1f2d3dfa99678675ece1c243d3f7bc3746db5d", "fn": "balanceOf(address)(uint256)", "args": ["0x86b738d26d791c76411bd32935416a5a37078abd"], "is": "0"}
    found: 0
- [ok] drain: an admin can take the base token out without a signature
    {"source": "0x86b738d26d791c76411bd32935416a5a37078abd", "file": "/Users/tholder/Documents/web3/taptapswap/contracts/TapTapSwap.sol", "lines": [59, 62], "has": "require(hasRole(DEFAULT_ADMIN_ROLE, msg.sender), \"Caller is not an admin\");"}
    found: /Users/tholder/Documents/web3/taptapswap/contracts/TapTapSwap.sol lines 59-62: function drain() external { require(hasRole(DEFAULT_ADMIN_ROLE, msg.sender), "Caller is not an admin"); require(baseToke
