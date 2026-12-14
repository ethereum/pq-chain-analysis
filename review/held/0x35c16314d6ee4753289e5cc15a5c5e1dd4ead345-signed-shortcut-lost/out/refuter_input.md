# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
SY LOOKS Staking holders whose accounts take real code lose permit

Contract: PendleLooksStakingSY 0x35c16314d6ee4753289e5cc15a5c5e1dd4ead345
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x35c16314d6ee4753289e5cc15a5c5e1dd4ead345#code)

Why this severity: A holder moving its account to real code loses permit only; a direct approve keeps working.

What happens: This token lets a holder approve a spender by an ECDSA permit signature or by calling approve itself. Permit is live: no pause guards it, and the pause, off at the block, stops only transfers. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

What the team can do: Approve spenders with a direct approve call instead of permit before moving a holder's account to real code.

Evidence:
- [permit](https://etherscan.io/address/0x35c16314d6ee4753289e5cc15a5c5e1dd4ead345#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes a direct call.

# Sentences of What happens

- what-1: This token lets a holder approve a spender by an ECDSA permit signature or by calling approve itself.  (checks: ecdsa, match, approve)
- what-2: Permit is live: no pause guards it, and the pause, off at the block, stops only transfers.  (checks: paused, pausegate, ecdsa)
- what-3: A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.  (checks: ecdsa, match)

# Other parts and their checks

- evidence-1: checks ecdsa, match, approve
- justification: checks ecdsa, match, approve
- action: checks approve
- whose (users): checks mint, shares, supply
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: permit recovers the signer of the permit with ECDSA
    {"source": "0x35c16314d6ee4753289e5cc15a5c5e1dd4ead345", "file": "contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol", "line": 53, "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol lines 53-53: address signer = ECDSA.recover(hash, v, r, s);
- [ok] match: permit requires the recovered address to be the owner
    {"source": "0x35c16314d6ee4753289e5cc15a5c5e1dd4ead345", "file": "contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol", "line": 54, "has": "require(signer == owner, \"ERC20Permit: invalid signature\");"}
    found: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol lines 54-54: require(signer == owner, "ERC20Permit: invalid signature");
- [ok] approve: approve sets the caller's allowance by a direct call, with no signature
    {"source": "0x35c16314d6ee4753289e5cc15a5c5e1dd4ead345", "file": "contracts/pendle/contracts/core/erc20/PendleERC20.sol", "lines": [145, 147], "has": "_approve(owner, spender, amount);"}
    found: contracts/pendle/contracts/core/erc20/PendleERC20.sol lines 145-147: function approve(address spender, uint256 amount) external virtual override returns (bool) { address owner = _msgSender(
- [ok] pausegate: the pause guards only the token-transfer hook, not permit
    {"source": "0x35c16314d6ee4753289e5cc15a5c5e1dd4ead345", "file": "contracts/pendle/contracts/core/StandardizedYield/SYBase.sol", "lines": [200, 204], "has": "whenNotPaused"}
    found: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol lines 200-204: function _beforeTokenTransfer( address, address, uint256 ) internal virtual override whenNotPaused {}
- [ok] paused: the contract is not paused at the block
    {"call": "0x35c16314d6ee4753289e5cc15a5c5e1dd4ead345", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] nolegacy: the code has no ERC-1271 isValidSignature selector
    {"selector": "0x35c16314d6ee4753289e5cc15a5c5e1dd4ead345", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] mint: a deposit mints SY shares to the depositor's receiver
    {"source": "0x35c16314d6ee4753289e5cc15a5c5e1dd4ead345", "file": "contracts/pendle/contracts/core/StandardizedYield/SYBase.sol", "line": 58, "has": "_mint(receiver, amountSharesOut);"}
    found: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol lines 58-58: _mint(receiver, amountSharesOut);
- [ok] shares: the SY holds 9,063.95 shares in the LOOKS staking contract
    {"call": "0x3ab16af1315dc6c95f83cbf522fecf98d00fd9ba", "fn": "userInfo(address)(uint256)", "args": ["0x35c16314d6ee4753289e5cc15a5c5e1dd4ead345"], "is": "9063948606560875663511"}
    found: 9063948606560875663511
- [ok] supply: holders own 9,063.95 SY shares in total
    {"call": "0x35c16314d6ee4753289e5cc15a5c5e1dd4ead345", "fn": "totalSupply()(uint256)", "is": "9063948606560875663511"}
    found: 9063948606560875663511
- [ok] lastuse: the token emitted one Transfer in blocks 26,124,289 to 26,126,288
    {"logs": "0x35c16314d6ee4753289e5cc15a5c5e1dd4ead345", "topic": "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef", "from": 26124289, "to": 26126288, "count": 1}
    found: 1 logs in blocks 26,124,289 to 26,126,288, the last in block 26,125,288
