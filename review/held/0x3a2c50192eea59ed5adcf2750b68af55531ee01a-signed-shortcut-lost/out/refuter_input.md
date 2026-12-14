# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Curve gauge permit stops for holders whose accounts take real code

Contract: LiquidityGaugeV6 0x3a2c50192eea59ed5adcf2750b68af55531ee01a
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x3a2c50192eea59ed5adcf2750b68af55531ee01a#code)

Why this severity: Only the signed permit is lost for an account with real code; a direct approve still sets the allowance.

What happens: This Curve gauge token sets an allowance through permit only when ECDSA recovers the owner; it never asks an account with real code. Such holders lose permit and keep approve; an EIP-7702 delegation keeps working. Permit is live and not paused, but nobody holds the gauge token at this block.

What the team can do: Tell holders that permit stops for accounts that take real code; they can call approve directly instead.

Evidence:
- [permit](https://etherscan.io/address/0x3a2c50192eea59ed5adcf2750b68af55531ee01a#code) requires ecrecover(digest, v, r, s) == owner and has no ERC-1271 call.
- [approve](https://etherscan.io/address/0x3a2c50192eea59ed5adcf2750b68af55531ee01a#code) lets the holder set the same allowance with a direct call.

# Sentences of What happens

- what-1: This Curve gauge token sets an allowance through permit only when ECDSA recovers the owner; it never asks an account with real code.  (checks: ecdsa, no1271)
- what-2: Such holders lose permit and keep approve; an EIP-7702 delegation keeps working.  (checks: ecdsa, approve)
- what-3: Permit is live and not paused, but nobody holds the gauge token at this block.  (checks: killed, supply)

# Other parts and their checks

- evidence-1: checks ecdsa, no1271
- evidence-2: checks approve
- justification: checks ecdsa, approve
- action: checks ecdsa, approve
- whose (users): checks deposit, withdraw
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: permit accepts only a signature whose ECDSA recovery equals the owner
    {"source": "0x3a2c50192eea59ed5adcf2750b68af55531ee01a", "file": "LiquidityGaugeV6.vy", "line": 573, "has": "assert ecrecover(digest, _v, _r, _s) == _owner"}
    found: LiquidityGaugeV6.vy lines 573-573: assert ecrecover(digest, _v, _r, _s) == _owner # dev: invalid signature
- [ok] no1271: the runtime code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x3a2c50192eea59ed5adcf2750b68af55531ee01a", "has": "1626ba7e", "absent": true}
    found: absent in 10,725 bytes
- [ok] approve: approve sets the caller's allowance with no signature
    {"source": "0x3a2c50192eea59ed5adcf2750b68af55531ee01a", "file": "LiquidityGaugeV6.vy", "line": 527, "has": "self.allowance[msg.sender][_spender] = _value"}
    found: LiquidityGaugeV6.vy lines 527-527: self.allowance[msg.sender][_spender] = _value
- [ok] deposit: deposit takes LP tokens from the depositor into the gauge
    {"source": "0x3a2c50192eea59ed5adcf2750b68af55531ee01a", "file": "LiquidityGaugeV6.vy", "line": 430, "has": "ERC20(self.lp_token).transferFrom(msg.sender, self, _value)"}
    found: LiquidityGaugeV6.vy lines 430-430: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
- [ok] withdraw: withdraw returns LP tokens to the holder who calls it
    {"source": "0x3a2c50192eea59ed5adcf2750b68af55531ee01a", "file": "LiquidityGaugeV6.vy", "line": 459, "has": "ERC20(self.lp_token).transfer(msg.sender, _value)"}
    found: LiquidityGaugeV6.vy lines 459-459: ERC20(self.lp_token).transfer(msg.sender, _value)
- [ok] killed: the gauge is not killed
    {"call": "0x3a2c50192eea59ed5adcf2750b68af55531ee01a", "fn": "is_killed()(bool)", "is": false}
    found: False
- [ok] supply: the gauge token's total supply is 0
    {"call": "0x3a2c50192eea59ed5adcf2750b68af55531ee01a", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] lpheld: the gauge holds 0 of its yETH/stETH LP token
    {"call": "0xd3f423038c55333d99b5c053113d73adb694eb16", "fn": "balanceOf(address)(uint256)", "args": ["0x3a2c50192eea59ed5adcf2750b68af55531ee01a"], "is": 0}
    found: 0
- [ok] lastcall: the gauge emitted one SetGaugeManager event in block 26,302,213
    {"logs": "0x3a2c50192eea59ed5adcf2750b68af55531ee01a", "topic": "0xe83c80a0349150991cb09b4c940149ac4c37cb03673b6c0c669b4da27865c28b", "from": 26302213, "to": 26302213, "count": 1}
    found: 1 logs in blocks 26,302,213 to 26,302,213, the last in block 26,302,213
