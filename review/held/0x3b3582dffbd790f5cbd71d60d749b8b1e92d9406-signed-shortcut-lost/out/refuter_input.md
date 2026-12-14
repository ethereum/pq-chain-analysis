# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Curve gauge permit stops for holders whose accounts take real code

Contract: LiquidityGaugeV6 0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406 · project curve
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406#code)

Why this severity: Only the gasless permit breaks, and only after a holder moves to real code; approve still works.

What happens: This Curve gauge holds users' fxUSD/USDaf LP deposits; at the block it holds none. Its permit needs an ECDSA signature that recovers to the holder, and no guard closes it. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps working.

What the team can do: Use approve from the holder's own account instead of permit once that account takes real code.

Evidence:
- [permit](https://etherscan.io/address/0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406#code) requires the ECDSA signer to equal the owner, with no ERC-1271 call.
- [approve](https://etherscan.io/address/0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406#code) sets the same allowance by a direct call from the holder.

# Sentences of What happens

- what-1: This Curve gauge holds users' fxUSD/USDaf LP deposits; at the block it holds none.  (checks: deposit-in, deposit-credit, lp, lp-name, supply, lp-held)
- what-2: Its permit needs an ECDSA signature that recovers to the holder, and no guard closes it.  (checks: ecdsa, permit-set, killed)
- what-3: A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps working.  (checks: ecdsa, approve)

# Other parts and their checks

- evidence-1: checks ecdsa, permit-set
- evidence-2: checks approve
- justification: checks ecdsa, approve
- action: checks approve
- whose (users): checks deposit-in, deposit-credit, withdraw-out
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "curve"}

# The author's checks, as run

- [ok] ecdsa: permit accepts only an ECDSA signature whose recovered address is the owner
    {"source": "0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406", "file": "LiquidityGaugeV6.vy", "line": 573, "has": "assert ecrecover(digest, _v, _r, _s) == _owner"}
    found: LiquidityGaugeV6.vy lines 573-573: assert ecrecover(digest, _v, _r, _s) == _owner # dev: invalid signature
- [ok] permit-set: after the signature check permit sets the owner's allowance
    {"source": "0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406", "file": "LiquidityGaugeV6.vy", "line": 575, "has": "self.allowance[_owner][_spender] = _value"}
    found: LiquidityGaugeV6.vy lines 575-575: self.allowance[_owner][_spender] = _value
- [ok] approve: approve sets the same allowance by a direct call from the holder
    {"source": "0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406", "file": "LiquidityGaugeV6.vy", "line": 527, "has": "self.allowance[msg.sender][_spender] = _value"}
    found: LiquidityGaugeV6.vy lines 527-527: self.allowance[msg.sender][_spender] = _value
- [ok] deposit-in: deposit pulls the depositor's LP tokens into the gauge
    {"source": "0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406", "file": "LiquidityGaugeV6.vy", "line": 430, "has": "ERC20(self.lp_token).transferFrom(msg.sender, self, _value)"}
    found: LiquidityGaugeV6.vy lines 430-430: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
- [ok] deposit-credit: each deposit is credited to the depositor's balance
    {"source": "0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406", "file": "LiquidityGaugeV6.vy", "line": 425, "has": "self.balanceOf[_addr] = new_balance"}
    found: LiquidityGaugeV6.vy lines 425-425: self.balanceOf[_addr] = new_balance
- [ok] withdraw-out: withdraw returns the LP tokens to the depositor
    {"source": "0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406", "file": "LiquidityGaugeV6.vy", "line": 459, "has": "ERC20(self.lp_token).transfer(msg.sender, _value)"}
    found: LiquidityGaugeV6.vy lines 459-459: ERC20(self.lp_token).transfer(msg.sender, _value)
- [ok] killed: the gauge is not killed at the block
    {"call": "0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406", "fn": "is_killed()(bool)", "is": false}
    found: False
- [ok] lp: the gauge's LP token is the fxUSD/USDaf pool token
    {"call": "0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406", "fn": "lp_token()(address)", "is": "0xff6dbfbef3b9c4d39630725bb9077cb47e17a2ff"}
    found: 0xff6dbfbef3b9c4d39630725bb9077cb47e17a2ff
- [ok] supply: the gauge's total deposits are 0 at the block
    {"call": "0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] lp-held: the gauge holds 0 LP tokens at the block
    {"call": "0xff6dbfbef3b9c4d39630725bb9077cb47e17a2ff", "fn": "balanceOf(address)(uint256)", "args": ["0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406"], "is": 0}
    found: 0
- [ok] author: the verified source names Curve.Fi as its author
    {"source": "0x3b3582dffbd790f5cbd71d60d749b8b1e92d9406", "file": "LiquidityGaugeV6.vy", "line": 6, "has": "@author Curve.Fi"}
    found: LiquidityGaugeV6.vy lines 6-6: @author Curve.Fi
- [ok] lp-name: the LP token is named fxUSD/USDaf
    {"call": "0xff6dbfbef3b9c4d39630725bb9077cb47e17a2ff", "fn": "name()(string)", "is": "fxUSD/USDaf"}
    found: fxUSD/USDaf
