# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
SHROUD holders with real-code accounts lose permit, keep direct approve

Contract: Shroud 0x02e64478b32bc2a075d598e8981dbd89f76bb6e9 · project shroud
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 13 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x02e64478b32bc2a075d598e8981dbd89f76bb6e9#code)

Why this severity: Nothing is locked: a holder whose account takes real code loses the signed approval and keeps the direct one.

What happens: The SHROUD token lets a holder approve a spender by permit signature instead of a transaction. Permit recovers the signer and reverts unless it is the holder named in the call. A holder whose account takes real code loses permit and keeps the direct approve; an EIP-7702 delegation still permits.

What the team can do: Tell holders that once an account takes real code, permit stops for it; the holder can still approve directly from that account.

Evidence:
- [The token's code](https://etherscan.io/address/0x02e64478b32bc2a075d598e8981dbd89f76bb6e9#code) recovers the signer in permit and reverts with an invalid-signer error when it differs from the holder named in the call.
- [What the change does](https://github.com/skylenet/pq-chain-analysis/blob/050d5f5c2854d40da2f3f51a61ff33d8404732f2/studies/eip-8151-impact/README.md): the signature-recovery precompile stops answering an account holding real code; a 7702 delegation still gets an answer.

# Sentences of What happens

- what-1: The SHROUD token lets a holder approve a spender by permit signature instead of a transaction.  (checks: name, symbol, typehash)
- what-2: Permit recovers the signer and reverts unless it is the holder named in the call.  (checks: ecrecover, invalidsigner, livecheck)
- what-3: A holder whose account takes real code loses permit and keeps the direct approve; an EIP-7702 delegation still permits.  (checks: ecrecover, approve, delegation)

# Other parts and their checks

- evidence-1: checks invalidsigner, livecheck, typehash
- evidence-2: checks delegation
- justification: checks ecrecover, approve, delegation
- action: checks approve
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode
- facts the author states beside the tool's: {"name": "Shroud", "project": "shroud"}

# The author's checks, as run

- [ok] name: the token's name, read from the chain
    {"call": "0x02e64478b32bc2a075d598e8981dbd89f76bb6e9", "fn": "name()(string)", "is": "Shroud"}
    found: Shroud
- [ok] symbol: the token's symbol, read from the chain
    {"call": "0x02e64478b32bc2a075d598e8981dbd89f76bb6e9", "fn": "symbol()(string)", "is": "SHROUD"}
    found: SHROUD
- [ok] url: a metadata function returns the project's own page, x.com/Shroud_Privacy
    {"call": "0x02e64478b32bc2a075d598e8981dbd89f76bb6e9", "data": "0x0c55699c", "is": "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001c68747470733a2f2f782e636f6d2f5368726f75645f5072697661637900000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001c68747470733a2f2f782e636f6d2f5368726f75645f5072697661637900000000
- [ok] typehash: permit builds the EIP-2612 digest over the named owner, spender, value, nonce and deadline
    {"bytecode": "0x02e64478b32bc2a075d598e8981dbd89f76bb6e9", "has": "0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9"}
    found: present in 4,031 bytes
- [ok] ecrecover: one static call to the signature-recovery precompile, with all remaining gas forwarded
    {"bytecode": "0x02e64478b32bc2a075d598e8981dbd89f76bb6e9", "has": "0x60015afa"}
    found: present in 4,031 bytes
- [ok] invalidsigner: the invalid-signer error compiled in its pre-shifted shape; the live call below returns its unshifted selector
    {"bytecode": "0x02e64478b32bc2a075d598e8981dbd89f76bb6e9", "has": "0x6325c00723"}
    found: present in 4,031 bytes
- [ok] livecheck: a live permit call whose signature recovers another key reverts with the invalid-signer error naming the recovered address and the owner
    {"call": "0x02e64478b32bc2a075d598e8981dbd89f76bb6e9", "data": "0xd505accf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c98bbd9b2e2f07c72e3a300be567f45cec21cf260b7a6ecc9a7c007e68508cbc8645f183c0a45ba11c247a344b1d1243360d77bd6112f57f80772df3f8023a65a", "reverts_with": "0x4b800e46"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x4b800e460000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000)
- [ok] approve: the direct approve entry reads the spender and the caller, and jumps into the same approval code permit uses
    {"bytecode": "0x02e64478b32bc2a075d598e8981dbd89f76bb6e9", "has": "0x6024359033610e1056"}
    found: present in 4,031 bytes
- [ok] shared: after the owner check passes, permit jumps into the same approval code as the direct approve
    {"bytecode": "0x02e64478b32bc2a075d598e8981dbd89f76bb6e9", "has": "0x6103249350610e1056"}
    found: present in 4,031 bytes
- [ok] erc1271: the ERC-1271 interface selector appears in neither compiled shape, so permit never asks the holder's account
    {"bytecode": "0x02e64478b32bc2a075d598e8981dbd89f76bb6e9", "has": "0x1626ba7e", "absent": true}
    found: absent in 4,031 bytes
- [skip] delegation: the study's own description of the change: the precompile still answers an account whose code is a 7702 delegation
    {"ref": "https://github.com/skylenet/pq-chain-analysis/blob/050d5f5c2854d40da2f3f51a61ff33d8404732f2/studies/eip-8151-impact/README.md"}
    found: a written record, not re-run
