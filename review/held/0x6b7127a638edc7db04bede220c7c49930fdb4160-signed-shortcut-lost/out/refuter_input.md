# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Curve MAHA/ETH LP holders whose accounts take real code lose permit

Contract: CurveTwocryptoOptimized 0x6b7127a638edc7db04bede220c7c49930fdb4160 · project curve
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x6b7127a638edc7db04bede220c7c49930fdb4160#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; approve still works.

What happens: This Curve MAHA/ETH pool's LP token accepts an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Direct approve sets the same allowance without a signature, and the pool has no LP tokens at the block.

What the team can do: Tell LP holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x6b7127a638edc7db04bede220c7c49930fdb4160#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x6b7127a638edc7db04bede220c7c49930fdb4160#code) sets the caller's own allowance without a signature.
- The [LP token](https://etherscan.io/address/0x6b7127a638edc7db04bede220c7c49930fdb4160#code) has zero total supply at the block, so no LP holder exists.

# Sentences of What happens

- what-1: This Curve MAHA/ETH pool's LP token accepts an ECDSA-signed permit or a direct approve call.  (checks: author, erc20, permit, recover, approve, name, permit-eoa, direct-approve)
- what-2: A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.  (checks: recover, no-1271, no-1271-legacy, gas)
- what-3: Direct approve sets the same allowance without a signature, and the pool has no LP tokens at the block.  (checks: approve, direct-approve, supply)

# Other parts and their checks

- evidence-1: checks permit, recover, no-1271, no-1271-legacy
- evidence-2: checks approve, direct-approve
- evidence-3: checks erc20, supply
- justification: checks recover, approve, no-1271
- action: checks recover, approve, direct-approve
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "curve"}

# The author's checks, as run

- [ok] author: the verified source names Curve.Fi as its author
    {"source": "0x6b7127a638edc7db04bede220c7c49930fdb4160", "file": "CurveTwocryptoOptimized.vy", "line": 6, "has": "@author Curve.Fi"}
    found: CurveTwocryptoOptimized.vy lines 6-6: @author Curve.Fi
- [ok] erc20: the AMM contract is also its ERC20 LP token
    {"source": "0x6b7127a638edc7db04bede220c7c49930fdb4160", "file": "CurveTwocryptoOptimized.vy", "line": 13, "has": "AMM contract is also the LP token"}
    found: CurveTwocryptoOptimized.vy lines 13-13: implements: ERC20 # <--------------------- AMM contract is also the LP token.
