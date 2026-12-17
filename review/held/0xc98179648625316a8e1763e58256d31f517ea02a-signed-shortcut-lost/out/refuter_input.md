# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Curve gauge holders whose accounts take real code lose permit

Contract: LiquidityGaugeV6 0xc98179648625316a8e1763e58256d31f517ea02a · project curve
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 13 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xc98179648625316a8e1763e58256d31f517ea02a#code)

Why this severity: Only the signed permit is lost, and only when a holder's account takes real code; the direct approve still works.

What happens: This Curve gauge lets a holder approve a spender by signed permit or by a direct approve call. A holder whose account takes real code loses permit; EIP-7702 delegation still recovers. Approve still works, so nothing is locked. The live gauge holds 41,021.8 ynRWAx/USD LP tokens deposited by users.

What the team can do: Tell depositors that permit stops once their account takes real code; a direct approve call from the account still works.

Evidence:
- [permit](https://etherscan.io/address/0xc98179648625316a8e1763e58256d31f517ea02a#code) approves only when ECDSA recovery returns the owner; it never asks the owner's code.
- [approve](https://etherscan.io/address/0xc98179648625316a8e1763e58256d31f517ea02a#code) sets the caller's own allowance without any signature.

# Sentences of What happens

- what-1: This Curve gauge lets a holder approve a spender by signed permit or by a direct approve call.  (checks: ecdsa, approve)
- what-2: A holder whose account takes real code loses permit; EIP-7702 delegation still recovers.  (checks: ecdsa, no1271, deadline)
- what-3: Approve still works, so nothing is locked.  (checks: approve)
- what-4: The live gauge holds 41,021.8 ynRWAx/USD LP tokens deposited by users.  (checks: supply, lpbal, killed)

# Other parts and their checks

- evidence-1: checks ecdsa, no1271
- evidence-2: checks approve
- justification: checks ecdsa, approve
- action: checks approve
- whose (users): checks lpbal, deposit
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "curve"}

# The author's checks, as run

- [ok] ecdsa: permit accepts the signature only if ECDSA recovery returns the owner argument
    {"source": "0xc98179648625316a8e1763e58256d31f517ea02a", "file": "LiquidityGaugeV6.vy", "line": 573, "has": "assert ecrecover(digest, _v, _r, _s) == _owner"}
    found: LiquidityGaugeV6.vy lines 573-573: assert ecrecover(digest, _v, _r, _s) == _owner # dev: invalid signature
- [ok] deadline: the only guards before the recovery are a non-zero owner and a deadline
    {"source": "0xc98179648625316a8e1763e58256d31f517ea02a", "file": "LiquidityGaugeV6.vy", "lines": [558, 559], "has": "assert block.timestamp <= _deadline"}
    found: LiquidityGaugeV6.vy lines 558-559: assert _owner != empty(address) # dev: invalid owner assert block.timestamp <= _deadline # dev: permit expired
- [ok] approve: approve sets the caller's allowance by a direct call
    {"source": "0xc98179648625316a8e1763e58256d31f517ea02a", "file": "LiquidityGaugeV6.vy", "lines": [514, 527], "has": "self.allowance[msg.sender][_spender] = _value"}
    found: LiquidityGaugeV6.vy lines 514-527: def approve(_spender : address, _value : uint256) -> bool: """ @notice Approve the passed address to transfer the specif
- [ok] no1271: the runtime code holds no ERC-1271 isValidSignature selector, in neither its plain nor its shifted form
    {"selector": "0xc98179648625316a8e1763e58256d31f517ea02a", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] gas: the recovery is a STATICCALL to address 1 with all remaining gas, not a fixed amount
    {"bytecode": "0xc98179648625316a8e1763e58256d31f517ea02a", "has": "60015afa"}
    found: present in 10,725 bytes
- [ok] team: the verified source names Curve as its author
    {"source": "0xc98179648625316a8e1763e58256d31f517ea02a", "file": "LiquidityGaugeV6.vy", "line": 6, "has": "@author Curve.Fi"}
    found: LiquidityGaugeV6.vy lines 6-6: @author Curve.Fi
- [ok] lp: this gauge is the ynRWAx/USD pool's gauge
    {"call": "0xc98179648625316a8e1763e58256d31f517ea02a", "fn": "name()(string)", "is": "Curve.fi ynRWAx/USD Gauge Deposit"}
    found: Curve.fi ynRWAx/USD Gauge Deposit
- [ok] supply: 41,021.818771469182044976 gauge tokens (18 decimals) are minted, so the gauge is in use
    {"call": "0xc98179648625316a8e1763e58256d31f517ea02a", "fn": "totalSupply()(uint256)", "is": 41021818771469182044976}
    found: 41021818771469182044976
- [ok] lpbal: the gauge holds 41,021.818771469182044976 of its pool's 18-decimal LP token, the depositors' deposits
    {"call": "0xf05bc5c38a8f5e3d98c72f11bc59e713f8a32228", "fn": "balanceOf(address)(uint256)", "args": ["0xc98179648625316a8e1763e58256d31f517ea02a"], "is": 41021818771469182044976}
    found: 41021818771469182044976
- [ok] killed: the gauge is not killed at the block
    {"call": "0xc98179648625316a8e1763e58256d31f517ea02a", "fn": "is_killed()(bool)", "is": false}
    found: False
- [ok] version: the code that runs reports the verified source's version
    {"call": "0xc98179648625316a8e1763e58256d31f517ea02a", "fn": "version()(string)", "is": "v6.1.0"}
    found: v6.1.0
- [ok] deposit: deposit pulls the depositor's own LP tokens into the gauge
    {"source": "0xc98179648625316a8e1763e58256d31f517ea02a", "file": "LiquidityGaugeV6.vy", "line": 430, "has": "ERC20(self.lp_token).transferFrom(msg.sender, self, _value)"}
    found: LiquidityGaugeV6.vy lines 430-430: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
