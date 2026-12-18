# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
A Timeless vault-token holder whose account takes real code loses permit

Contract: UniswapV3xPYT 0xf7f507b0db5c58d11da3477c9b2025a0e58020a8 · project timeless
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0xf7f507b0db5c58d11da3477c9b2025a0e58020a8#code)

Why this severity: A holder loses only the signed way, and only by moving its own account to real code; the direct call keeps working.

What happens: A Timeless vault token grants allowances without gas: a permit signature must recover to the holder the caller names. A holder whose account takes real code loses permit and must call approve; an EIP-7702 delegation still recovers. The token had no supply and its vault held no asset at the block.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0xf7f507b0db5c58d11da3477c9b2025a0e58020a8#code) sets an allowance only when the signature recovers to the owner argument the caller names.
- [approve](https://etherscan.io/address/0xf7f507b0db5c58d11da3477c9b2025a0e58020a8#code) sets the caller's own allowance without any signature, so the same act stays open by a direct call.

# Sentences of What happens

- what-1: A Timeless vault token grants allowances without gas: a permit signature must recover to the holder the caller names.  (checks: permit-recover, permit-owner, permit-allowance)
- what-2: A holder whose account takes real code loses permit and must call approve; an EIP-7702 delegation still recovers.  (checks: permit-owner, approve-direct)
- what-3: The token had no supply and its vault held no asset at the block.  (checks: supply, asset-holding)

# Other parts and their checks

- evidence-1: checks permit-recover, permit-owner, permit-allowance
- evidence-2: checks approve-direct
- justification: checks permit-owner, approve-direct
- action: checks approve-direct
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "timeless"}

# The author's checks, as run

- [ok] permit-recover: permit recovers the signature with the ecrecover precompile
    {"source": "0xf7f507b0db5c58d11da3477c9b2025a0e58020a8", "file": "UniswapV3xPYT.sol", "line": 130, "has": "address recoveredAddress = ecrecover("}
    found: UniswapV3xPYT.sol lines 130-130: address recoveredAddress = ecrecover(
- [ok] permit-owner: permit accepts only when the recovered address equals the owner argument the caller names, and reverts otherwise
    {"source": "0xf7f507b0db5c58d11da3477c9b2025a0e58020a8", "file": "UniswapV3xPYT.sol", "line": 154, "has": "recoveredAddress == owner"}
    found: UniswapV3xPYT.sol lines 154-154: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
- [ok] permit-allowance: on a match, permit sets that holder's allowance for the spender
    {"source": "0xf7f507b0db5c58d11da3477c9b2025a0e58020a8", "file": "UniswapV3xPYT.sol", "line": 156, "has": "allowance[recoveredAddress][spender] = value"}
    found: UniswapV3xPYT.sol lines 156-156: allowance[recoveredAddress][spender] = value;
- [ok] approve-direct: approve sets the caller's own allowance with no signature
    {"source": "0xf7f507b0db5c58d11da3477c9b2025a0e58020a8", "file": "UniswapV3xPYT.sol", "line": 69, "has": "allowance[msg.sender][spender] = amount"}
    found: UniswapV3xPYT.sol lines 69-69: allowance[msg.sender][spender] = amount;
- [ok] no-1271: the runtime code holds no ERC-1271 isValidSignature selector
    {"selector": "0xf7f507b0db5c58d11da3477c9b2025a0e58020a8", "fn": "isValidSignature(bytes,bytes)(bytes4)", "absent": true}
    found: 0x20c13b0b absent
- [ok] supply: the token had no supply at the block
    {"call": "0xf7f507b0db5c58d11da3477c9b2025a0e58020a8", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] asset-holding: the vault held none of its asset (the pop-USDC PYT) at the block
    {"call": "0xc88a6d96fc61b0ed93968315195f5f92b4f08b57", "fn": "balanceOf(address)(uint256)", "args": ["0xf7f507b0db5c58d11da3477c9b2025a0e58020a8"], "is": 0}
    found: 0
- [ok] team: the token's on-chain name names the Timeless team
    {"call": "0xf7f507b0db5c58d11da3477c9b2025a0e58020a8", "fn": "name()(string)", "is": "Timeless Popcorn USD Coin Vault xPYT"}
    found: Timeless Popcorn USD Coin Vault xPYT
