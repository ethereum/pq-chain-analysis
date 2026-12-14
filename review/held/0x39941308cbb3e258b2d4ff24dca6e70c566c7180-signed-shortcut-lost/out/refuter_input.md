# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Gauge holders whose accounts take real code lose permit but keep approve

Contract: LiquidityGaugeV6 0x39941308cbb3e258b2d4ff24dca6e70c566c7180
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x39941308cbb3e258b2d4ff24dca6e70c566c7180#code)

Why this severity: Only a holder that moves its account to real code loses permit; approve still sets the same allowance.

What happens: This Curve gauge lets a holder set an allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Permit is live: the gauge is not killed, but its supply is 0, so no holder has tokens yet.

What the team can do: Tell holders to call approve instead of permit once their accounts take real code.

Evidence:
- [permit](https://etherscan.io/address/0x39941308cbb3e258b2d4ff24dca6e70c566c7180#code) requires the ECDSA-recovered address to equal the owner and never asks the owner through ERC-1271.
- [approve](https://etherscan.io/address/0x39941308cbb3e258b2d4ff24dca6e70c566c7180#code) sets the caller's allowance directly, with no signature.

# Sentences of What happens

- what-1: This Curve gauge lets a holder set an allowance by an ECDSA-signed permit or by calling approve.  (checks: name, permit-ecdsa, approve)
- what-2: A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.  (checks: permit-ecdsa, no-1271, approve)
- what-3: Permit is live: the gauge is not killed, but its supply is 0, so no holder has tokens yet.  (checks: killed, supply)

# Other parts and their checks

- evidence-1: checks permit-ecdsa, no-1271
- evidence-2: checks approve
- justification: checks permit-ecdsa, approve
- action: checks approve
- whose (users): checks deposit-credit, deposit-pull
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] permit-ecdsa: permit accepts only a signature whose ECDSA-recovered address equals the owner
    {"source": "0x39941308cbb3e258b2d4ff24dca6e70c566c7180", "file": "LiquidityGaugeV6.vy", "line": 573, "has": "assert ecrecover(digest, _v, _r, _s) == _owner"}
    found: LiquidityGaugeV6.vy lines 573-573: assert ecrecover(digest, _v, _r, _s) == _owner # dev: invalid signature
- [ok] no-1271: the runtime code never asks a signer through ERC-1271
    {"selector": "0x39941308cbb3e258b2d4ff24dca6e70c566c7180", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] approve: approve sets the caller's allowance directly, without a signature
    {"source": "0x39941308cbb3e258b2d4ff24dca6e70c566c7180", "file": "LiquidityGaugeV6.vy", "line": 527, "has": "self.allowance[msg.sender][_spender] = _value"}
    found: LiquidityGaugeV6.vy lines 527-527: self.allowance[msg.sender][_spender] = _value
- [ok] name: the contract names itself a Curve gauge for the sVUSD_USD pool
    {"call": "0x39941308cbb3e258b2d4ff24dca6e70c566c7180", "fn": "name()(string)", "is": "Curve.fi sVUSD_USD Gauge Deposit"}
    found: Curve.fi sVUSD_USD Gauge Deposit
- [ok] killed: the gauge is not killed
    {"call": "0x39941308cbb3e258b2d4ff24dca6e70c566c7180", "fn": "is_killed()(bool)", "is": false}
    found: False
- [ok] supply: the gauge's token supply is 0
    {"call": "0x39941308cbb3e258b2d4ff24dca6e70c566c7180", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] lp-held: the gauge holds 0 of its LP token
    {"call": "0xcaef0a4bf28b8533649bc67a0731249433abfc23", "fn": "balanceOf(address)(uint256)", "args": ["0x39941308cbb3e258b2d4ff24dca6e70c566c7180"], "is": 0}
    found: 0
- [ok] eth-held: the gauge holds 0 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x39941308cbb3e258b2d4ff24dca6e70c566c7180"], "is": 0}
    found: 0
- [ok] kill-scope: the kill flag only sets the CRV rate to zero in the checkpoint
    {"source": "0x39941308cbb3e258b2d4ff24dca6e70c566c7180", "file": "LiquidityGaugeV6.vy", "lines": [237, 243], "has": "if gauge_is_killed:"}
    found: LiquidityGaugeV6.vy lines 237-243: gauge_is_killed: bool = self.is_killed rate: uint256 = inflation_params % 2 ** 216 new_rate: uint256 = rate if gauge_is_
- [ok] deposit-credit: a deposit is credited to the depositor's own balance
    {"source": "0x39941308cbb3e258b2d4ff24dca6e70c566c7180", "file": "LiquidityGaugeV6.vy", "line": 425, "has": "self.balanceOf[_addr] = new_balance"}
    found: LiquidityGaugeV6.vy lines 425-425: self.balanceOf[_addr] = new_balance
- [ok] deposit-pull: deposit pulls the user's LP tokens into the gauge
    {"source": "0x39941308cbb3e258b2d4ff24dca6e70c566c7180", "file": "LiquidityGaugeV6.vy", "line": 430, "has": "ERC20(self.lp_token).transferFrom(msg.sender, self, _value)"}
    found: LiquidityGaugeV6.vy lines 430-430: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
- [ok] last-tx: one SetGaugeManager log in blocks 26,301,214 to 26,303,213
    {"logs": "0x39941308cbb3e258b2d4ff24dca6e70c566c7180", "topic": "0xe83c80a0349150991cb09b4c940149ac4c37cb03673b6c0c669b4da27865c28b", "from": 26301214, "to": 26303213, "count": 1}
    found: 1 logs in blocks 26,301,214 to 26,303,213, the last in block 26,302,213
