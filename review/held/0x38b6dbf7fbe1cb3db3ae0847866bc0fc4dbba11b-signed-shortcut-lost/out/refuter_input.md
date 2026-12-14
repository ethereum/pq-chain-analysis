# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Curve RLUSD/EURC LP holders whose accounts take real code lose permit

Contract: CurveTwocryptoOptimized 0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 1 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b#code)

Why this severity: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.

What happens: This Curve RLUSD/EURC pool's LP token takes an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The path is dormant: no LP tokens exist and the pool holds neither coin, but anyone can deposit again.

What the team can do: Tell LP holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b#code) requires the ECDSA-recovered address to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b#code) sets the caller's own allowance without a signature.
- A [swap](https://etherscan.io/tx/0x96b6a3b4cbc60f7b12213ec5e3238c533ef81964c7572b1683e6659287876551) made the pool's last price update; its LP supply is zero at the block.

# Sentences of What happens

- what-1: This Curve RLUSD/EURC pool's LP token takes an ECDSA-signed permit or a direct approve call.  (checks: name, permit-fn, recover, approve)
- what-2: A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.  (checks: recover, no-1271, no-1271-legacy)
- what-3: The path is dormant: no LP tokens exist and the pool holds neither coin, but anyone can deposit again.  (checks: supply, bal-rlusd, bal-eurc, refill)

# Other parts and their checks

- evidence-1: checks recover, no-1271, no-1271-legacy
- evidence-2: checks approve
- evidence-3: checks last-ts, last-swap, last-swap-tx, supply
- justification: checks recover, approve
- action: checks recover, approve
- whose (users): checks mint, burn
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] name: the LP token's name is RLUSD/EURC
    {"call": "0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b", "fn": "name()(string)", "is": "RLUSD/EURC"}
    found: RLUSD/EURC
- [ok] permit-fn: the code has the permit function
    {"selector": "0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] recover: permit reverts unless the ECDSA-recovered address is the holder named in the call
    {"source": "0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b", "file": "CurveTwocryptoOptimized.vy", "line": 1406, "has": "assert ecrecover(digest, _v, _r, _s) == _owner"}
    found: CurveTwocryptoOptimized.vy lines 1406-1406: assert ecrecover(digest, _v, _r, _s) == _owner # dev: invalid signature
- [ok] approve: approve sets the caller's own allowance with no signature
    {"source": "0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b", "file": "CurveTwocryptoOptimized.vy", "line": 1361, "has": "self._approve(msg.sender, _spender, _value)"}
    found: CurveTwocryptoOptimized.vy lines 1361-1361: self._approve(msg.sender, _spender, _value)
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b", "has": "1626ba7e", "absent": true}
    found: absent in 18,355 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b", "has": "20c13b0b", "absent": true}
    found: absent in 18,355 bytes
- [ok] mint: add_liquidity mints LP tokens to the depositor's receiver
    {"source": "0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b", "file": "CurveTwocryptoOptimized.vy", "line": 542, "has": "self.mint(receiver, d_token)"}
    found: CurveTwocryptoOptimized.vy lines 542-542: self.mint(receiver, d_token)
- [ok] burn: remove_liquidity burns the caller's own LP tokens to pay out its share
    {"source": "0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b", "file": "CurveTwocryptoOptimized.vy", "line": 595, "has": "self.burnFrom(msg.sender, _amount)"}
    found: CurveTwocryptoOptimized.vy lines 595-595: self.burnFrom(msg.sender, _amount) # ---- reducing it with self.burnFrom.
- [ok] refill: add_liquidity has a branch that refills an empty pool
    {"source": "0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b", "file": "CurveTwocryptoOptimized.vy", "lines": [549, 556], "has": "(re)instatiating an empty pool"}
    found: CurveTwocryptoOptimized.vy lines 549-556: # (re)instatiating an empty pool: self.D = D self.virtual_price = 10**18 self.xcp_profit = 10**18 self.xcp_profit_a = 10
- [ok] supply: the LP token supply is 0
    {"call": "0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b", "fn": "totalSupply()(uint256)", "is": "0"}
    found: 0
- [ok] bal-rlusd: the pool holds 0 RLUSD
    {"call": "0x8292bb45bf1ee4d140127049757c2e0ff06317ed", "fn": "balanceOf(address)(uint256)", "args": ["0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b"], "is": "0"}
    found: 0
- [ok] bal-eurc: the pool holds 0 EURC
    {"call": "0x1abaea1f7c830bd89acc67ec4af516284b1bc33c", "fn": "balanceOf(address)(uint256)", "args": ["0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b"], "is": "0"}
    found: 0
- [ok] last-ts: the pool's last price update has timestamp 1772105183
    {"call": "0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b", "fn": "last_timestamp()(uint256)", "is": "1772105183"}
    found: 1772105183
- [ok] last-swap: five TokenExchange events in blocks 24,539,800 to 24,541,799
    {"logs": "0x38b6dbf7fbe1cb3db3ae0847866bc0fc4dbba11b", "topic": "0x143f1f8e861fbdeddd5b46e844b7d3ac7b86a122f36e8c463859ee6811b1f29c", "from": 24539800, "to": 24541799, "count": 5}
    found: 5 logs in blocks 24,539,800 to 24,541,799, the last in block 24,540,783
- [ok] last-swap-tx: the swap transaction called a router and succeeded
    {"tx": "0x96b6a3b4cbc60f7b12213ec5e3238c533ef81964c7572b1683e6659287876551", "to": "0x42e213a3ad048e899b89ea8cb11d21bc97b84748", "ok": true}
    found: block 24,540,783, to 0x42e213a3ad048e899b89ea8cb11d21bc97b84748, succeeded
