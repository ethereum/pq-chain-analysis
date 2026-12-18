# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Metal token holders lose the signed permit when the account takes real code

Contract: Metal 0xa9dd4a5b5a970a289a8c093f1f159d247b713638
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0xa9dd4a5b5a970a289a8c093f1f159d247b713638#code)

Why this severity: Permit dies for a holder whose account takes real code; direct approve stays, nothing locks: a migration notice.

What happens: Metal (MTL) is a token whose holder can set an allowance by signed permit or direct approve. Permit reverts unless the recovered signer equals the owner argument; an account taking real code loses permit, keeps approve. An EIP-7702 delegation still recovers, so only real code breaks the path.

What the team can do: (left empty)

Evidence:
- [permit](https://etherscan.io/address/0xa9dd4a5b5a970a289a8c093f1f159d247b713638#code) recovers the signature and reverts with an invalid-signer error unless the signer equals the owner argument.
- [The recovery call](https://etherscan.io/address/0xa9dd4a5b5a970a289a8c093f1f159d247b713638#code) forwards all remaining gas, not a fixed amount, so the cost rise cannot stop it for lack of gas.
- The whole 78,588,888 MTL supply sits in the [owner account](https://etherscan.io/address/0x55accb849ea8385ecb223e94995ed1bca8074426), which has no code today.

# Sentences of What happens

- what-1: Metal (MTL) is a token whose holder can set an allowance by signed permit or direct approve.  (checks: token-code, name-call, symbol-call, permit-selector, approve-selector, permit-ok)
- what-2: Permit reverts unless the recovered signer equals the owner argument; an account taking real code loses permit, keeps approve.  (checks: permit-selector, permit-mismatch, permit-ok, ec-call, eip, approve-selector)
- what-3: An EIP-7702 delegation still recovers, so only real code breaks the path.  (checks: eip, ec-call)

# Other parts and their checks

- evidence-1: checks permit-selector, permit-mismatch, permit-ok
- evidence-2: checks ec-call
- evidence-3: checks supply, owner-balance, owner-call, owner-eoa
- justification: checks ec-call, erc1271-absent, approve-selector, eip
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode
- facts the author states beside the tool's: {"name": "Metal"}

# The author's checks, as run

- [ok] token-code: the address runs this contract code at the block
    {"code": "0xa9dd4a5b5a970a289a8c093f1f159d247b713638", "is": "contract", "bytes": 8934}
    found: contract, 8,934 bytes
- [ok] name-call: the token's name is Metal
    {"call": "0xa9dd4a5b5a970a289a8c093f1f159d247b713638", "fn": "name()(string)", "is": "Metal"}
    found: Metal
- [ok] symbol-call: the token's symbol is MTL
    {"call": "0xa9dd4a5b5a970a289a8c093f1f159d247b713638", "fn": "symbol()(string)", "is": "MTL"}
    found: MTL
- [ok] supply: the token has 78,588,888 MTL outstanding
    {"call": "0xa9dd4a5b5a970a289a8c093f1f159d247b713638", "fn": "totalSupply()(uint256)", "is": "7858888800000000"}
    found: 7858888800000000
- [ok] owner-call: the token's owner account is 0x55accb849ea8385ecb223e94995ed1bca8074426
    {"call": "0xa9dd4a5b5a970a289a8c093f1f159d247b713638", "fn": "owner()(address)", "is": "0x55accb849ea8385ecb223e94995ed1bca8074426"}
    found: 0x55accb849ea8385ecb223e94995ed1bca8074426
- [ok] owner-balance: the owner account holds the whole 78,588,888 MTL supply
    {"call": "0xa9dd4a5b5a970a289a8c093f1f159d247b713638", "fn": "balanceOf(address)(uint256)", "args": ["0x55accb849ea8385ecb223e94995ed1bca8074426"], "is": "7858888800000000"}
    found: 7858888800000000
- [ok] owner-eoa: the owner account has no code today
    {"code": "0x55accb849ea8385ecb223e94995ed1bca8074426", "is": "empty"}
    found: empty, 0 bytes
- [ok] permit-selector: permit, the signed allowance path, is in the code
    {"selector": "0xa9dd4a5b5a970a289a8c093f1f159d247b713638", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] approve-selector: approve, the direct allowance path, is in the code
    {"selector": "0xa9dd4a5b5a970a289a8c093f1f159d247b713638", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] erc1271-absent: the code never asks an account to validate a signature itself (the ERC-1271 selector is absent, plain or shifted)
    {"selector": "0xa9dd4a5b5a970a289a8c093f1f159d247b713638", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] ec-call: permit's signature check is a staticcall to the ecrecover precompile (address 1) with all remaining gas, not a fixed amount
    {"bytecode": "0xa9dd4a5b5a970a289a8c093f1f159d247b713638", "has": "0x600060018888888860405160008152602001604052604051611508949392919061223c565b6020604051602081039080840390855afa"}
    found: present in 8,934 bytes
- [ok] permit-mismatch: a signature recovering an address other than the owner argument reverts as an invalid signer
    {"call": "0xa9dd4a5b5a970a289a8c093f1f159d247b713638", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)", "args": ["0x0000000000000000000000000000000000000042", "0x1111111111111111111111111111111111111111", 100000000, 99999999999, 27, "0x4265ce819464c43df23fb0695f467e7db9537b0fd7fa7fce50a18712f20b73f2", "0x4f727caff2a4cb087983d961d3b280a9730fa9b276b1f05aa05b6a27f8fd0238"], "reverts_with": "0x4b800e46"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x4b800e46000000000000000000000000469e0e3b8083fe311fa37e1952e046936b18b89e0000000000000000000000)
- [ok] permit-ok: the same call succeeds when the signer equals the owner argument, an account without code: the signed path is open at the block
    {"call": "0xa9dd4a5b5a970a289a8c093f1f159d247b713638", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()", "args": ["0x469e0e3b8083fe311fa37e1952e046936b18b89e", "0x1111111111111111111111111111111111111111", 100000000, 99999999999, 27, "0xc38da5b0ab914dca13716cf54d7a460c2d64ab37f711b4bd6f8792be4c574270", "0x714b61351b744fb453ea22799160a155e4a8cc852b76bba9bb686c290457ae3f"], "is": "0x"}
    found: 
- [skip] eip: the change: ecrecover returns nothing for an account with real code; a 7702 delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
