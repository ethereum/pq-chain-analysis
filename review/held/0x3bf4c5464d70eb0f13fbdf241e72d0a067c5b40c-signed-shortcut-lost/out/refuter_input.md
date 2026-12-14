# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Gauge token permit fails for holders whose accounts take real code

Contract: LiquidityGaugeV6 0x3bf4c5464d70eb0f13fbdf241e72d0a067c5b40c
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x3bf4c5464d70eb0f13fbdf241e72d0a067c5b40c#code)

Why this severity: Only a holder who moves its own account to real code loses permit; approve from the holder still works.

What happens: This Curve gauge token accepts a permit only if ECDSA recovers the owner; it asks no ERC-1271 wallet. A holder whose account takes real code loses permit; approve from the holder still works, and an EIP-7702 delegation keeps working. No gauge token exists, so permit is dormant; deposits stay open.

What the team can do: Approve spenders with approve, not permit, from any holder account that has moved to real code.

Evidence:
- [permit](https://etherscan.io/address/0x3bf4c5464d70eb0f13fbdf241e72d0a067c5b40c#code) requires ecrecover to equal the owner.

# Sentences of What happens

- what-1: This Curve gauge token accepts a permit only if ECDSA recovers the owner; it asks no ERC-1271 wallet.  (checks: ecrec, valid, nostub, stub)
- what-2: A holder whose account takes real code loses permit; approve from the holder still works, and an EIP-7702 delegation keeps working.  (checks: ecrec, approve)
- what-3: No gauge token exists, so permit is dormant; deposits stay open.  (checks: supply, killed, lpbal)

# Other parts and their checks

- evidence-1: checks ecrec
- justification: checks ecrec, nostub, stub, approve
- action: checks approve
- whose (users): checks deposit, withdraw
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecrec: permit accepts a signature only when ecrecover returns the owner
    {"source": "0x3bf4c5464d70eb0f13fbdf241e72d0a067c5b40c", "file": "LiquidityGaugeV6.vy", "line": 573, "has": "assert ecrecover(digest, _v, _r, _s) == _owner"}
    found: LiquidityGaugeV6.vy lines 573-573: assert ecrecover(digest, _v, _r, _s) == _owner # dev: invalid signature
- [ok] deposit: deposit pulls the depositor's LP tokens into the gauge
    {"source": "0x3bf4c5464d70eb0f13fbdf241e72d0a067c5b40c", "file": "LiquidityGaugeV6.vy", "line": 430, "has": "ERC20(self.lp_token).transferFrom(msg.sender, self, _value)"}
    found: LiquidityGaugeV6.vy lines 430-430: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
- [ok] withdraw: withdraw returns LP tokens to the depositor
    {"source": "0x3bf4c5464d70eb0f13fbdf241e72d0a067c5b40c", "file": "LiquidityGaugeV6.vy", "line": 459, "has": "ERC20(self.lp_token).transfer(msg.sender, _value)"}
    found: LiquidityGaugeV6.vy lines 459-459: ERC20(self.lp_token).transfer(msg.sender, _value)
- [ok] supply: the gauge token's total supply is 0
    {"call": "0x3bf4c5464d70eb0f13fbdf241e72d0a067c5b40c", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] killed: the gauge is not killed
    {"call": "0x3bf4c5464d70eb0f13fbdf241e72d0a067c5b40c", "fn": "is_killed()(bool)", "is": false}
    found: False
- [ok] lpbal: the gauge holds 0 of its LP token
    {"call": "0xda12d298abe4e87c93cb1cc869a301d5e77658a7", "fn": "balanceOf(address)(uint256)", "args": ["0x3bf4c5464d70eb0f13fbdf241e72d0a067c5b40c"], "is": 0}
    found: 0
- [ok] valid: a valid signature by a throwaway key is accepted
    {"call": "0x3bf4c5464d70eb0f13fbdf241e72d0a067c5b40c", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)", "args": ["0x70997970C51812dc3A010C7d01b50e0d17dc79C8", "0x2222222222222222222222222222222222222222", "100", "115792089237316195423570985008687907853269984665640564039457584007913129639935", "27", "0xe197f46e4c7554b10fbdbe55fecdc3806c1a1c2d67bb683cc4c81ce835d59540", "0x1080a8a22e80cded9a55f7752b8de783c6d038c2409f5af864bb5feb7f693b1c"], "is": true}
    found: True
- [ok] nostub: a junk signature is refused with no code at the owner
    {"call": "0x3bf4c5464d70eb0f13fbdf241e72d0a067c5b40c", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)", "args": ["0x70997970C51812dc3A010C7d01b50e0d17dc79C8", "0x2222222222222222222222222222222222222222", "100", "115792089237316195423570985008687907853269984665640564039457584007913129639935", "27", "0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55", "0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55"], "reverts": true}
    found: reverted (eth_call: {'message': 'execution reverted', 'data': '0x', 'code': 3})
- [ok] stub: the same junk signature is still refused when the owner's code answers the ERC-1271 magic value
    {"call": "0x3bf4c5464d70eb0f13fbdf241e72d0a067c5b40c", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)", "args": ["0x70997970C51812dc3A010C7d01b50e0d17dc79C8", "0x2222222222222222222222222222222222222222", "100", "115792089237316195423570985008687907853269984665640564039457584007913129639935", "27", "0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55", "0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55"], "reverts": true, "override": {"0x70997970c51812dc3a010c7d01b50e0d17dc79c8": {"code": "0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3"}}}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] approve: approve from the holder itself is accepted
    {"call": "0x3bf4c5464d70eb0f13fbdf241e72d0a067c5b40c", "fn": "approve(address,uint256)(bool)", "args": ["0x2222222222222222222222222222222222222222", "100"], "from": "0x70997970C51812dc3A010C7d01b50e0d17dc79C8", "is": true}
    found: True
