# The author proposes: not-affected

This address already has 5,018 bytes of real code and initialization is disabled here. Its signature check compares the recovered signer with the executing address. This deployment is not a signing account moving from delegation to real code. Under delegation the comparison instead uses the separate account, which remains recoverable under EIP-8151 while delegated.

# The author's checks, as run

- [ok] runtime: The address already has real contract code.
    {"code": "0x7c86128ba6e7d996e086f4f4947d0575886c38c3", "is": "contract", "bytes": 5018}
    found: contract, 5,018 bytes
- [ok] slot: Initialization reads this version slot at offset 0x29b.
    {"bytecode": "0x7c86128ba6e7d996e086f4f4947d0575886c38c3", "has": "0x7ff0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a008054"}
    found: present in 5,018 bytes
- [ok] init: The initialization version is the maximum uint64.
    {"storage": "0x7c86128ba6e7d996e086f4f4947d0575886c38c3", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": "0x000000000000000000000000000000000000000000000000ffffffffffffffff"}
    found: 0x000000000000000000000000000000000000000000000000ffffffffffffffff
- [ok] nonce: The contract reports zero for its own signing nonce.
    {"call": "0x7c86128ba6e7d996e086f4f4947d0575886c38c3", "fn": "nonces(address)(uint256)", "args": ["0x7c86128ba6e7d996e086f4f4947d0575886c38c3"], "is": 0}
    found: 0
- [ok] self: At 0x204 the signature validator masks the recovered address and compares it with ADDRESS.
    {"bytecode": "0x7c86128ba6e7d996e086f4f4947d0575886c38c3", "has": "0x73ffffffffffffffffffffffffffffffffffffffff82163014801561023857"}
    found: present in 5,018 bytes
