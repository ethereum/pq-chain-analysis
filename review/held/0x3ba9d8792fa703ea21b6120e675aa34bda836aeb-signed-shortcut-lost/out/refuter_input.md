# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Gauge token permit fails for holders whose accounts take real code

Contract: LiquidityGaugeV6 0x3ba9d8792fa703ea21b6120e675aa34bda836aeb
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x3ba9d8792fa703ea21b6120e675aa34bda836aeb#code)

Why this severity: Only a holder who moves its own account to real code loses permit; approve from the holder still works.

What happens: This Curve gauge token accepts a permit only when ECDSA recovers the owner, with no ERC-1271 branch. A holder whose account takes real code loses permit; approve from the holder still works. No token exists yet, so permit is dormant; the gauge is killed, which stops only its CRV rewards.

What the team can do: Use approve from the holder's own account instead of permit once that account takes real code.

Evidence:
- [permit](https://etherscan.io/address/0x3ba9d8792fa703ea21b6120e675aa34bda836aeb#code) requires ecrecover to equal the owner.

# Sentences of What happens

- what-1: This Curve gauge token accepts a permit only when ECDSA recovers the owner, with no ERC-1271 branch.  (checks: name, ecrec, valid, nostub, stub)
- what-2: A holder whose account takes real code loses permit; approve from the holder still works.  (checks: ecrec, stub, approve)
- what-3: No token exists yet, so permit is dormant; the gauge is killed, which stops only its CRV rewards.  (checks: supply, killed, killrate)

# Other parts and their checks

- evidence-1: checks ecrec
- justification: checks ecrec, stub, approve
- action: checks approve, ecrec
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecrec: permit accepts a signature only when ecrecover returns the owner
    {"source": "0x3ba9d8792fa703ea21b6120e675aa34bda836aeb", "file": "LiquidityGaugeV6.vy", "line": 573, "has": "assert ecrecover(digest, _v, _r, _s) == _owner"}
    found: LiquidityGaugeV6.vy lines 573-573: assert ecrecover(digest, _v, _r, _s) == _owner # dev: invalid signature
- [ok] name: the token names itself a Curve gauge deposit
    {"call": "0x3ba9d8792fa703ea21b6120e675aa34bda836aeb", "fn": "name()(string)", "is": "Curve.fi cvcrvUSD Gauge Deposit"}
    found: Curve.fi cvcrvUSD Gauge Deposit
- [ok] supply: no gauge token exists at this address
    {"call": "0x3ba9d8792fa703ea21b6120e675aa34bda836aeb", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] lpbal: the gauge holds none of its LP token
    {"call": "0xecd491fc3d97e3b7be01e4175ece7f91829aaef8", "fn": "balanceOf(address)(uint256)", "args": ["0x3ba9d8792fa703ea21b6120e675aa34bda836aeb"], "is": 0}
    found: 0
- [ok] killed: the gauge is killed
    {"call": "0x3ba9d8792fa703ea21b6120e675aa34bda836aeb", "fn": "is_killed()(bool)", "is": true}
    found: True
- [ok] killrate: when killed, the checkpoint sets the CRV rate to zero
    {"source": "0x3ba9d8792fa703ea21b6120e675aa34bda836aeb", "file": "LiquidityGaugeV6.vy", "lines": [241, 243], "has": "rate = 0"}
    found: LiquidityGaugeV6.vy lines 241-243: if gauge_is_killed: rate = 0 new_rate = 0
- [ok] valid: a valid signature by a throwaway key is accepted
    {"call": "0x3ba9d8792fa703ea21b6120e675aa34bda836aeb", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)", "args": ["0x70997970C51812dc3A010C7d01b50e0d17dc79C8", "0x2222222222222222222222222222222222222222", "100", "115792089237316195423570985008687907853269984665640564039457584007913129639935", "27", "0xa3630f4cc8346278fe2a1d4e52f2bfd89a6e3896b6aa50550b8bf0b15c721976", "0x6a775dd642ba287fb154f390e236199b23fb0374c573b454e2a742a7e83c4bbc"], "is": true}
    found: True
- [ok] nostub: a junk signature is refused with no code at the owner
    {"call": "0x3ba9d8792fa703ea21b6120e675aa34bda836aeb", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)", "args": ["0x70997970C51812dc3A010C7d01b50e0d17dc79C8", "0x2222222222222222222222222222222222222222", "100", "115792089237316195423570985008687907853269984665640564039457584007913129639935", "27", "0xa3630f4cc8346278fe2a1d4e52f2bfd89a6e3896b6aa50550b8bf0b15c721976", "0xa3630f4cc8346278fe2a1d4e52f2bfd89a6e3896b6aa50550b8bf0b15c721976"], "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] stub: the same junk signature is still refused when the owner's code answers the ERC-1271 magic value
    {"call": "0x3ba9d8792fa703ea21b6120e675aa34bda836aeb", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)", "args": ["0x70997970C51812dc3A010C7d01b50e0d17dc79C8", "0x2222222222222222222222222222222222222222", "100", "115792089237316195423570985008687907853269984665640564039457584007913129639935", "27", "0xa3630f4cc8346278fe2a1d4e52f2bfd89a6e3896b6aa50550b8bf0b15c721976", "0xa3630f4cc8346278fe2a1d4e52f2bfd89a6e3896b6aa50550b8bf0b15c721976"], "reverts": true, "override": {"0x70997970c51812dc3a010c7d01b50e0d17dc79c8": {"code": "0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3"}}}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] approve: approve from the holder itself is accepted
    {"call": "0x3ba9d8792fa703ea21b6120e675aa34bda836aeb", "fn": "approve(address,uint256)(bool)", "args": ["0x2222222222222222222222222222222222222222", "100"], "from": "0x70997970C51812dc3A010C7d01b50e0d17dc79C8", "is": true}
    found: True
