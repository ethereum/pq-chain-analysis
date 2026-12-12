# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
wZCU permit stops for holders whose accounts take real code

Contract: unnamed 0x61b1f4d5db2436c089593828c26f21e25c4a9c9d
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 57 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x61b1f4d5db2436c089593828c26f21e25c4a9c9d#code)

Why this severity: A holder loses only the signed way, by moving its account to real code; a direct approve call still works.

What happens: Wrapped Zero Chill Units (wZCU) lets a holder approve a spender with an ECDSA permit or a direct approve call. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit. It is live and not paused, with 111,732.5 wZCU issued at the block.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [The code](https://etherscan.io/address/0x61b1f4d5db2436c089593828c26f21e25c4a9c9d#code) has an EIP-2612 permit: a valid signature sets the allowance, and one for another account is refused.
- [approve](https://etherscan.io/address/0x61b1f4d5db2436c089593828c26f21e25c4a9c9d#code) sets the caller's allowance with no signature; an approve to Permit2 left an allowance still set at the block.
- The token is in use: [an approve call](https://etherscan.io/tx/0xb80155855c49d1a05da7bcd9467f85d42d9a80ebdbe8c37c178c096c33b9cb55) went through, and its last Transfer is at block 26,417,686, three days before the block.

# Sentences of What happens

- what-1: Wrapped Zero Chill Units (wZCU) lets a holder approve a spender with an ECDSA permit or a direct approve call.  (checks: name, symbol, permit-fn, approve-fn, permit-typehash, permit-ok, permit-sets)
- what-2: A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit.  (checks: permit-bad, no-1271, no-1271-legacy, ecdsa-error, recover-gas, eip)
- what-3: It is live and not paused, with 111,732.5 wZCU issued at the block.  (checks: paused, supply, symbol)

# Other parts and their checks

- evidence-1: checks permit-fn, permit-typehash, permit-ok, permit-bad, permit-sets, no-1271
- evidence-2: checks approve-fn, approve-call, approve-tx, approve-allowance
- evidence-3: checks approve-tx, moved
- justification: checks permit-fn, approve-fn, no-1271, eip
- action: checks permit-fn, approve-fn, no-1271, eip
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] code: the address holds 6,239 bytes of its own runtime code at the block
    {"code": "0x61b1f4d5db2436c089593828c26f21e25c4a9c9d", "is": "contract", "bytes": 6239}
    found: contract, 6,239 bytes
- [ok] permit-fn: the code carries the EIP-2612 permit selector
    {"selector": "0x61b1f4d5db2436c089593828c26f21e25c4a9c9d", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] approve-fn: the code carries a direct approve selector
    {"selector": "0x61b1f4d5db2436c089593828c26f21e25c4a9c9d", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] transferfrom-fn: the code carries transferFrom, which spends the allowance an approve or permit sets
    {"selector": "0x61b1f4d5db2436c089593828c26f21e25c4a9c9d", "fn": "transferFrom(address,address,uint256)"}
    found: 0x23b872dd present
- [ok] permit-typehash: the EIP-2612 permit type hash is in the runtime code
    {"bytecode": "0x61b1f4d5db2436c089593828c26f21e25c4a9c9d", "has": "0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9"}
    found: present in 6,239 bytes
- [ok] recover-gas: the one call to precompile 0x01 is given all remaining gas, not a fixed amount
    {"bytecode": "0x61b1f4d5db2436c089593828c26f21e25c4a9c9d", "has": "0x60019060a0016020604051602081039080840390855afa"}
    found: present in 6,239 bytes
- [ok] ecdsa-error: the code carries the ECDSAInvalidSignature error its recovery helper reverts with when no address comes back
    {"bytecode": "0x61b1f4d5db2436c089593828c26f21e25c4a9c9d", "has": "0xf645eedf"}
    found: present in 6,239 bytes
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x61b1f4d5db2436c089593828c26f21e25c4a9c9d", "has": "0x1626ba7e", "absent": true}
    found: absent in 6,239 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0x61b1f4d5db2436c089593828c26f21e25c4a9c9d", "has": "0x20c13b0b", "absent": true}
    found: absent in 6,239 bytes
- [ok] permit-ok: a valid EIP-2612 signature for the owner passes at the block, sent by a caller that is not the owner
    {"call": "0x61b1f4d5db2436c089593828c26f21e25c4a9c9d", "data": "0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001bce83cc9d1baedfb73c5163bf166f349930f1b791a80529184c4ebfae4c4062f50649300dccb0207e39a936843a6aec9c4b450eb5b743f551597e7ed51adb45ff", "is": "0x"}
    found: 0x
- [ok] permit-bad: the same signature is refused when the owner argument is another account, with the recovered address and that owner in the error
    {"call": "0x61b1f4d5db2436c089593828c26f21e25c4a9c9d", "data": "0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001bec7f347dd83265e8871767bfd45e2e63c3ade19a0cb9e085ca732ceb835e277142d128b6f332e1bef9249a773c0e404b9a005f90c7472ae039cd4d0bf19a5e87", "reverts_with": "0x4b800e460000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000beef"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x4b800e460000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000)
- [ok] permit-sets: a permit and an allowance read in one call show the allowance set to 1,000 by that signature
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "data": "0x252dba4200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000061b1f4d5db2436c089593828c26f21e25c4a9c9d000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e4d505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001bce83cc9d1baedfb73c5163bf166f349930f1b791a80529184c4ebfae4c4062f50649300dccb0207e39a936843a6aec9c4b450eb5b743f551597e7ed51adb45ff0000000000000000000000000000000000000000000000000000000000000000000000000000000061b1f4d5db2436c089593828c26f21e25c4a9c9d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000044dd62ed3e0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000", "is": "0x0000000000000000000000000000000000000000000000000000000001936d5700000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000003e8"}
    found: 0x0000000000000000000000000000000000000000000000000000000001936d570000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000
- [ok] approve-call: an account approves a spender by calling approve directly, with no signature
    {"call": "0x61b1f4d5db2436c089593828c26f21e25c4a9c9d", "fn": "approve(address,uint256)(bool)", "args": ["0x000000000000000000000000000000000000dEaD", 5], "from": "0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf", "is": true}
    found: True
- [ok] approve-tx: a direct approve call to the token succeeded at block 26,417,684
    {"tx": "0xb80155855c49d1a05da7bcd9467f85d42d9a80ebdbe8c37c178c096c33b9cb55", "to": "0x61b1f4d5db2436c089593828c26f21e25c4a9c9d", "ok": true}
    found: block 26,417,684, to 0x61b1f4d5db2436c089593828c26f21e25c4a9c9d, succeeded
- [ok] approve-allowance: the unlimited allowance that direct approve left at Permit2 is still set at the block
    {"call": "0x61b1f4d5db2436c089593828c26f21e25c4a9c9d", "fn": "allowance(address,address)(uint256)", "args": ["0x92e18f496652c522142d887a882c8704e4bcb60d", "0x000000000022D473030F116dDEE9F6B43aC78BA3"], "is": "115792089237316195423570985008687907853269984665640564039457584007913129639935"}
    found: 115792089237316195423570985008687907853269984665640564039457584007913129639935
- [ok] name: the token calls itself Wrapped Zero Chill Units
    {"call": "0x61b1f4d5db2436c089593828c26f21e25c4a9c9d", "fn": "name()(string)", "is": "Wrapped Zero Chill Units"}
    found: Wrapped Zero Chill Units
- [ok] symbol: the token's symbol is wZCU
    {"call": "0x61b1f4d5db2436c089593828c26f21e25c4a9c9d", "fn": "symbol()(string)", "is": "wZCU"}
    found: wZCU
- [ok] supply: the token's supply is 111,732.5 wZCU at the block
    {"call": "0x61b1f4d5db2436c089593828c26f21e25c4a9c9d", "fn": "totalSupply()(uint256)", "is": "111732500000000000000000"}
    found: 111732500000000000000000
- [ok] paused: the token is not paused at the block
    {"call": "0x61b1f4d5db2436c089593828c26f21e25c4a9c9d", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] moved: the last transfer of the token is at block 26,417,686, in the 2,000 blocks before the block
    {"logs": "0x61b1f4d5db2436c089593828c26f21e25c4a9c9d", "topic": "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef", "from": 26415688, "to": 26417686, "min": 1}
    found: 5 logs in blocks 26,415,688 to 26,417,686, the last in block 26,417,686
- [ok] not-proxy: the EIP-1967 implementation slot is zero, so the address is not a proxy
    {"storage": "0x61b1f4d5db2436c089593828c26f21e25c4a9c9d", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] admin-slot: the EIP-1967 admin slot is zero, so no admin can upgrade or reconfigure it
    {"storage": "0x61b1f4d5db2436c089593828c26f21e25c4a9c9d", "slot": "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103", "is": "0x0"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] mint-role: mint refuses an account without MINTER_ROLE
    {"call": "0x61b1f4d5db2436c089593828c26f21e25c4a9c9d", "fn": "mint(address,uint256)()", "args": ["0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf", 1], "from": "0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf", "reverts_with": "0xe2517d3f0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xe2517d3f0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf9f2df0fed2c77648de5860)
- [ok] mintwrapped-role: mintWrapped refuses an account without MINTER_ROLE
    {"call": "0x61b1f4d5db2436c089593828c26f21e25c4a9c9d", "fn": "mintWrapped(address,uint256,string)()", "args": ["0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf", 1, "x"], "from": "0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf", "reverts_with": "0xe2517d3f0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xe2517d3f0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf9f2df0fed2c77648de5860)
- [skip] eip: the change keeps a recovery for an EIP-7702 delegation and returns nothing for real code
    {"ref": "https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
