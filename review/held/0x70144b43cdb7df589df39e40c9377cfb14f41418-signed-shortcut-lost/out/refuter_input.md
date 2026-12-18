# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
USDTZ holders whose accounts take real code lose permit

Contract: MyToken 0x70144b43cdb7df589df39e40c9377cfb14f41418
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x70144b43cdb7df589df39e40c9377cfb14f41418#code)

Why this severity: A holder loses only the signed permit path, and only by moving its own account to real code; approve still works.

What happens: MyToken is an ERC-20 token: permit recovers the signer with ECDSA, requires it to equal the holder named in the call, and sets the allowance. A holder whose account takes real code loses permit; approve still sets the same allowance. The token has no supply at the block; its bridge can still mint.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x70144b43cdb7df589df39e40c9377cfb14f41418#code) recovers the signer with ECDSA and requires it to equal the named holder before setting the allowance.
- [approve](https://etherscan.io/address/0x70144b43cdb7df589df39e40c9377cfb14f41418#code) sets the caller's own allowance without a signature, so the same act stays open by a direct call.

# Sentences of What happens

- what-1: MyToken is an ERC-20 token: permit recovers the signer with ECDSA, requires it to equal the holder named in the call, and sets the allowance.  (checks: name, permit-fn, permit-recover, ecrecover, permit-match, permit-sets)
- what-2: A holder whose account takes real code loses permit; approve still sets the same allowance.  (checks: permit-recover, ecrecover, permit-match, approve-fn, approve-direct)
- what-3: The token has no supply at the block; its bridge can still mint.  (checks: supply, bridge, bridge-mint, bridge-check)

# Other parts and their checks

- evidence-1: checks permit-fn, permit-recover, ecrecover, permit-match, permit-sets
- evidence-2: checks approve-fn, approve-direct
- justification: checks ecrecover, permit-match, approve-direct
- action: checks permit-recover, ecrecover, permit-match, approve-direct
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] code: the address runs 10,503 bytes of contract code
    {"code": "0x70144b43cdb7df589df39e40c9377cfb14f41418", "is": "contract", "bytes": 10503}
    found: contract, 10,503 bytes
- [ok] name: the token's name is MyToken
    {"call": "0x70144b43cdb7df589df39e40c9377cfb14f41418", "fn": "name()(string)", "is": "MyToken"}
    found: MyToken
- [ok] symbol: the token's symbol is USDTZ
    {"call": "0x70144b43cdb7df589df39e40c9377cfb14f41418", "fn": "symbol()(string)", "is": "USDTZ"}
    found: USDTZ
