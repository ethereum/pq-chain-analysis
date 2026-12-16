# The author proposes: not-affected

Two functions let a holder act by signature: a permit that sets an allowance and a signed transfer. Both recover the signer through one wrapper: it requires the signature's recovery parameter to be 27 or 28, then hands the recovery precompile that parameter minus 27, which is 0 or 1. The precompile only accepts 27 or 28 and returns nothing for 0 or 1, so the recovered address is always zero and both functions revert for every signature. A signature the precompile itself accepts, one that returns the holder's address, still makes the permit revert. The signed path is dead for every caller today, and nothing in this code can revive it: the parameter handling is compiled in, with no upgrade path. The change therefore takes nothing from anyone; the token has no supply at the block, and the same acts stay possible by direct calls that need no signature (the code routes a plain approve and transfer).

Questions:
- The study's row records 13 transactions in its 90-day window, last on 2026-10-13, and the row stands for four addresses that run this code, while the tool's own read found no call to this address in its 90 days. Where that recorded activity belongs, and whether any copy of this code is in use, is not settled here; a copy in use needs a row of its own.

# The author's checks, as run

- [ok] code: the address holds 4,436 bytes of contract code at the block, the code every bytecode check below reads
    {"code": "0x4a4edbfb7869b46ab023082b20780fbc58950894", "is": "contract", "bytes": 4436}
    found: contract, 4,436 bytes
- [ok] typehash: the code contains the standard permit typehash, keccak of Permit(address owner,address spender,uint256 value,uint256 nonce,uint256 deadline)
    {"bytecode": "0x4a4edbfb7869b46ab023082b20780fbc58950894", "has": "0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9"}
    found: present in 4,436 bytes
- [ok] prefix: the code stores the EIP-712 \x19\x01 prefix when it builds the digest it recovers
    {"bytecode": "0x4a4edbfb7869b46ab023082b20780fbc58950894", "has": "0x61190160f01b8152"}
    found: present in 4,436 bytes
- [ok] ds: the code's own signing domain, the value the executed checks' digest is built on
    {"call": "0x4a4edbfb7869b46ab023082b20780fbc58950894", "fn": "DOMAIN_SEPARATOR()(bytes32)", "is": "0x55075b179f2fab16e9937effc1add0686fcea5d9328be77cf2ef05b3f8747dc3"}
    found: 0x55075b179f2fab16e9937effc1add0686fcea5d9328be77cf2ef05b3f8747dc3
- [ok] nonce0: the permit's stored counter is 0 at the block, the value the code hashes into the digest
    {"storage": "0x4a4edbfb7869b46ab023082b20780fbc58950894", "slot": "6", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] sig-valid: asked directly, the recovery precompile returns the holder's address for this signature over this digest: the signature is valid
    {"call": "0x0000000000000000000000000000000000000001", "data": "0xefa796672403db3f3fd36671434868c004b7e8dc6c2ab81df7b6c63a3888eea2000000000000000000000000000000000000000000000000000000000000001b97218d3d6ab380f9e8c7e1121a910af82991f08d76b4353d04ebf8b279d112421cf3cccc91771394355fca929cd57810920c377d5a9e22da9437d4e47358d0c1", "is": "0x000000000000000000000000c435f3f2152841b8cc2d98496bb18277c0628396"}
    found: 0x000000000000000000000000c435f3f2152841b8cc2d98496bb18277c0628396
- [ok] vcheck: the recovery wrapper requires the signature's recovery parameter to be 27 or 28 and reverts for any other value
    {"bytecode": "0x4a4edbfb7869b46ab023082b20780fbc58950894", "has": "0x5f8560ff16601b1480610c6b57508560ff16601c14"}
    found: present in 4,436 bytes
- [ok] ypush: the wrapper pushes the precompile's address 1, the constant 27 and the recovery parameter, and jumps to a helper
    {"bytecode": "0x4a4edbfb7869b46ab023082b20780fbc58950894", "has": "0x600188610caa601b8a6110e556"}
    found: present in 4,436 bytes
- [ok] ysub: the helper masks both values with 0xff and subtracts: the recovery parameter minus 27, which is 0 or 1
    {"bytecode": "0x4a4edbfb7869b46ab023082b20780fbc58950894", "has": "0x60ff8281168282160390811115"}
    found: present in 4,436 bytes
- [ok] ecrecover-call: the wrapper calls the recovery precompile with all gas (the code's only precompile call), passing the digest, the 0-or-1 value, r and s
    {"bytecode": "0x4a4edbfb7869b46ab023082b20780fbc58950894", "has": "0x9080840390855afa"}
    found: present in 4,436 bytes
- [ok] permit-v27: the permit reverts for a v=27 signature that the precompile itself accepts and that returns the holder
    {"call": "0x4a4edbfb7869b46ab023082b20780fbc58950894", "data": "0xd505accf000000000000000000000000c435f3f2152841b8cc2d98496bb18277c0628396000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b97218d3d6ab380f9e8c7e1121a910af82991f08d76b4353d04ebf8b279d112421cf3cccc91771394355fca929cd57810920c377d5a9e22da9437d4e47358d0c1", "from": "0x000000000000000000000000000000000000dead", "reverts_with": "sig0"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: sig0', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000000000000)
- [ok] permit-v28: the same call with recovery parameter 28 reverts the same way
    {"call": "0x4a4edbfb7869b46ab023082b20780fbc58950894", "data": "0xd505accf000000000000000000000000c435f3f2152841b8cc2d98496bb18277c0628396000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c97218d3d6ab380f9e8c7e1121a910af82991f08d76b4353d04ebf8b279d112421cf3cccc91771394355fca929cd57810920c377d5a9e22da9437d4e47358d0c1", "from": "0x000000000000000000000000000000000000dead", "reverts_with": "sig0"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: sig0', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000000000000)
- [ok] permit-v0: with recovery parameter 0 the permit reverts with v: no other parameter reaches the precompile
    {"call": "0x4a4edbfb7869b46ab023082b20780fbc58950894", "data": "0xd505accf000000000000000000000000c435f3f2152841b8cc2d98496bb18277c0628396000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000000097218d3d6ab380f9e8c7e1121a910af82991f08d76b4353d04ebf8b279d112421cf3cccc91771394355fca929cd57810920c377d5a9e22da9437d4e47358d0c1", "from": "0x000000000000000000000000000000000000dead", "reverts_with": "v"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: v', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000000000000000)
- [ok] transfer-sig: the token's other signature-checked function, a signed transfer, reverts the same way; it recovers through the same wrapper
    {"call": "0x4a4edbfb7869b46ab023082b20780fbc58950894", "data": "0xdcdc201d000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000011110000000000000000000000000000000000000000000000000000000000002222", "from": "0x000000000000000000000000000000000000dead", "reverts_with": "sig0"}
    found: reverted (eth_call: {'message': 'execution reverted: sig0', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000)
- [ok] supply0: the token's total supply is 0 at the block, so no holder exists to lose the signed path
    {"call": "0x4a4edbfb7869b46ab023082b20780fbc58950894", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] approve-sel: the code's dispatcher routes a plain approve, which takes no signature
    {"selector": "0x4a4edbfb7869b46ab023082b20780fbc58950894", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] transfer-sel: the code's dispatcher routes a plain transfer, which takes no signature
    {"selector": "0x4a4edbfb7869b46ab023082b20780fbc58950894", "fn": "transfer(address,uint256)"}
    found: 0xa9059cbb present
