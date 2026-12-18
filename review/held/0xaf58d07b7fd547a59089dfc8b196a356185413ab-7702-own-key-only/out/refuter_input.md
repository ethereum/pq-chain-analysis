# The author proposes: not-affected

This address already has 3,062 bytes of real code. The signed path compares the recovered signer with the address running the code and advances its nonce on success. The nonce here is zero. A delegating account checks its own address and updates its own storage. Migration of that account to real code would affect it separately. This deployment has no such transition.

# The author's checks, as run

- [ok] runtime: The address already carries a full runtime, not a delegation indicator.
    {"code": "0xaf58d07b7fd547a59089dfc8b196a356185413ab", "bytes": 3062, "is": "contract"}
    found: contract, 3,062 bytes
- [ok] counter: The local signed operation counter reads zero.
    {"call": "0xaf58d07b7fd547a59089dfc8b196a356185413ab", "fn": "nonce()(uint256)", "is": 0}
    found: 0
- [ok] recover: The signature routine calls precompile 1 with GAS.
    {"bytecode": "0xaf58d07b7fd547a59089dfc8b196a356185413ab", "has": "0x60019060a0016020604051602081039080840390855afa"}
    found: present in 3,062 bytes
- [ok] self: The recovery return at 0x40d must match ADDRESS to take the success branch.
    {"bytecode": "0xaf58d07b7fd547a59089dfc8b196a356185413ab", "has": "0x61050392505050565b90506001600160a01b038116301461045b57"}
    found: present in 3,062 bytes
- [ok] increment: The success path updates the slot zero counter at 0x482.
    {"bytecode": "0xaf58d07b7fd547a59089dfc8b196a356185413ab", "has": "0x5b5f80549081908061047f83610a51565b90915550"}
    found: present in 3,062 bytes
- [ok] getter: The nonce getter reads slot zero.
    {"bytecode": "0xaf58d07b7fd547a59089dfc8b196a356185413ab", "has": "0x5b5061022d5f548156"}
    found: present in 3,062 bytes
