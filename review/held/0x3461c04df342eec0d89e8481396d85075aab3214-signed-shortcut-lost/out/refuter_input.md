# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Curve cvxprismLP gauge permit stops working for holders with real code

Contract: LiquidityGaugeV6 0x3461c04df342eec0d89e8481396d85075aab3214
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x3461c04df342eec0d89e8481396d85075aab3214#code)

Why this severity: Permit fails only after a holder moves to real code; a direct approve call still sets the allowance.

What happens: This Curve gauge token lets a holder set an allowance with an ECDSA-signed permit and has no smart-wallet check. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and approve still works. Permit has no pause, but no gauge tokens exist at this date.

What the team can do: Call approve directly from the account instead of signing a permit once the account takes real code.

Evidence:
- [permit](https://etherscan.io/address/0x3461c04df342eec0d89e8481396d85075aab3214#code) requires the ECDSA-recovered address to equal the owner before it sets the allowance.
- [approve](https://etherscan.io/address/0x3461c04df342eec0d89e8481396d85075aab3214#code) sets the same allowance for the caller with no signature.

# Sentences of What happens

- what-1: This Curve gauge token lets a holder set an allowance with an ECDSA-signed permit and has no smart-wallet check.  (checks: ecdsa, no1271)
- what-2: A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and approve still works.  (checks: ecdsa, approve)
- what-3: Permit has no pause, but no gauge tokens exist at this date.  (checks: supply, lp-held)

# Other parts and their checks

- evidence-1: checks ecdsa, permit-set
- evidence-2: checks approve
- justification: checks ecdsa, approve
- action: checks approve
- whose (users): checks deposit, withdraw
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: permit accepts only an ECDSA signature whose recovered address is the owner
    {"source": "0x3461c04df342eec0d89e8481396d85075aab3214", "file": "LiquidityGaugeV6.vy", "line": 573, "has": "assert ecrecover(digest, _v, _r, _s) == _owner"}
    found: LiquidityGaugeV6.vy lines 573-573: assert ecrecover(digest, _v, _r, _s) == _owner # dev: invalid signature
- [ok] permit-set: after the signature check permit sets the owner's allowance
    {"source": "0x3461c04df342eec0d89e8481396d85075aab3214", "file": "LiquidityGaugeV6.vy", "line": 575, "has": "self.allowance[_owner][_spender] = _value"}
    found: LiquidityGaugeV6.vy lines 575-575: self.allowance[_owner][_spender] = _value
- [ok] approve: approve sets the caller's allowance with no signature
    {"source": "0x3461c04df342eec0d89e8481396d85075aab3214", "file": "LiquidityGaugeV6.vy", "line": 527, "has": "self.allowance[msg.sender][_spender] = _value"}
    found: LiquidityGaugeV6.vy lines 527-527: self.allowance[msg.sender][_spender] = _value
- [ok] no1271: the runtime code does not contain the ERC-1271 isValidSignature selector
    {"bytecode": "0x3461c04df342eec0d89e8481396d85075aab3214", "has": "1626ba7e", "absent": true}
    found: absent in 10,735 bytes
- [ok] supply: the gauge token's total supply is 0
    {"call": "0x3461c04df342eec0d89e8481396d85075aab3214", "fn": "totalSupply()(uint256)", "is": "0"}
    found: 0
- [ok] deposit: deposit pulls LP tokens from the depositor into the gauge
    {"source": "0x3461c04df342eec0d89e8481396d85075aab3214", "file": "LiquidityGaugeV6.vy", "line": 430, "has": "ERC20(self.lp_token).transferFrom(msg.sender, self, _value)"}
    found: LiquidityGaugeV6.vy lines 430-430: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
- [ok] withdraw: withdraw returns LP tokens to the depositor
    {"source": "0x3461c04df342eec0d89e8481396d85075aab3214", "file": "LiquidityGaugeV6.vy", "line": 459, "has": "ERC20(self.lp_token).transfer(msg.sender, _value)"}
    found: LiquidityGaugeV6.vy lines 459-459: ERC20(self.lp_token).transfer(msg.sender, _value)
- [ok] lp-held: the gauge holds 0 of its LP token
    {"call": "0x76f75669faf76da6637c5fa63462b49bc81696e0", "fn": "balanceOf(address)(uint256)", "args": ["0x3461c04df342eec0d89e8481396d85075aab3214"], "is": "0"}
    found: 0
