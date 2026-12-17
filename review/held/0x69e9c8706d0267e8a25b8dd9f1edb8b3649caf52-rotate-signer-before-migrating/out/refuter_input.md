# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Signed transfer entry checks the signature against the token owner

Contract: unnamed 0x69e9c8706d0267e8a25b8dd9f1edb8b3649caf52
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 3 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x69e9c8706d0267e8a25b8dd9f1edb8b3649caf52#code)

Why this severity: Owner key's signature passes the signed entry, another key's reverts; the owner's direct transferFrom returns.

What happens: The entry with selector 0x38dbaf31 compares the recovered address with the owner of token 1: the owner key's signature passes, another key's reverts. The owner's direct transferFrom call returns; a stranger's reverts.

What the team can do: (left empty)

Evidence:
- [The code at this address](https://etherscan.io/address/0x69e9c8706d0267e8a25b8dd9f1edb8b3649caf52#code) has the entry with selector 0x38dbaf31 and the owner of token 1 in a storage slot.

# Sentences of What happens

- what-1: The entry with selector 0x38dbaf31 compares the recovered address with the owner of token 1: the owner key's signature passes, another key's reverts.  (checks: sel, slot, owner, own, plain, other)
- what-2: The owner's direct transferFrom call returns; a stranger's reverts.  (checks: direct, stranger)

# Other parts and their checks

- evidence-1: checks sel, slot, owner
- justification: checks own, other, direct
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] sel: the code has an entry with this selector (0x38dbaf31)
    {"selector": "0x69e9c8706d0267e8a25b8dd9f1edb8b3649caf52", "fn": "signedTransfer(address,uint256,bytes,bytes)"}
    found: 0x38dbaf31 present
- [ok] owner: token 1 has this owner
    {"call": "0x69e9c8706d0267e8a25b8dd9f1edb8b3649caf52", "fn": "ownerOf(uint256)(address)", "args": ["1"], "is": "0xbBF7a01141F3c1EB53380219B19e89094f487cDC"}
    found: 0xbbf7a01141f3c1eb53380219b19e89094f487cdc
- [ok] slot: the owner of token 1 sits in this slot
    {"storage": "0x69e9c8706d0267e8a25b8dd9f1edb8b3649caf52", "slot": "0xa15bc60c955c405d20d9149c709e2460f1c2d9a497496a7f46004d1772c3054c", "is": "0x000000000000000000000000bbf7a01141f3c1eb53380219b19e89094f487cdc"}
    found: 0x000000000000000000000000bbf7a01141f3c1eb53380219b19e89094f487cdc
- [ok] no1271: the final ERC-1271 selector is not in the code
    {"bytecode": "0x69e9c8706d0267e8a25b8dd9f1edb8b3649caf52", "has": "1626ba7e", "absent": true}
    found: absent in 9,858 bytes
- [ok] plain: a signature by a throwaway key is rejected while the owner is the real owner
    {"call": "0x69e9c8706d0267e8a25b8dd9f1edb8b3649caf52", "data": "0x38dbaf3100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417bb155e6156cc09e510631182a715992d08a57bce40da11febbcadaac344a7dc06a3daed9c224038f4b940f5a9901ffead222b4b49cb1a88085acc066b4b6d5a1b00000000000000000000000000000000000000000000000000000000000000", "reverts_with": "invalid signature"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: invalid signature', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000)
- [ok] own: the same call returns once the owner of token 1 is the throwaway key (its balance set to 1)
    {"call": "0x69e9c8706d0267e8a25b8dd9f1edb8b3649caf52", "data": "0x38dbaf3100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417bb155e6156cc09e510631182a715992d08a57bce40da11febbcadaac344a7dc06a3daed9c224038f4b940f5a9901ffead222b4b49cb1a88085acc066b4b6d5a1b00000000000000000000000000000000000000000000000000000000000000", "override": {"0x69e9c8706d0267e8a25b8dd9f1edb8b3649caf52": {"stateDiff": {"0xa15bc60c955c405d20d9149c709e2460f1c2d9a497496a7f46004d1772c3054c": "0x000000000000000000000000b47aeece96be19566b888bc2b6a4ee4dd2084fe6", "0xe28e0512f39fdd4b2bea4f3df46d9292a823167492ae96556b1ac8911a30cb74": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}, "is": "0x"}
    found: 0x
- [ok] other: with that owner, a signature by another key is rejected
    {"call": "0x69e9c8706d0267e8a25b8dd9f1edb8b3649caf52", "data": "0x38dbaf3100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417ddd05dfbac14cf9ebb656efc85d055c23a08840b4646399af6d672aeb09f68f0225f8d4f103b0f185457fdf309113e52ac1f7db6c5818eb38079744dfbf0b801c00000000000000000000000000000000000000000000000000000000000000", "override": {"0x69e9c8706d0267e8a25b8dd9f1edb8b3649caf52": {"stateDiff": {"0xa15bc60c955c405d20d9149c709e2460f1c2d9a497496a7f46004d1772c3054c": "0x000000000000000000000000b47aeece96be19566b888bc2b6a4ee4dd2084fe6", "0xe28e0512f39fdd4b2bea4f3df46d9292a823167492ae96556b1ac8911a30cb74": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}, "reverts_with": "invalid signature"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: invalid signature', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000)
- [ok] direct: the owner's direct transferFrom call returns
    {"call": "0x69e9c8706d0267e8a25b8dd9f1edb8b3649caf52", "data": "0x23b872dd000000000000000000000000bbf7a01141f3c1eb53380219b19e89094f487cdc00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001", "from": "0xbBF7a01141F3c1EB53380219B19e89094f487cDC", "is": "0x"}
    found: 0x
- [ok] stranger: another caller's direct call is refused
    {"call": "0x69e9c8706d0267e8a25b8dd9f1edb8b3649caf52", "data": "0x23b872dd000000000000000000000000bbf7a01141f3c1eb53380219b19e89094f487cdc00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001", "from": "0x0000000000000000000000000000000000000002", "reverts_with": "ERC721: caller is not token owner nor approved"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: ERC721: caller is not token owner nor approved', 'data': '0x08c379a000000000000000000000000000000000000000)
