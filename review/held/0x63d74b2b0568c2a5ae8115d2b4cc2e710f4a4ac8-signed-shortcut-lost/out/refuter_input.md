# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
usPEG holders whose accounts take real code lose permit

Contract: UspegToken 0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct call still works.

What happens: The usPEG token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The token is in use: its supply at the block is 10,000 usPEG.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8#code) calls the ecrecover precompile and reverts unless the result is the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8#code) sets the caller's own allowance without a signature.
- The token is in use: its [supply](https://etherscan.io/address/0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8) is 10,000 usPEG at the block.

# Sentences of What happens

- what-1: The usPEG token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call.  (checks: permit-fn, permit-body, recover, match, approve-fn, approve-sets, symbol)
- what-2: A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.  (checks: permit-fn, recover, match, no-1271, no-1271-legacy)
- what-3: The token is in use: its supply at the block is 10,000 usPEG.  (checks: supply, symbol, pool, holders, uspegs)

# Other parts and their checks

- evidence-1: checks permit-body, recover, match, no-1271, no-1271-legacy
- evidence-2: checks approve-fn, approve-sets
- evidence-3: checks supply, symbol, pool, holders, uspegs
- justification: checks permit-fn, recover, match, approve-fn, approve-sets, no-1271, no-1271-legacy
- action: checks permit-fn, recover, match, approve-fn, approve-sets
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] permit-fn: the runtime code has the permit function
    {"selector": "0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] permit-body: permit is defined here
    {"source": "0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8", "file": "solady/src/tokens/ERC20.sol", "line": 389, "has": "function permit("}
    found: solady/src/tokens/ERC20.sol lines 389-389: function permit(
- [ok] recover: permit calls the ecrecover precompile with all remaining gas
    {"source": "0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8", "file": "solady/src/tokens/ERC20.sol", "line": 448, "has": "let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)"}
    found: solady/src/tokens/ERC20.sol lines 448-448: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
- [ok] match: the recovered address must equal the holder, else permit reverts
    {"source": "0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8", "file": "solady/src/tokens/ERC20.sol", "lines": [449, 456], "has": "if iszero(eq(mload(returndatasize()), owner))"}
    found: solady/src/tokens/ERC20.sol lines 449-456: // If the ecrecover fails, the returndatasize will be 0x00, // `owner` will be checked if it equals the hash at 0x00, //
- [ok] approve-fn: the runtime code has a direct approve
    {"selector": "0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] approve-sets: approve stores an allowance for the caller with no signature
    {"source": "0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8", "file": "solady/src/tokens/ERC20.sol", "lines": [198, 203], "has": "mstore(0x00, caller()) sstore(keccak256(0x0c, 0x34), amount)"}
    found: solady/src/tokens/ERC20.sol lines 198-203: assembly { // Compute the allowance slot and store the amount. mstore(0x20, spender) mstore(0x0c, _ALLOWANCE_SLOT_SEED) 
- [ok] no-1271: the runtime code has no final ERC-1271 isValidSignature selector
    {"bytecode": "0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8", "has": "1626ba7e", "absent": true}
    found: absent in 8,757 bytes
- [ok] no-1271-legacy: the runtime code has no legacy ERC-1271 isValidSignature selector
    {"bytecode": "0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8", "has": "20c13b0b", "absent": true}
    found: absent in 8,757 bytes
- [ok] supply: the token has 10,000 usPEG in supply at this address
    {"call": "0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8", "fn": "totalSupply()(uint256)", "is": 10000000000000000000000}
    found: 10000000000000000000000
- [ok] symbol: the token's symbol is usPEG
    {"call": "0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8", "fn": "symbol()(string)", "is": "usPEG"}
    found: usPEG
- [ok] holders: 34 addresses hold usPEG collectibles at the block
    {"call": "0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8", "fn": "holdersCount()(uint256)", "is": 34}
    found: 34
- [ok] uspegs: 408 collectibles are minted at the block
    {"call": "0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8", "fn": "uspegsTotalCount()(uint256)", "is": 408}
    found: 408
- [ok] pool: the pool is set, so the token is started
    {"call": "0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8", "fn": "pool()(address)", "is": "0x000000000004444c5dc75cb358380d2e3de08a90"}
    found: 0x000000000004444c5dc75cb358380d2e3de08a90
- [ok] owner-setters: the owner functions in this contract only set the hook and providers
    {"source": "0x63d74b2b0568c2a5ae8115d2b4cc2e710f4a4ac8", "file": "src/contracts/token/UspegToken.sol", "lines": [139, 149], "has": "function setHook(address newHook) external onlyOwner"}
    found: src/contracts/token/UspegToken.sol lines 139-149: function setHook(address newHook) external onlyOwner { hook = newHook; } function setImageParamsProvider(address provide
