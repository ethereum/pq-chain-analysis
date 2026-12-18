# The author proposes: not-affected

This deployment already has real code. Signed execution requires recovery of the executing address itself, and direct execution requires a self-call. The execution counter here remains zero. A separate account delegating here checks its own address and remains exempt while delegated. Only that account adopting this logic as real code faces the migration risk.

# The author's checks, as run

- [ok] runtime: This deployment already has real code.
    {"code": "0xa4ee03cb98beba71fe8ef7f669909dfadc62d8fa", "bytes": 2613, "is": "contract"}
    found: contract, 2,613 bytes
- [ok] nonce: The execution counter here is zero.
    {"call": "0xa4ee03cb98beba71fe8ef7f669909dfadc62d8fa", "fn": "nonce()(uint256)", "is": 0}
    found: 0
- [ok] recover: Recovery calls precompile 1 with GAS.
    {"bytecode": "0xa4ee03cb98beba71fe8ef7f669909dfadc62d8fa", "has": "0x60019060a0016020604051602081039080840390855afa"}
    found: present in 2,613 bytes
- [ok] self: The recovered signer must equal ADDRESS.
    {"bytecode": "0xa4ee03cb98beba71fe8ef7f669909dfadc62d8fa", "has": "0x61034292505050565b90506001600160a01b038116301461029b57"}
    found: present in 2,613 bytes
- [ok] batch: Success enters the batch routine which updates slot zero.
    {"bytecode": "0xa4ee03cb98beba71fe8ef7f669909dfadc62d8fa", "has": "0x5b6102a588886102af565b5050505050505050565b5f8054908190806102bf83610890565b9190505550"}
    found: present in 2,613 bytes
- [ok] inc: The counter increment rejects overflow.
    {"bytecode": "0xa4ee03cb98beba71fe8ef7f669909dfadc62d8fa", "has": "0x5b5f600182016108ad57634e487b7160e01b5f52601160045260245ffd5b506001019056"}
    found: present in 2,613 bytes
- [ok] direct: Direct execution requires a self-call.
    {"bytecode": "0xa4ee03cb98beba71fe8ef7f669909dfadc62d8fa", "has": "0x5b3330146100d157"}
    found: present in 2,613 bytes
- [ok] getter: The nonce getter reads slot zero.
    {"bytecode": "0xa4ee03cb98beba71fe8ef7f669909dfadc62d8fa", "has": "0x5b34801561006e575f80fd5b506100775f548156"}
    found: present in 2,613 bytes
