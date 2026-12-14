# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
yscvxCRVLP-gauge holders whose accounts take real code lose permit

Contract: LiquidityGaugeV6 0x3a1edf12445b3329485c486467fa0789dd3c01bc
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 1 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x3a1edf12445b3329485c486467fa0789dd3c01bc#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; approve still works.

What happens: This Curve gauge token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Permit has no pause, so the path is live, but the gauge holds no deposits.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x3a1edf12445b3329485c486467fa0789dd3c01bc#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x3a1edf12445b3329485c486467fa0789dd3c01bc#code) sets the caller's own allowance without a signature.

# Sentences of What happens

- what-1: This Curve gauge token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call.  (checks: permit-body, recover, approve-body, symbol)
- what-2: A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.  (checks: recover, no-1271, no-1271-legacy)
- what-3: Permit has no pause, so the path is live, but the gauge holds no deposits.  (checks: permit-body, supply, lp-held)

# Other parts and their checks

- evidence-1: checks recover, no-1271, no-1271-legacy
- evidence-2: checks approve-body, approve-fn
- justification: checks recover, approve-body, approve-fn
- action: checks recover, approve-body
- whose (users): checks deposit-in, withdraw-out
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x3a1edf12445b3329485c486467fa0789dd3c01bc", "has": "1626ba7e", "absent": true}
    found: absent in 10,725 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0x3a1edf12445b3329485c486467fa0789dd3c01bc", "has": "20c13b0b", "absent": true}
    found: absent in 10,725 bytes
- [ok] approve-fn: the code has a direct approve
    {"selector": "0x3a1edf12445b3329485c486467fa0789dd3c01bc", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] permit-body: permit checks only the owner and the deadline before the signature, with no pause
    {"source": "0x3a1edf12445b3329485c486467fa0789dd3c01bc", "file": "LiquidityGaugeV6.vy", "lines": [558, 559], "has": "assert block.timestamp <= _deadline"}
    found: LiquidityGaugeV6.vy lines 558-559: assert _owner != empty(address) # dev: invalid owner assert block.timestamp <= _deadline # dev: permit expired
- [ok] recover: permit recovers the signer with ECDSA and requires it to be the owner
    {"source": "0x3a1edf12445b3329485c486467fa0789dd3c01bc", "file": "LiquidityGaugeV6.vy", "line": 573, "has": "assert ecrecover(digest, _v, _r, _s) == _owner"}
    found: LiquidityGaugeV6.vy lines 573-573: assert ecrecover(digest, _v, _r, _s) == _owner # dev: invalid signature
- [ok] approve-body: approve sets the caller's own allowance without a signature
    {"source": "0x3a1edf12445b3329485c486467fa0789dd3c01bc", "file": "LiquidityGaugeV6.vy", "lines": [514, 529], "has": "self.allowance[msg.sender][_spender] = _value"}
    found: LiquidityGaugeV6.vy lines 514-529: def approve(_spender : address, _value : uint256) -> bool: """ @notice Approve the passed address to transfer the specif
- [ok] deposit-in: deposit takes the depositor's LP tokens into the gauge
    {"source": "0x3a1edf12445b3329485c486467fa0789dd3c01bc", "file": "LiquidityGaugeV6.vy", "line": 430, "has": "ERC20(self.lp_token).transferFrom(msg.sender, self, _value)"}
    found: LiquidityGaugeV6.vy lines 430-430: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
- [ok] withdraw-out: withdraw returns the LP tokens to the depositor
    {"source": "0x3a1edf12445b3329485c486467fa0789dd3c01bc", "file": "LiquidityGaugeV6.vy", "line": 459, "has": "ERC20(self.lp_token).transfer(msg.sender, _value)"}
    found: LiquidityGaugeV6.vy lines 459-459: ERC20(self.lp_token).transfer(msg.sender, _value)
- [ok] supply: the gauge token's supply is 0
    {"call": "0x3a1edf12445b3329485c486467fa0789dd3c01bc", "fn": "totalSupply()(uint256)", "is": "0"}
    found: 0
- [ok] lp-held: the gauge holds 0 of its LP token
    {"call": "0x3e6751c4be3850ba5b4231339b3f3d3db6d2fd74", "fn": "balanceOf(address)(uint256)", "args": ["0x3a1edf12445b3329485c486467fa0789dd3c01bc"], "is": "0"}
    found: 0
- [ok] symbol: the gauge token's symbol is yscvxCRVLP-gauge
    {"call": "0x3a1edf12445b3329485c486467fa0789dd3c01bc", "fn": "symbol()(string)", "is": "yscvxCRVLP-gauge"}
    found: yscvxCRVLP-gauge
- [ok] manager-set: one SetGaugeManager event in blocks 26,301,500 to 26,303,000
    {"logs": "0x3a1edf12445b3329485c486467fa0789dd3c01bc", "topic": "0xe83c80a0349150991cb09b4c940149ac4c37cb03673b6c0c669b4da27865c28b", "from": 26301500, "to": 26303000, "count": 1}
    found: 1 logs in blocks 26,301,500 to 26,303,000, the last in block 26,302,213
