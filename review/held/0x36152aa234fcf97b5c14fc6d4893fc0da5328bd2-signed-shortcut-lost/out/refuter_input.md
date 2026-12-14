# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Gauge token holders whose accounts take real code lose permit

Contract: LiquidityGaugeV6 0x36152aa234fcf97b5c14fc6d4893fc0da5328bd2 · project curve
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x36152aa234fcf97b5c14fc6d4893fc0da5328bd2#code)

Why this severity: Breaks only if a holder moves its account to real code; that holder can still call approve directly.

What happens: This Curve gauge for the USD3rgUSD pool accepts a permit only as an ECDSA signature of the token holder. A holder whose account takes real code loses permit, not approve; an EIP-7702 delegation keeps working. Permit is open, but nothing is staked at the block.

What the team can do: Tell holders to set allowances with approve, not permit, once their accounts take real code.

Evidence:
- [permit](https://etherscan.io/address/0x36152aa234fcf97b5c14fc6d4893fc0da5328bd2#code) requires that ecrecover of the signed digest equals the owner, with no ERC-1271 call.
- [approve](https://etherscan.io/address/0x36152aa234fcf97b5c14fc6d4893fc0da5328bd2#code) sets the caller's allowance directly, without a signature.

# Sentences of What happens

- what-1: This Curve gauge for the USD3rgUSD pool accepts a permit only as an ECDSA signature of the token holder.  (checks: ecdsa, curve, lp, lpsym)
- what-2: A holder whose account takes real code loses permit, not approve; an EIP-7702 delegation keeps working.  (checks: ecdsa, approve)
- what-3: Permit is open, but nothing is staked at the block.  (checks: supply, killed, killgate)

# Other parts and their checks

- evidence-1: checks ecdsa
- evidence-2: checks approve
- justification: checks ecdsa, approve
- action: checks ecdsa, approve
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "curve"}

# The author's checks, as run

- [ok] ecdsa: permit accepts only an ECDSA signature that recovers the owner
    {"source": "0x36152aa234fcf97b5c14fc6d4893fc0da5328bd2", "file": "LiquidityGaugeV6.vy", "line": 573, "has": "assert ecrecover(digest, _v, _r, _s) == _owner"}
    found: LiquidityGaugeV6.vy lines 573-573: assert ecrecover(digest, _v, _r, _s) == _owner # dev: invalid signature
- [ok] approve: approve sets the caller's own allowance without a signature
    {"source": "0x36152aa234fcf97b5c14fc6d4893fc0da5328bd2", "file": "LiquidityGaugeV6.vy", "line": 527, "has": "self.allowance[msg.sender][_spender] = _value"}
    found: LiquidityGaugeV6.vy lines 527-527: self.allowance[msg.sender][_spender] = _value
- [ok] curve: the verified source names Curve as its author
    {"source": "0x36152aa234fcf97b5c14fc6d4893fc0da5328bd2", "file": "LiquidityGaugeV6.vy", "line": 6, "has": "@author Curve.Fi"}
    found: LiquidityGaugeV6.vy lines 6-6: @author Curve.Fi
- [ok] lp: the gauge stakes the LP token at 0xde73e407efc75edbafc5bcd62ebb1e7a9b38ebcd
    {"call": "0x36152aa234fcf97b5c14fc6d4893fc0da5328bd2", "fn": "lp_token()(address)", "is": "0xde73e407efc75edbafc5bcd62ebb1e7a9b38ebcd"}
    found: 0xde73e407efc75edbafc5bcd62ebb1e7a9b38ebcd
- [ok] lpsym: the staked LP token's symbol is USD3rgUSD
    {"call": "0xde73e407efc75edbafc5bcd62ebb1e7a9b38ebcd", "fn": "symbol()(string)", "is": "USD3rgUSD"}
    found: USD3rgUSD
- [ok] supply: the gauge's total supply is 0
    {"call": "0x36152aa234fcf97b5c14fc6d4893fc0da5328bd2", "fn": "totalSupply()(uint256)", "is": "0"}
    found: 0
- [ok] killed: the gauge is not killed
    {"call": "0x36152aa234fcf97b5c14fc6d4893fc0da5328bd2", "fn": "is_killed()(bool)", "is": "false"}
    found: False
- [ok] killgate: the killed flag only zeroes the CRV emission rate
    {"source": "0x36152aa234fcf97b5c14fc6d4893fc0da5328bd2", "file": "LiquidityGaugeV6.vy", "lines": [241, 243], "has": "rate = 0"}
    found: LiquidityGaugeV6.vy lines 241-243: if gauge_is_killed: rate = 0 new_rate = 0
- [ok] mgr: one SetGaugeManager event in blocks 26,301,213 to 26,303,213
    {"logs": "0x36152aa234fcf97b5c14fc6d4893fc0da5328bd2", "topic": "0xe83c80a0349150991cb09b4c940149ac4c37cb03673b6c0c669b4da27865c28b", "from": 26301213, "to": 26303213, "count": 1}
    found: 1 logs in blocks 26,301,213 to 26,303,213, the last in block 26,302,213
- [ok] rgusd: the gauge holds 286620872945815790 units of the rgUSD reward token
    {"call": "0x78da5799cf427fee11e9996982f4150ece7a99a7", "fn": "balanceOf(address)(uint256)", "args": ["0x36152aa234fcf97b5c14fc6d4893fc0da5328bd2"], "is": "286620872945815790"}
    found: 286620872945815790
