# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Gauge token permit fails for holders whose accounts take real code

Contract: LiquidityGaugeV6 0x38da9b5a4af9b95ab8dd2165ffa21eabe4d2435a
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x38da9b5a4af9b95ab8dd2165ffa21eabe4d2435a#code)

Why this severity: Only a holder who moves its own account to real code loses permit; approve from the holder still works.

What happens: This Curve gauge's deposit token accepts a permit only if ECDSA recovers the owner; it never asks the owner through ERC-1271. A holder whose account takes real code loses permit; approve from the holder still works. No gauge token exists yet, so the path is dormant; deposits stay open.

What the team can do: Set allowances with approve from the holder's own account before moving that account to real code.

Evidence:
- [permit](https://etherscan.io/address/0x38da9b5a4af9b95ab8dd2165ffa21eabe4d2435a#code) requires ecrecover to equal the owner, with no ERC-1271 branch.

# Sentences of What happens

- what-1: This Curve gauge's deposit token accepts a permit only if ECDSA recovers the owner; it never asks the owner through ERC-1271.  (checks: ecrec, valid, stub)
- what-2: A holder whose account takes real code loses permit; approve from the holder still works.  (checks: ecrec, approve)
- what-3: No gauge token exists yet, so the path is dormant; deposits stay open.  (checks: supply, deposit)

# Other parts and their checks

- evidence-1: checks ecrec, stub
- justification: checks ecrec, stub, approve
- action: checks approve
- whose (users): checks deposit, withdraw
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecrec: permit accepts a signature only when ecrecover returns the owner
    {"source": "0x38da9b5a4af9b95ab8dd2165ffa21eabe4d2435a", "file": "LiquidityGaugeV6.vy", "line": 573, "has": "assert ecrecover(digest, _v, _r, _s) == _owner"}
    found: LiquidityGaugeV6.vy lines 573-573: assert ecrecover(digest, _v, _r, _s) == _owner # dev: invalid signature
- [ok] approve: approve from the holder itself is accepted
    {"call": "0x38da9b5a4af9b95ab8dd2165ffa21eabe4d2435a", "fn": "approve(address,uint256)(bool)", "args": ["0x2222222222222222222222222222222222222222", "100"], "from": "0x70997970C51812dc3A010C7d01b50e0d17dc79C8", "is": true}
    found: True
- [ok] valid: a valid permit signed by a throwaway key is accepted
    {"call": "0x38da9b5a4af9b95ab8dd2165ffa21eabe4d2435a", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)", "args": ["0x70997970C51812dc3A010C7d01b50e0d17dc79C8", "0x2222222222222222222222222222222222222222", "100", "115792089237316195423570985008687907853269984665640564039457584007913129639935", "28", "0xc1eaa5a748d2a64391155ad3e1fd55a40df77634ed3dacf84949137ecc4bcede", "0x365f213d841d71a38aa7ce26e2244971edec89557a66751c5549cf77b80109d3"], "is": true}
    found: True
- [ok] nostub: a junk signature is refused when the owner has no code
    {"call": "0x38da9b5a4af9b95ab8dd2165ffa21eabe4d2435a", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)", "args": ["0x70997970C51812dc3A010C7d01b50e0d17dc79C8", "0x2222222222222222222222222222222222222222", "100", "115792089237316195423570985008687907853269984665640564039457584007913129639935", "27", "0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55", "0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55"], "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] stub: the same junk signature is still refused when the owner's code answers the ERC-1271 magic value
    {"call": "0x38da9b5a4af9b95ab8dd2165ffa21eabe4d2435a", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)", "args": ["0x70997970C51812dc3A010C7d01b50e0d17dc79C8", "0x2222222222222222222222222222222222222222", "100", "115792089237316195423570985008687907853269984665640564039457584007913129639935", "27", "0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55", "0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55"], "reverts": true, "override": {"0x70997970c51812dc3a010c7d01b50e0d17dc79c8": {"code": "0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3"}}}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] supply: the gauge token's total supply is zero
    {"call": "0x38da9b5a4af9b95ab8dd2165ffa21eabe4d2435a", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] deposit: deposit, lines 407 to 430, pulls the depositor's own LP tokens into the gauge; these lines read no kill flag
    {"source": "0x38da9b5a4af9b95ab8dd2165ffa21eabe4d2435a", "file": "LiquidityGaugeV6.vy", "has": "ERC20(self.lp_token).transferFrom(msg.sender, self, _value)", "lines": [407, 430]}
    found: LiquidityGaugeV6.vy lines 407-430: def deposit(_value: uint256, _addr: address = msg.sender, _claim_rewards: bool = False): """ @notice Deposit `_value` LP
- [ok] withdraw: withdraw returns LP tokens to the holder who deposited them
    {"source": "0x38da9b5a4af9b95ab8dd2165ffa21eabe4d2435a", "file": "LiquidityGaugeV6.vy", "line": 459, "has": "ERC20(self.lp_token).transfer(msg.sender, _value)"}
    found: LiquidityGaugeV6.vy lines 459-459: ERC20(self.lp_token).transfer(msg.sender, _value)
