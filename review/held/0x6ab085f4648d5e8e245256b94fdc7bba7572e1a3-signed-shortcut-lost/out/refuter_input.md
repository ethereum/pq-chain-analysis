# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Kaname USDC2 vault share permits stop for holders whose accounts take real code

Contract: Vault 0x6ab085f4648d5e8e245256b94fdc7bba7572e1a3
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x7f8ba4c6660ebb491441faa1a2fda8d9b51a5edb#code)

Why this severity: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.

What happens: The vault's shares accept EIP-2612 permit: a holder approves a spender by signature. Under EIP-8151, a holder whose account takes real code loses permit; an EIP-7702 delegation still works. Direct approve sets the same allowance; nothing is locked. At the block its share supply and assets are zero.

What the team can do: Tell share holders to switch from permit to direct approve before moving their accounts to real code.

Evidence:
- [Permit](https://etherscan.io/address/0x7f8ba4c6660ebb491441faa1a2fda8d9b51a5edb#code) recovers the holder through ecrecover and writes the allowance; approve does the same without a signature.
- The [vault](https://etherscan.io/address/0x6ab085f4648d5e8e245256b94fdc7bba7572e1a3#code) is a clone of that implementation and reports zero share supply at the block.
- [The code](https://etherscan.io/address/0x7f8ba4c6660ebb491441faa1a2fda8d9b51a5edb#code) has no ERC-1271 fallback, so a holder with real code has no signed alternative.

# Sentences of What happens

- what-1: The vault's shares accept EIP-2612 permit: a holder approves a spender by signature.  (checks: inherit, permit-sel, permit, permit-eoa)
- what-2: Under EIP-8151, a holder whose account takes real code loses permit; an EIP-7702 delegation still works.  (checks: recover, match, permit-eoa, permit-wrong, no-1271, no-1271-legacy)
- what-3: Direct approve sets the same allowance; nothing is locked.  (checks: approve, approve-sel, direct)
- what-4: At the block its share supply and assets are zero.  (checks: supply, assets)

# Other parts and their checks

- evidence-1: checks permit, recover, match, approve
- evidence-2: checks clone, name, supply
- evidence-3: checks no-1271, no-1271-legacy
- justification: checks permit, recover, match, approve, direct, permit-eoa
- action: checks approve, approve-sel, direct, no-1271
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] inherit: the Vault inherits the ERC20 share token that carries permit and approve
    {"source": "0x7f8ba4c6660ebb491441faa1a2fda8d9b51a5edb", "file": "src/Vault.sol", "line": 34, "has": "contract Vault is ERC20, ReentrancyGuard, OwnableRoles {"}
    found: src/Vault.sol lines 34-34: contract Vault is ERC20, ReentrancyGuard, OwnableRoles {
- [ok] permit-sel: the implementation's runtime code contains the permit function
    {"selector": "0x7f8ba4c6660ebb491441faa1a2fda8d9b51a5edb", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] approve-sel: the implementation's runtime code contains a direct approve function
    {"selector": "0x7f8ba4c6660ebb491441faa1a2fda8d9b51a5edb", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] no-1271: the runtime code has no ERC-1271 isValidSignature selector
    {"selector": "0x7f8ba4c6660ebb491441faa1a2fda8d9b51a5edb", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no-1271-legacy: the runtime code has no legacy ERC-1271 selector
    {"selector": "0x7f8ba4c6660ebb491441faa1a2fda8d9b51a5edb", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] permit: permit builds the digest, calls ecrecover with all gas and stores the allowance
    {"source": "0x7f8ba4c6660ebb491441faa1a2fda8d9b51a5edb", "file": "lib/solady/src/tokens/ERC20.sol", "lines": [389, 469], "has": "let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)"}
    found: lib/solady/src/tokens/ERC20.sol lines 389-469: function permit( address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32 s ) public
- [ok] recover: permit recovers the signer through the ecrecover precompile with all gas
    {"source": "0x7f8ba4c6660ebb491441faa1a2fda8d9b51a5edb", "file": "lib/solady/src/tokens/ERC20.sol", "line": 448, "has": "let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)"}
    found: lib/solady/src/tokens/ERC20.sol lines 448-448: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
- [ok] match: permit reverts unless the recovered address equals the holder named in the call
    {"source": "0x7f8ba4c6660ebb491441faa1a2fda8d9b51a5edb", "file": "lib/solady/src/tokens/ERC20.sol", "lines": [454, 456], "has": "if iszero(eq(mload(returndatasize()), owner)) {"}
    found: lib/solady/src/tokens/ERC20.sol lines 454-456: if iszero(eq(mload(returndatasize()), owner)) { mstore(0x00, 0xddafbaef) // `InvalidPermit()`. revert(0x1c, 0x04)
- [ok] approve: approve stores the caller's own allowance with no signature
    {"source": "0x7f8ba4c6660ebb491441faa1a2fda8d9b51a5edb", "file": "lib/solady/src/tokens/ERC20.sol", "lines": [186, 209], "has": "sstore(keccak256(0x0c, 0x34), amount)"}
    found: lib/solady/src/tokens/ERC20.sol lines 186-209: function approve(address spender, uint256 amount) public virtual returns (bool) { if (_givePermit2InfiniteAllowance()) {
- [ok] permit2: the Vault disables Solady's automatic Permit2 infinite allowance
    {"source": "0x7f8ba4c6660ebb491441faa1a2fda8d9b51a5edb", "file": "src/Vault.sol", "lines": [213, 216], "has": "return false;"}
    found: src/Vault.sol lines 213-216: // Override Solady's permit2 functionality to disable it function _givePermit2InfiniteAllowance() internal view virtual 
- [ok] clone: the runtime code is an EIP-1167 clone delegating to the verified Vault
    {"bytecode": "0x6ab085f4648d5e8e245256b94fdc7bba7572e1a3", "has": "363d3d373d3d3d363d737f8ba4c6660ebb491441faa1a2fda8d9b51a5edb5af43d82803e903d91602b57fd5bf3"}
    found: present in 45 bytes
- [ok] name: the clone reports its own configured share name at the block
    {"call": "0x6ab085f4648d5e8e245256b94fdc7bba7572e1a3", "fn": "name()(string)", "is": "KANAME USDC2"}
    found: KANAME USDC2
- [ok] asset: the clone is configured with USDC as its asset at the block
    {"call": "0x6ab085f4648d5e8e245256b94fdc7bba7572e1a3", "fn": "asset()(address)", "is": "0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48"}
    found: 0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48
- [ok] supply: the vault reports zero shares outstanding at the block
    {"call": "0x6ab085f4648d5e8e245256b94fdc7bba7572e1a3", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] assets: the vault reports zero assets at the block
    {"call": "0x6ab085f4648d5e8e245256b94fdc7bba7572e1a3", "fn": "totalAssets()(uint256)", "is": 0}
    found: 0
- [ok] shutdown: the vault is not shut down at the block
    {"call": "0x6ab085f4648d5e8e245256b94fdc7bba7572e1a3", "fn": "isShutdown()(bool)", "is": false}
    found: False
- [ok] direct: a direct approve call succeeds at the block with no signature
    {"call": "0x6ab085f4648d5e8e245256b94fdc7bba7572e1a3", "fn": "approve(address,uint256)(bool)", "args": ["0x0000000000000000000000000000000000000001", 1], "from": "0x0000000000000000000000000000000000000002", "is": true}
    found: True
- [ok] permit-eoa: a valid EOA permit call succeeds at the block
    {"call": "0x6ab085f4648d5e8e245256b94fdc7bba7572e1a3", "data": "0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b66aafc079ade6a0d0880afe0633ab88dde3bba7619d8bd36720db5c83b06121a6db2d0836872dfa8539c5a2922e92bb4ebee85f456ac03cbfc81468cb1afa979", "from": "0x0000000000000000000000000000000000000003", "is": ""}
    found: 0x
- [ok] permit-wrong: permit reverts when the signature recovers a different address than the named holder
    {"call": "0x6ab085f4648d5e8e245256b94fdc7bba7572e1a3", "data": "0xd505accf0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b66aafc079ade6a0d0880afe0633ab88dde3bba7619d8bd36720db5c83b06121a6db2d0836872dfa8539c5a2922e92bb4ebee85f456ac03cbfc81468cb1afa979", "from": "0x0000000000000000000000000000000000000003", "reverts_with": "0xddafbaef"}
    found: reverted (eth_call: {'message': 'execution reverted', 'data': '0xddafbaef', 'code': 3})
