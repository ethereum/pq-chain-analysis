# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
USLT permit stops for an account that takes real code; approve keeps working

Contract: USLT 0xfc2cd86ff00ebed8799eed86ddea97145d8d473f
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xfc2cd86ff00ebed8799eed86ddea97145d8d473f#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct call still works.

What happens: The USLT token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token has no supply at the block, and its admin can still grant the minting role.

What the team can do: Tell future holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0xfc2cd86ff00ebed8799eed86ddea97145d8d473f#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xfc2cd86ff00ebed8799eed86ddea97145d8d473f#code) sets the caller's own allowance without a signature.
- The [token](https://etherscan.io/address/0xfc2cd86ff00ebed8799eed86ddea97145d8d473f#readContract) has no supply at the block, so no one holds it.

# Sentences of What happens

- what-1: The USLT token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call.  (checks: permit-fn, approve-fn, permit-recover, symbol)
- what-2: A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.  (checks: permit-recover, permit-match, no-1271, no-1271-legacy, ecrecover-builtin)
- what-3: The token has no supply at the block, and its admin can still grant the minting role.  (checks: supply, mint-role, grant-role, admin-role, admin-alive)

# Other parts and their checks

- evidence-1: checks permit-recover, permit-match, no-1271, no-1271-legacy
- evidence-2: checks approve-fn, approve-body
- evidence-3: checks supply
- justification: checks permit-recover, permit-match, approve-body
- action: checks permit-recover, approve-body
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] permit-fn: the code has the permit function
    {"selector": "0xfc2cd86ff00ebed8799eed86ddea97145d8d473f", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] approve-fn: the code has a direct approve
    {"selector": "0xfc2cd86ff00ebed8799eed86ddea97145d8d473f", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] permit-recover: permit recovers the signer with ECDSA
    {"source": "0xfc2cd86ff00ebed8799eed86ddea97145d8d473f", "file": "lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol", "line": 64, "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol lines 64-64: address signer = ECDSA.recover(hash, v, r, s);
- [ok] permit-match: the recovered address must equal the holder named in the call
    {"source": "0xfc2cd86ff00ebed8799eed86ddea97145d8d473f", "file": "lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol", "line": 65, "has": "require(signer == owner, \"ERC20Permit: invalid signature\");"}
    found: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol lines 65-65: require(signer == owner, "ERC20Permit: invalid signature");
- [ok] approve-body: approve sets the caller's own allowance without a signature
    {"source": "0xfc2cd86ff00ebed8799eed86ddea97145d8d473f", "file": "lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol", "lines": [136, 138], "has": "address owner = _msgSender();"}
    found: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol lines 136-138: function approve(address spender, uint256 amount) public virtual override returns (bool) { address owner = _msgSender();
- [ok] no-1271: the code holds no final ERC-1271 isValidSignature selector
    {"bytecode": "0xfc2cd86ff00ebed8799eed86ddea97145d8d473f", "has": "1626ba7e", "absent": true}
    found: absent in 10,326 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0xfc2cd86ff00ebed8799eed86ddea97145d8d473f", "has": "20c13b0b", "absent": true}
    found: absent in 10,326 bytes
- [ok] ecrecover-builtin: the recovery calls the ecrecover builtin, which forwards all gas
    {"source": "0xfc2cd86ff00ebed8799eed86ddea97145d8d473f", "file": "lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol", "line": 139, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol lines 139-139: address signer = ecrecover(hash, v, r, s);
- [ok] supply: the token has no supply at the block
    {"call": "0xfc2cd86ff00ebed8799eed86ddea97145d8d473f", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] symbol: the token's symbol is USLT
    {"call": "0xfc2cd86ff00ebed8799eed86ddea97145d8d473f", "fn": "symbol()(string)", "is": "USLT"}
    found: USLT
- [ok] mint-role: minting needs the minting role
    {"source": "0xfc2cd86ff00ebed8799eed86ddea97145d8d473f", "file": "contracts/USLT.sol", "line": 26, "has": "function mint(address to, uint256 amount) external onlyRole(CONTROLLER_ROLE) {"}
    found: contracts/USLT.sol lines 26-26: function mint(address to, uint256 amount) external onlyRole(CONTROLLER_ROLE) {
- [ok] grant-role: only the admin role can grant a role
    {"source": "0xfc2cd86ff00ebed8799eed86ddea97145d8d473f", "file": "contracts/SingleAdminAccessControl.sol", "line": 41, "has": "function grantRole(bytes32 role, address account) public override onlyRole(DEFAULT_ADMIN_ROLE)"}
    found: contracts/SingleAdminAccessControl.sol lines 41-41: function grantRole(bytes32 role, address account) public override onlyRole(DEFAULT_ADMIN_ROLE) notAdmin(role) {
- [ok] admin-role: the admin account holds the admin role at the block
    {"call": "0xfc2cd86ff00ebed8799eed86ddea97145d8d473f", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x00fb9dca372c5b74dd8a19a947aade35273693c7"], "is": true}
    found: True
- [ok] admin-alive: the admin account has sent transactions by the block
    {"nonce": "0x00fb9dca372c5b74dd8a19a947aade35273693c7", "min": 1}
    found: 57
