# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Holders of the test token whose accounts take real code lose permit

Contract: test 0xdba9c3de0d41a4247d74ca17b1a098366fcd9314
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 9 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0xdba9c3de0d41a4247d74ca17b1a098366fcd9314#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct call still works.

What happens: The token named test lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0xdba9c3de0d41a4247d74ca17b1a098366fcd9314#code) recovers the signer with ECDSA and must equal the holder named in the call.
- [approve](https://etherscan.io/address/0xdba9c3de0d41a4247d74ca17b1a098366fcd9314#code) sets the caller's allowance without a signature.

# Sentences of What happens

- what-1: The token named test lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call.  (checks: permit-fn, approve-fn, permit-exec, approve-exec)
- what-2: A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.  (checks: no-1271, permit-signer, permit-code-owner)

# Other parts and their checks

- evidence-1: checks permit-signer, permit-fn
- evidence-2: checks approve-fn, approve-exec
- justification: checks permit-fn, approve-fn
- action: checks approve-fn, approve-exec
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode
- facts the author states beside the tool's: {"name": "test"}

# The author's checks, as run

- [ok] code: the address holds this contract's 13,810-byte runtime code
    {"code": "0xdba9c3de0d41a4247d74ca17b1a098366fcd9314", "is": "contract", "bytes": 13810}
    found: contract, 13,810 bytes
- [ok] permit-fn: the code has the permit entry point
    {"selector": "0xdba9c3de0d41a4247d74ca17b1a098366fcd9314", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] approve-fn: the code has a direct approve
    {"selector": "0xdba9c3de0d41a4247d74ca17b1a098366fcd9314", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] typehash: the code holds the standard ERC-2612 Permit typehash
    {"bytecode": "0xdba9c3de0d41a4247d74ca17b1a098366fcd9314", "has": "0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9"}
    found: present in 13,810 bytes
- [ok] ecrecover-call: the code makes a staticcall to the ecrecover precompile (address 0x01) with all gas forwarded
    {"bytecode": "0xdba9c3de0d41a4247d74ca17b1a098366fcd9314", "has": "0x60015afa"}
    found: present in 13,810 bytes
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector in the plain form; the compiled shifted form is checked separately
    {"bytecode": "0xdba9c3de0d41a4247d74ca17b1a098366fcd9314", "has": "0x1626ba7e", "absent": true}
    found: absent in 13,810 bytes
- [ok] no-1271-shifted: no PUSH4-of-the-selector byte shape of a compiled ERC-1271 check
    {"bytecode": "0xdba9c3de0d41a4247d74ca17b1a098366fcd9314", "has": "0x630b135d3f60e11b", "absent": true}
    found: absent in 13,810 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0xdba9c3de0d41a4247d74ca17b1a098366fcd9314", "has": "0x20c13b0b", "absent": true}
    found: absent in 13,810 bytes
- [ok] name-fn: the token's name is test
    {"call": "0xdba9c3de0d41a4247d74ca17b1a098366fcd9314", "fn": "name()(string)", "is": "test"}
    found: test
- [ok] symbol-fn: the token's symbol is test
    {"call": "0xdba9c3de0d41a4247d74ca17b1a098366fcd9314", "fn": "symbol()(string)", "is": "test"}
    found: test
- [ok] supply: the token has a supply at this address: it is in use here
    {"call": "0xdba9c3de0d41a4247d74ca17b1a098366fcd9314", "fn": "totalSupply()(uint256)", "is": 104974298269624823938831998}
    found: 104974298269624823938831998
- [ok] permit-signer: a signature that recovers elsewhere reverts naming the recovered address and the holder argument
    {"call": "0xdba9c3de0d41a4247d74ca17b1a098366fcd9314", "data": "0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001", "reverts_with": "0x4b800e46000000000000000000000000a07b220987f5434cc260b1c3035d08bf8041dbd1000000000000000000000000000000000000000000000000000000000000dead"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x4b800e46000000000000000000000000a07b220987f5434cc260b1c3035d08bf8041dbd10000000000000000000000)
- [ok] permit-exec: a correctly signed permit succeeds while the caller is not the holder: the signed holder is the owner argument, not the caller
    {"call": "0xdba9c3de0d41a4247d74ca17b1a098366fcd9314", "data": "0xd505accf00000000000000000000000024aa636859555b468b0e044b208da098e528a7ba00000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bb3f9a85ee46ea399dd311dcbee75d3ac1ed028b3582c4988ffe6cdf8ae7a38787f5ca7891c9e6623296f1d05cc8c73b699bf864f75307a81f4981f113d9100b0", "from": "0x0000000000000000000000000000000000001234", "is": "0x"}
    found: 0x
- [ok] permit-code-owner: with real code at the holder's account the same permit still succeeds today: the path never consults it
    {"call": "0xdba9c3de0d41a4247d74ca17b1a098366fcd9314", "data": "0xd505accf00000000000000000000000024aa636859555b468b0e044b208da098e528a7ba00000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bb3f9a85ee46ea399dd311dcbee75d3ac1ed028b3582c4988ffe6cdf8ae7a38787f5ca7891c9e6623296f1d05cc8c73b699bf864f75307a81f4981f113d9100b0", "from": "0x0000000000000000000000000000000000001234", "override": {"0x24aa636859555b468b0e044b208da098e528a7ba": {"code": "0x60006000fd"}}, "is": "0x"}
    found: 0x
- [ok] approve-exec: approve succeeds without a signature
    {"call": "0xdba9c3de0d41a4247d74ca17b1a098366fcd9314", "fn": "approve(address,uint256)(bool)", "args": ["0x00000000000000000000000000000000000beef0", 1000], "from": "0x0000000000000000000000000000000000001234", "is": true}
    found: True
