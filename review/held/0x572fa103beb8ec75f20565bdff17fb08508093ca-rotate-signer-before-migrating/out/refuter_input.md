# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
YUGE sale refuses signatures from its signer once that account has real code

Contract: YugeSale 0x572fa103beb8ec75f20565bdff17fb08508093ca
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x1eca6b8e7a5da3bb39b89188737f35e4fbfc7b2e#code)

Why this severity: Nothing breaks unless the signer's account takes real code, and the administrator can grant the role to a new key.

What happens: The YUGE sale sells YUGE for ETH, USDC or USDT. Each buy or claim needs one ECDSA signature from a signer-role holder; that holder has no code today. If it takes real code (an EIP-7702 delegation still works), the sale refuses its signatures until the administrator grants the role to a new key.

What the team can do: Grant the signer role to a new key before the current signer's account takes real code.

Evidence:
- The [sale's code](https://etherscan.io/address/0x1eca6b8e7a5da3bb39b89188737f35e4fbfc7b2e#code) recovers each signature with ECDSA and counts it only when the recovered account holds the signer role.
- A [buy](https://etherscan.io/tx/0x3ad8eb1b82fc3fe3695284e4201457e46aa3869b268839e44ac1d70a7464b725) on 2026-11-05 took 5 USDT and sent 13,874.78 YUGE; with the signer's role removed, the same call fails the signature check.
- The signer [0x9225283cd170ea88142e62f2c87b833e77b02ef6](https://etherscan.io/address/0x9225283cd170ea88142e62f2c87b833e77b02ef6) has no code and has never sent a transaction; the [administrator](https://etherscan.io/address/0x7c2d90ad0963e6a529cc876c0dbd991ec8ae373b) can grant the role to a new key.

# Sentences of What happens

- what-1: The YUGE sale sells YUGE for ETH, USDC or USDT.  (checks: buy-path, payment-tokens)
- what-2: Each buy or claim needs one ECDSA signature from a signer-role holder; that holder has no code today.  (checks: role-check, ecdsa, min-sigs, signer-role, signer-code)
- what-3: If it takes real code (an EIP-7702 delegation still works), the sale refuses its signatures until the administrator grants the role to a new key.  (checks: ecdsa, grant-role, admin-role, role-admin)

# Other parts and their checks

- evidence-1: checks role-check, ecdsa
- evidence-2: checks tx, buy-call, buy-call-no-role
- evidence-3: checks signer-code, signer-nonce, admin-role, admin-code, grant-role
- justification: checks signer-role, grant-role, admin-role, role-admin
- action: checks grant-role, admin-role, role-admin, admin-code
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] role-check: a recovered signature counts only when that account holds the signer role
    {"source": "0x1eca6b8e7a5da3bb39b89188737f35e4fbfc7b2e", "file": "contracts/YugeSale.sol", "line": 337, "has": "if (hasRole(SIGNER_ROLE, intermediate.signerAddress))"}
    found: contracts/YugeSale.sol lines 337-337: if (hasRole(SIGNER_ROLE, intermediate.signerAddress)) {
- [ok] ecdsa: the claim and the buy branch recover each signature with ECDSA
    {"source": "0x1eca6b8e7a5da3bb39b89188737f35e4fbfc7b2e", "file": "contracts/YugeSale.sol", "lines": [303, 336], "has": "ECDSA.recover("}
    found: contracts/YugeSale.sol lines 303-336: intermediate.signerAddress = isClaim ? ECDSA.recover( _hashTypedDataV4( keccak256( abi.encode( keccak256( "claim(address
- [ok] min-sigs: one signature is enough for a buy or a claim
    {"call": "0x572fa103beb8ec75f20565bdff17fb08508093ca", "fn": "minSignatures()(uint256)", "is": 1}
    found: 1
- [ok] signer-role: 0x9225283cd170ea88142e62f2c87b833e77b02ef6 holds the signer role at the block
    {"call": "0x572fa103beb8ec75f20565bdff17fb08508093ca", "fn": "hasRole(bytes32,address)(bool)", "args": ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70", "0x9225283cd170ea88142e62f2c87b833e77b02ef6"], "is": true}
    found: True
- [ok] signer-code: the signer account has no code at the block, so its signature recovers today
    {"code": "0x9225283cd170ea88142e62f2c87b833e77b02ef6", "is": "empty", "bytes": 0}
    found: empty, 0 bytes
- [ok] signer-nonce: the signer account has never sent a transaction
    {"nonce": "0x9225283cd170ea88142e62f2c87b833e77b02ef6", "is": 0}
    found: 0
- [ok] admin-role: the default admin role is held by 0x7c2d90ad0963e6a529cc876c0dbd991ec8ae373b
    {"call": "0x572fa103beb8ec75f20565bdff17fb08508093ca", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x7c2d90ad0963e6a529cc876c0dbd991ec8ae373b"], "is": true}
    found: True
- [ok] admin-code: the administrator is an account with no code, not a contract
    {"code": "0x7c2d90ad0963e6a529cc876c0dbd991ec8ae373b", "is": "empty", "bytes": 0}
    found: empty, 0 bytes
- [ok] role-admin: the default admin role administers the signer role
    {"call": "0x572fa103beb8ec75f20565bdff17fb08508093ca", "fn": "getRoleAdmin(bytes32)(bytes32)", "args": ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70"], "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] grant-role: the role's admin can grant the signer role to another account
    {"source": "0x1eca6b8e7a5da3bb39b89188737f35e4fbfc7b2e", "file": "@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol", "line": 143, "has": "function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))"}
    found: @openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol lines 143-143: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
- [ok] buy-path: buy takes a payment token and sends YUGE to the buyer
    {"source": "0x1eca6b8e7a5da3bb39b89188737f35e4fbfc7b2e", "file": "contracts/YugeSale.sol", "lines": [204, 254], "has": "function buy("}
    found: contracts/YugeSale.sol lines 204-254: function buy( address paymentToken, uint256 paymentAmount, uint256 withdrawalAmount, uint256 expirationTime, uint256 non
- [ok] payment-tokens: the sale takes ETH, USDC or USDT
    {"call": "0x572fa103beb8ec75f20565bdff17fb08508093ca", "fn": "paymentTokens()(address[3])", "is": ["0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "0xdac17f958d2ee523a2206206994597c13d831ec7"]}
    found: ('0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee', '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48', '0xdac17f958d2ee523a2206206994597c13d831ec7')
- [ok] tx: a real buy went through this proxy on 2026-11-05
    {"tx": "0x3ad8eb1b82fc3fe3695284e4201457e46aa3869b268839e44ac1d70a7464b725", "to": "0x572fa103beb8ec75f20565bdff17fb08508093ca", "ok": true}
    found: block 26,348,876, to 0x572fa103beb8ec75f20565bdff17fb08508093ca, succeeded
- [ok] buy-call: the buy's own signature is accepted just before that transaction
    {"call": "0x572fa103beb8ec75f20565bdff17fb08508093ca", "data": "0x41fa3d82000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000004c4b4000000000000000000000000000000000000000000000000000000c9e792c4ae2000000000000000000000000000000000000000000000000000000006aec82f2000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000417add5b7ac8780b11821ae6137b61a99fa677c0e61c3467b9253f547498ed96e77425670688894b313fef422b463e0156e164342ea92d402557608d39cd9252c81b00000000000000000000000000000000000000000000000000000000000000", "from": "0x18e28c66bdb8da1a1a3293b5f65b64c5f6c47c3d", "at": 26348875, "is": "0x"}
    found: 0x
- [ok] buy-call-no-role: removing that account's signer role makes the same call fail the signature check
    {"call": "0x572fa103beb8ec75f20565bdff17fb08508093ca", "data": "0x41fa3d82000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000004c4b4000000000000000000000000000000000000000000000000000000c9e792c4ae2000000000000000000000000000000000000000000000000000000006aec82f2000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000417add5b7ac8780b11821ae6137b61a99fa677c0e61c3467b9253f547498ed96e77425670688894b313fef422b463e0156e164342ea92d402557608d39cd9252c81b00000000000000000000000000000000000000000000000000000000000000", "from": "0x18e28c66bdb8da1a1a3293b5f65b64c5f6c47c3d", "at": 26348875, "reverts_with": "0xfeb9c08a", "override": {"0x572fa103beb8ec75f20565bdff17fb08508093ca": {"stateDiff": {"0x9b9e269139b0a80741f1fb2730a2b1254dfa6baeca77ce92465816e836cc0e43": "0x0000000000000000000000000000000000000000000000000000000000000000"}}}}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xfeb9c08a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000)
- [ok] no-1271: the code has no ERC-1271 path for an account with real code
    {"selector": "0x1eca6b8e7a5da3bb39b89188737f35e4fbfc7b2e", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] proxy-impl: the proxy runs the YugeSale implementation
    {"storage": "0x572fa103beb8ec75f20565bdff17fb08508093ca", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x1eca6b8e7a5da3bb39b89188737f35e4fbfc7b2e"}
    found: 0x0000000000000000000000001eca6b8e7a5da3bb39b89188737f35e4fbfc7b2e
- [ok] sale-balance: the sale still holds 449,959,394.54 YUGE to sell at the block
    {"call": "0xf13bf93b98b6416b21a2e648be6fce146061e174", "fn": "balanceOf(address)(uint256)", "args": ["0x572fa103beb8ec75f20565bdff17fb08508093ca"], "is": 449959394537185661}
    found: 449959394537185661
- [ok] logs-signer: the proxy's creation block granted the signer role to that account
    {"logs": "0x572fa103beb8ec75f20565bdff17fb08508093ca", "topic": "0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d", "topics": ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70"], "from": 26283879, "to": 26285878, "count": 1, "has": "9225283cd170ea88142e62f2c87b833e77b02ef6"}
    found: 1 logs in blocks 26,283,879 to 26,285,878, the last in block 26,283,879
