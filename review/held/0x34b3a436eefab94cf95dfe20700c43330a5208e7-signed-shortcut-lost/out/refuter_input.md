# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Curve cvcrvUSD gauge holders with real code lose permit, keep approve

Contract: LiquidityGaugeV6 0x34b3a436eefab94cf95dfe20700c43330a5208e7 · project curve
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x34b3a436eefab94cf95dfe20700c43330a5208e7#code)

Why this severity: Breaks only if a holder moves its account to real code, and approve still sets the same allowance.

What happens: This Curve gauge lets a holder set an allowance by an ECDSA-signed permit or by calling approve. Permit is live: the gauge is killed, which only stops CRV emission; nobody holds a deposit at this date. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working.

What the team can do: Tell gauge token holders to call approve instead of permit once their accounts take real code.

Evidence:
- [permit](https://etherscan.io/address/0x34b3a436eefab94cf95dfe20700c43330a5208e7#code) requires ecrecover to return the owner and asks no contract through ERC-1271.
- [approve](https://etherscan.io/address/0x34b3a436eefab94cf95dfe20700c43330a5208e7#code) sets the caller's allowance with no signature.

# Sentences of What happens

- what-1: This Curve gauge lets a holder set an allowance by an ECDSA-signed permit or by calling approve.  (checks: permit-ecdsa, approve)
- what-2: Permit is live: the gauge is killed, which only stops CRV emission; nobody holds a deposit at this date.  (checks: permit-guards, killed, killed-gates, supply, lp-held)
- what-3: A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working.  (checks: permit-ecdsa, no-1271, approve)

# Other parts and their checks

- evidence-1: checks permit-ecdsa, no-1271
- evidence-2: checks approve
- justification: checks permit-ecdsa, approve
- action: checks approve
- whose (users): checks deposit, withdraw
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "curve"}

# The author's checks, as run

- [ok] permit-ecdsa: permit requires the ECDSA-recovered address to equal the owner
    {"source": "0x34b3a436eefab94cf95dfe20700c43330a5208e7", "file": "LiquidityGaugeV6.vy", "line": 573, "has": "assert ecrecover(digest, _v, _r, _s) == _owner"}
    found: LiquidityGaugeV6.vy lines 573-573: assert ecrecover(digest, _v, _r, _s) == _owner # dev: invalid signature
- [ok] permit-guards: permit's only guards before the signature are a non-zero owner and the deadline
    {"source": "0x34b3a436eefab94cf95dfe20700c43330a5208e7", "file": "LiquidityGaugeV6.vy", "lines": [558, 559], "has": "assert block.timestamp <= _deadline"}
    found: LiquidityGaugeV6.vy lines 558-559: assert _owner != empty(address) # dev: invalid owner assert block.timestamp <= _deadline # dev: permit expired
- [ok] approve: approve sets the caller's allowance from a direct call, with no signature
    {"source": "0x34b3a436eefab94cf95dfe20700c43330a5208e7", "file": "LiquidityGaugeV6.vy", "line": 527, "has": "self.allowance[msg.sender][_spender] = _value"}
    found: LiquidityGaugeV6.vy lines 527-527: self.allowance[msg.sender][_spender] = _value
- [ok] no-1271: the runtime code never calls the ERC-1271 isValidSignature selector
    {"selector": "0x34b3a436eefab94cf95dfe20700c43330a5208e7", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] killed: the gauge is marked killed
    {"call": "0x34b3a436eefab94cf95dfe20700c43330a5208e7", "fn": "is_killed()(bool)", "is": "true"}
    found: True
- [ok] killed-gates: when killed, the checkpoint sets the CRV emission rate to 0
    {"source": "0x34b3a436eefab94cf95dfe20700c43330a5208e7", "file": "LiquidityGaugeV6.vy", "lines": [241, 243], "has": "rate = 0"}
    found: LiquidityGaugeV6.vy lines 241-243: if gauge_is_killed: rate = 0 new_rate = 0
- [ok] deposit: deposit pulls the depositor's LP tokens into the gauge
    {"source": "0x34b3a436eefab94cf95dfe20700c43330a5208e7", "file": "LiquidityGaugeV6.vy", "line": 430, "has": "ERC20(self.lp_token).transferFrom(msg.sender, self, _value)"}
    found: LiquidityGaugeV6.vy lines 430-430: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
- [ok] withdraw: withdraw pays the LP tokens back to the depositor that calls it
    {"source": "0x34b3a436eefab94cf95dfe20700c43330a5208e7", "file": "LiquidityGaugeV6.vy", "line": 459, "has": "ERC20(self.lp_token).transfer(msg.sender, _value)"}
    found: LiquidityGaugeV6.vy lines 459-459: ERC20(self.lp_token).transfer(msg.sender, _value)
- [ok] supply: the gauge token's total supply is 0
    {"call": "0x34b3a436eefab94cf95dfe20700c43330a5208e7", "fn": "totalSupply()(uint256)", "is": "0"}
    found: 0
- [ok] lp-held: the gauge holds 0 of its LP token
    {"call": "0x7f6f1e23f6479477d045e2e61f0169f6eb561003", "fn": "balanceOf(address)(uint256)", "args": ["0x34b3a436eefab94cf95dfe20700c43330a5208e7"], "is": "0"}
    found: 0
- [ok] name: the contract names itself a Curve.fi gauge
    {"call": "0x34b3a436eefab94cf95dfe20700c43330a5208e7", "fn": "name()(string)", "is": "Curve.fi cvcrvUSD Gauge Deposit"}
    found: Curve.fi cvcrvUSD Gauge Deposit