- [ok] permit: permit is defined in this source
    {"source": "0x6b7127a638edc7db04bede220c7c49930fdb4160", "file": "CurveTwocryptoOptimized.vy", "line": 1366, "has": "def permit("}
    found: CurveTwocryptoOptimized.vy lines 1366-1366: def permit(
- [ok] recover: permit requires the ECDSA-recovered signer to equal the holder
    {"source": "0x6b7127a638edc7db04bede220c7c49930fdb4160", "file": "CurveTwocryptoOptimized.vy", "line": 1406, "has": "assert ecrecover(digest, _v, _r, _s) == _owner"}
    found: CurveTwocryptoOptimized.vy lines 1406-1406: assert ecrecover(digest, _v, _r, _s) == _owner # dev: invalid signature
- [ok] approve: approve sets the caller's own allowance without a signature
    {"source": "0x6b7127a638edc7db04bede220c7c49930fdb4160", "file": "CurveTwocryptoOptimized.vy", "lines": [1352, 1361], "has": "self._approve(msg.sender, _spender, _value)"}
    found: CurveTwocryptoOptimized.vy lines 1352-1361: def approve(_spender: address, _value: uint256) -> bool: """ @notice Allow `_spender` to transfer up to `_value` amount 
- [ok] no-1271: the runtime code holds no ERC-1271 isValidSignature selector
    {"selector": "0x6b7127a638edc7db04bede220c7c49930fdb4160", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no-1271-legacy: the runtime code holds no legacy isValidSignature selector
    {"bytecode": "0x6b7127a638edc7db04bede220c7c49930fdb4160", "has": "20c13b0b", "absent": true}
    found: absent in 18,355 bytes
- [ok] gas: the recovery is a STATICCALL to address 1 with all remaining gas, not a fixed amount
    {"bytecode": "0x6b7127a638edc7db04bede220c7c49930fdb4160", "has": "60015afa"}
    found: present in 18,355 bytes
- [ok] supply: the LP token's total supply is zero, so no holder exists at the block
    {"call": "0x6b7127a638edc7db04bede220c7c49930fdb4160", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] name: this pool is the MAHA/ETH pool
    {"call": "0x6b7127a638edc7db04bede220c7c49930fdb4160", "fn": "name()(string)", "is": "MAHA/ETH"}
    found: MAHA/ETH
- [ok] permit-eoa: a valid EOA signature sets an allowance at the block: permit is live
    {"call": "0x6b7127a638edc7db04bede220c7c49930fdb4160", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)", "args": ["0x7e5f4552091a69125d5dfcb7b8c2659029395bdf", "0x000000000000000000000000000000000000beef", 1000, 2000000000, 28, "0xf8738af159ca319d5750167dd50fdeaf07fb2e58d0834176a4fb684699fe024f", "0x075c9b7eb4df6f02067b3a4b9e11f171ba419415d083e1efc18e4baa65ce838e"], "from": "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf", "is": true}
    found: True
- [ok] direct-approve: a direct approve call from the holder returns success at the block
    {"call": "0x6b7127a638edc7db04bede220c7c49930fdb4160", "fn": "approve(address,uint256)(bool)", "args": ["0x000000000000000000000000000000000000beef", 1000], "from": "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf", "is": true}
    found: True
- [ok] not-a-proxy: the EIP-1967 implementation slot is empty: this address is not a proxy
    {"storage": "0x6b7127a638edc7db04bede220c7c49930fdb4160", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] version: the code that runs reports the verified source's version v2.1.0
    {"call": "0x6b7127a638edc7db04bede220c7c49930fdb4160", "fn": "version()(string)", "is": "v2.1.0"}
    found: v2.1.0
- [ok] factory: the pool records the Curve factory 0x98ee851a00abee0d95d08cf4ca2bdce32aeaaf7f
    {"call": "0x6b7127a638edc7db04bede220c7c49930fdb4160", "fn": "factory()(address)", "is": "0x98ee851a00abee0d95d08cf4ca2bdce32aeaaf7f"}
    found: 0x98ee851a00abee0d95d08cf4ca2bdce32aeaaf7f
- [ok] coins-0: the first pool coin is WETH
    {"call": "0x6b7127a638edc7db04bede220c7c49930fdb4160", "fn": "coins(uint256)(address)", "args": [0], "is": "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"}
    found: 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2
- [ok] coins-1: the second pool coin is MAHA
    {"call": "0x6b7127a638edc7db04bede220c7c49930fdb4160", "fn": "coins(uint256)(address)", "args": [1], "is": "0x745407c86df8db893011912d3ab28e68b62e49b0"}
    found: 0x745407c86df8db893011912d3ab28e68b62e49b0
- [ok] coin0-symbol: the first coin's symbol is WETH
    {"call": "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2", "fn": "symbol()(string)", "is": "WETH"}
    found: WETH
- [ok] coin1-symbol: the second coin's symbol is MAHA
    {"call": "0x745407c86df8db893011912d3ab28e68b62e49b0", "fn": "symbol()(string)", "is": "MAHA"}
    found: MAHA
- [ok] balances-0: the recorded balance of the first coin is zero
    {"call": "0x6b7127a638edc7db04bede220c7c49930fdb4160", "fn": "balances(uint256)(uint256)", "args": [0], "is": 0}
    found: 0
- [ok] balances-1: the recorded balance of the second coin is zero
    {"call": "0x6b7127a638edc7db04bede220c7c49930fdb4160", "fn": "balances(uint256)(uint256)", "args": [1], "is": 0}
    found: 0
- [ok] d: the pool's invariant D is zero
    {"call": "0x6b7127a638edc7db04bede220c7c49930fdb4160", "fn": "D()(uint256)", "is": 0}
    found: 0
- [ok] virtual-price: the pool's cached virtual price is 1000535852403466658
    {"call": "0x6b7127a638edc7db04bede220c7c49930fdb4160", "fn": "virtual_price()(uint256)", "is": 1000535852403466658}
    found: 1000535852403466658
- [ok] last-timestamp: the pool's last timestamp is 1723273211, on 2024-08-10
    {"call": "0x6b7127a638edc7db04bede220c7c49930fdb4160", "fn": "last_timestamp()(uint256)", "is": 1723273211}
    found: 1723273211
- [ok] eth: the pool holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x6b7127a638edc7db04bede220c7c49930fdb4160"], "is": 0}
    found: 0
- [ok] weth-bal: the pool holds no WETH
    {"call": "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2", "fn": "balanceOf(address)(uint256)", "args": ["0x6b7127a638edc7db04bede220c7c49930fdb4160"], "is": 0}
    found: 0
- [ok] maha-bal: the pool holds no MAHA
    {"call": "0x745407c86df8db893011912d3ab28e68b62e49b0", "fn": "balanceOf(address)(uint256)", "args": ["0x6b7127a638edc7db04bede220c7c49930fdb4160"], "is": 0}
    found: 0
- [ok] add-liquidity: add_liquidity is defined here
    {"source": "0x6b7127a638edc7db04bede220c7c49930fdb4160", "file": "CurveTwocryptoOptimized.vy", "line": 457, "has": "def add_liquidity("}
    found: CurveTwocryptoOptimized.vy lines 457-457: def add_liquidity(
- [ok] empty-pool: add_liquidity has a branch that reinstates an empty pool
    {"source": "0x6b7127a638edc7db04bede220c7c49930fdb4160", "file": "CurveTwocryptoOptimized.vy", "line": 549, "has": "# (re)instatiating an empty pool:"}
    found: CurveTwocryptoOptimized.vy lines 549-549: # (re)instatiating an empty pool:
- [ok] ctor-factory: the constructor records the deploying contract as the factory
    {"source": "0x6b7127a638edc7db04bede220c7c49930fdb4160", "file": "CurveTwocryptoOptimized.vy", "line": 227, "has": "factory = Factory(msg.sender)"}
    found: CurveTwocryptoOptimized.vy lines 227-227: factory = Factory(msg.sender)
