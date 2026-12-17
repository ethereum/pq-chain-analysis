# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Harbor pool's permit stops for depositors whose accounts take real code

Contract: StabilityPool_v3 0x0d3af830c0ac64047a69950fd7be543d89d3b2dd
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 6 transactions in 90 days
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x5cd7484902341a8c1404469e27c94ce185c3cfc9#code)

Why this severity: A holder loses only the signed way, and only by moving their account to real code; the direct call still works.

What happens: The pool is an ERC20 token: a holder approves a spender by signed permit or direct approve call. Permit recovers the owner's signature and reverts unless it returns the owner. A holder whose account takes real code loses permit and keeps the direct approve; the token had no supply at the block.

What the team can do: Tell depositors that permit stops for accounts that take real code; a direct approve call keeps working, as does an EIP-7702 delegation.

Evidence:
- [Permit](https://etherscan.io/address/0x5cd7484902341a8c1404469e27c94ce185c3cfc9#code) recovers the signature with the precompile and reverts unless the result is the owner's address.
- [approve](https://etherscan.io/address/0x5cd7484902341a8c1404469e27c94ce185c3cfc9#code) sets the caller's own allowance without a signature.
- The pool's [supply](https://etherscan.io/address/0x0d3af830c0ac64047a69950fd7be543d89d3b2dd) was zero at the block: no shares were outstanding.

# Sentences of What happens

- what-1: The pool is an ERC20 token: a holder approves a spender by signed permit or direct approve call.  (checks: surface, permit-sel, approve-sel)
- what-2: Permit recovers the owner's signature and reverts unless it returns the owner.  (checks: permit-ec, permit-cmp)
- what-3: A holder whose account takes real code loses permit and keeps the direct approve; the token had no supply at the block.  (checks: permit-ec, no-1271, approve-fn, supply)

# Other parts and their checks

- evidence-1: checks permit-ec, permit-cmp, no-1271
- evidence-2: checks approve-fn, approve-store
- evidence-3: checks supply
- justification: checks permit-ec, permit-cmp, no-1271, approve-fn
- action: checks permit-ec, permit-cmp, approve-fn
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] surface: the pool's approve, permit, nonces and domain separator come from Solady's ERC20
    {"source": "0x5cd7484902341a8c1404469e27c94ce185c3cfc9", "file": "src/minter/StabilityPool_v3.sol", "line": 848, "has": "allowance, approve, permit, nonces, DOMAIN_SEPARATOR"}
    found: src/minter/StabilityPool_v3.sol lines 848-848: // allowance, approve, permit, nonces, DOMAIN_SEPARATOR, _spendAllowance, _approve —
- [ok] permit-ec: permit recovers the signature with the ecrecover precompile, giving it all the gas
    {"source": "0x5cd7484902341a8c1404469e27c94ce185c3cfc9", "file": "lib/solady/src/tokens/ERC20.sol", "line": 448, "has": "staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)"}
    found: lib/solady/src/tokens/ERC20.sol lines 448-448: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
- [ok] permit-cmp: permit reverts unless the recovered address equals the owner argument
    {"source": "0x5cd7484902341a8c1404469e27c94ce185c3cfc9", "file": "lib/solady/src/tokens/ERC20.sol", "line": 454, "has": "if iszero(eq(mload(returndatasize()), owner)) {"}
    found: lib/solady/src/tokens/ERC20.sol lines 454-454: if iszero(eq(mload(returndatasize()), owner)) {
- [ok] approve-fn: approve is a public function on the share token
    {"source": "0x5cd7484902341a8c1404469e27c94ce185c3cfc9", "file": "lib/solady/src/tokens/ERC20.sol", "line": 186, "has": "function approve(address spender, uint256 amount) public virtual returns (bool)"}
    found: lib/solady/src/tokens/ERC20.sol lines 186-186: function approve(address spender, uint256 amount) public virtual returns (bool) {
- [ok] approve-store: approve stores the allowance it computes from the caller's own address
    {"source": "0x5cd7484902341a8c1404469e27c94ce185c3cfc9", "file": "lib/solady/src/tokens/ERC20.sol", "lines": [202, 203], "has": "sstore(keccak256(0x0c, 0x34), amount)"}
    found: lib/solady/src/tokens/ERC20.sol lines 202-203: mstore(0x00, caller()) sstore(keccak256(0x0c, 0x34), amount)
- [ok] permit-sel: the deployed code has permit
    {"selector": "0x5cd7484902341a8c1404469e27c94ce185c3cfc9", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] approve-sel: the deployed code has approve
    {"selector": "0x5cd7484902341a8c1404469e27c94ce185c3cfc9", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] no-1271: the deployed code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x5cd7484902341a8c1404469e27c94ce185c3cfc9", "has": "1626ba7e", "absent": true}
    found: absent in 23,406 bytes
- [ok] no-1271-legacy: the deployed code holds no legacy isValidSignature selector
    {"bytecode": "0x5cd7484902341a8c1404469e27c94ce185c3cfc9", "has": "20c13b0b", "absent": true}
    found: absent in 23,406 bytes
- [ok] no-1271-shifted: the deployed code holds no shifted-form ERC-1271 selector constant either
    {"bytecode": "0x5cd7484902341a8c1404469e27c94ce185c3cfc9", "has": "0b135d3f", "absent": true}
    found: absent in 23,406 bytes
- [ok] deposit-in: a deposit pulls the pool's asset token from the sender
    {"source": "0x5cd7484902341a8c1404469e27c94ce185c3cfc9", "file": "src/minter/StabilityPool_v3.sol", "line": 453, "has": "IERC20(ASSET_TOKEN).safeTransferFrom(sender, address(this), assetsDeposited);"}
    found: src/minter/StabilityPool_v3.sol lines 453-453: IERC20(ASSET_TOKEN).safeTransferFrom(sender, address(this), assetsDeposited);
- [ok] mint-out: the deposit credits the receiver's balance as a mint of the share token
    {"source": "0x5cd7484902341a8c1404469e27c94ce185c3cfc9", "file": "src/minter/StabilityPool_v3.sol", "line": 482, "has": "emit Transfer(address(0), receiver, assetsDeposited);"}
    found: src/minter/StabilityPool_v3.sol lines 482-482: emit Transfer(address(0), receiver, assetsDeposited);
- [ok] supply: the share token had no supply at this address
    {"call": "0x0d3af830c0ac64047a69950fd7be543d89d3b2dd", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] floor: the pool's minimum supply: one deposit of this size reopens the pool
    {"call": "0x0d3af830c0ac64047a69950fd7be543d89d3b2dd", "fn": "MIN_TOTAL_ASSET_SUPPLY()(uint256)", "is": 1000000000000000000}
    found: 1000000000000000000
- [ok] ds: the deployed pool computes permit's domain separator
    {"call": "0x0d3af830c0ac64047a69950fd7be543d89d3b2dd", "fn": "DOMAIN_SEPARATOR()(bytes32)", "is": "0x93161baed28abe630b27a3c36c9e798e2335644bd0e989dbdc51066955bfdbc2"}
    found: 0x93161baed28abe630b27a3c36c9e798e2335644bd0e989dbdc51066955bfdbc2
- [ok] name: the pool names itself a Harbor stability pool
    {"call": "0x0d3af830c0ac64047a69950fd7be543d89d3b2dd", "fn": "name()(string)", "is": "Harbor stability pool: haEUR (hsSTETH)"}
    found: Harbor stability pool: haEUR (hsSTETH)
- [ok] eth-zero: the pool holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x0d3af830c0ac64047a69950fd7be543d89d3b2dd"], "is": 0}
    found: 0
- [ok] asset-token: the address of the asset token the pool's deposits pull in
    {"call": "0x0d3af830c0ac64047a69950fd7be543d89d3b2dd", "fn": "ASSET_TOKEN()(address)", "is": "0x8415371e36bee02b99059c30049f4bbfe8e55785"}
    found: 0x8415371e36bee02b99059c30049f4bbfe8e55785
- [ok] asset-balance: the pool held none of its asset token at the block
    {"call": "0x8415371e36bee02b99059c30049f4bbfe8e55785", "fn": "balanceOf(address)(uint256)", "args": ["0x0d3af830c0ac64047a69950fd7be543d89d3b2dd"], "is": 0}
    found: 0