- [ok] permit-fn: the deployed code has the permit function
    {"selector": "0x70144b43cdb7df589df39e40c9377cfb14f41418", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] permit-recover: permit recovers the signer with ECDSA
    {"source": "0x70144b43cdb7df589df39e40c9377cfb14f41418", "file": "@openzeppelin/contracts@5.7.0/token/ERC20/extensions/ERC20Permit.sol", "line": 59, "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: @openzeppelin/contracts@5.7.0/token/ERC20/extensions/ERC20Permit.sol lines 59-59: address signer = ECDSA.recover(hash, v, r, s);
- [ok] ecrecover: ECDSA.recover calls the ecrecover precompile
    {"source": "0x70144b43cdb7df589df39e40c9377cfb14f41418", "file": "@openzeppelin/contracts@5.7.0/utils/cryptography/ECDSA.sol", "line": 190, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts@5.7.0/utils/cryptography/ECDSA.sol lines 190-190: address signer = ecrecover(hash, v, r, s);
- [ok] permit-match: permit requires the recovered address to equal the holder named in the call
    {"source": "0x70144b43cdb7df589df39e40c9377cfb14f41418", "file": "@openzeppelin/contracts@5.7.0/token/ERC20/extensions/ERC20Permit.sol", "line": 60, "has": "if (signer != owner) {"}
    found: @openzeppelin/contracts@5.7.0/token/ERC20/extensions/ERC20Permit.sol lines 60-60: if (signer != owner) {
- [ok] permit-sets: on a match permit sets the holder's allowance for the spender
    {"source": "0x70144b43cdb7df589df39e40c9377cfb14f41418", "file": "@openzeppelin/contracts@5.7.0/token/ERC20/extensions/ERC20Permit.sol", "line": 64, "has": "_approve(owner, spender, value);"}
    found: @openzeppelin/contracts@5.7.0/token/ERC20/extensions/ERC20Permit.sol lines 64-64: _approve(owner, spender, value);
- [ok] approve-fn: the deployed code has approve
    {"selector": "0x70144b43cdb7df589df39e40c9377cfb14f41418", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] approve-direct: approve sets the caller's own allowance by direct call
    {"source": "0x70144b43cdb7df589df39e40c9377cfb14f41418", "file": "@openzeppelin/contracts@5.7.0/token/ERC20/ERC20.sol", "lines": [120, 124], "has": "function approve(address spender, uint256 value) public virtual returns (bool)"}
    found: @openzeppelin/contracts@5.7.0/token/ERC20/ERC20.sol lines 120-124: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender(); _approve(
- [ok] no-1271: the runtime code has no ERC-1271 isValidSignature selector
    {"selector": "0x70144b43cdb7df589df39e40c9377cfb14f41418", "fn": "isValidSignature(bytes,bytes)(bytes4)", "absent": true}
    found: 0x20c13b0b absent
- [ok] no-1271-legacy: the runtime code has no legacy isValidSignature selector
    {"bytecode": "0x70144b43cdb7df589df39e40c9377cfb14f41418", "has": "20c13b0b", "absent": true}
    found: absent in 10,503 bytes
- [ok] supply: the token has no supply at the block
    {"call": "0x70144b43cdb7df589df39e40c9377cfb14f41418", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] bridge: the stored bridge address is 0x4be3...
    {"call": "0x70144b43cdb7df589df39e40c9377cfb14f41418", "fn": "tokenBridge()(address)", "is": "0x4be35ec329343d7d9f548d42b0f8c17fffe07db4"}
    found: 0x4be35ec329343d7d9f548d42b0f8c17fffe07db4
- [ok] bridge-code: the bridge address has no contract code
    {"code": "0x4be35ec329343d7d9f548d42b0f8c17fffe07db4", "is": "empty"}
    found: empty, 0 bytes
- [ok] bridge-mint: crosschainMint mints tokens and is restricted to the stored bridge
    {"source": "0x70144b43cdb7df589df39e40c9377cfb14f41418", "file": "@openzeppelin/contracts@5.7.0/token/ERC20/extensions/draft-ERC20Bridgeable.sol", "lines": [31, 32], "has": "function crosschainMint(address to, uint256 value) public virtual override onlyTokenBridge { _mint(to, value);"}
    found: @openzeppelin/contracts@5.7.0/token/ERC20/extensions/draft-ERC20Bridgeable.sol lines 31-32: function crosschainMint(address to, uint256 value) public virtual override onlyTokenBridge { _mint(to, value);
- [ok] bridge-check: the bridge check accepts only the stored tokenBridge
    {"source": "0x70144b43cdb7df589df39e40c9377cfb14f41418", "file": "USDTZ.sol", "line": 30, "has": "if (caller != tokenBridge) revert Unauthorized();"}
    found: USDTZ.sol lines 30-30: if (caller != tokenBridge) revert Unauthorized();
- [ok] owner: the owner at the block is 0xc659...
    {"call": "0x70144b43cdb7df589df39e40c9377cfb14f41418", "fn": "owner()(address)", "is": "0xc659bff99626dac6f212449e8dbcf266d6ff609a"}
    found: 0xc659bff99626dac6f212449e8dbcf266d6ff609a
- [ok] set-bridge: the owner can replace the bridge address
    {"source": "0x70144b43cdb7df589df39e40c9377cfb14f41418", "file": "USDTZ.sol", "line": 33, "has": "function setTokenBridge(address tokenBridge_) public onlyOwner"}
    found: USDTZ.sol lines 33-33: function setTokenBridge(address tokenBridge_) public onlyOwner {
