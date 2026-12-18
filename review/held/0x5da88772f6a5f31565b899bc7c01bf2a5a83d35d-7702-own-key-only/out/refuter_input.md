# The author proposes: not-affected

This address already runs deployed contract code. The domain check at 0x13f2 embeds this deployment address, while the signature checks at 0xd02 and 0xf1f use the current execution address. There is no transition here from a signing account to real code. A separate account delegating to this deployment checks its own address and remains exempt while delegated. Installing real code there would concern that account.

# The author's checks, as run

- [ok] runtime: The address already has 6,119 bytes of real code at the pinned block.
    {"code": "0x5da88772f6a5f31565b899bc7c01bf2a5a83d35d", "bytes": 6119, "is": "contract"}
    found: contract, 6,119 bytes
- [ok] nonce: The account nonce is one, consistent with contract deployment.
    {"nonce": "0x5da88772f6a5f31565b899bc7c01bf2a5a83d35d", "is": 1}
    found: 1
- [ok] domain: The domain routine compares the execution address with this exact deployment address.
    {"bytecode": "0x5da88772f6a5f31565b899bc7c01bf2a5a83d35d", "has": "0x5b307f0000000000000000000000005da88772f6a5f31565b899bc7c01bf2a5a83d35d6001600160a01b031614806114de57"}
    found: present in 6,119 bytes
- [ok] recover: The call to recovery at address one forwards available gas.
    {"bytecode": "0x5da88772f6a5f31565b899bc7c01bf2a5a83d35d", "has": "0x60015afa156105a3575f51"}
    found: present in 6,119 bytes
- [ok] self: The signature validator compares the masked result with ADDRESS.
    {"bytecode": "0x5da88772f6a5f31565b899bc7c01bf2a5a83d35d", "has": "0x5b6001600160a01b03163014905081610ee156"}
    found: present in 6,119 bytes
- [ok] session: The session check also compares against the current execution address.
    {"bytecode": "0x5da88772f6a5f31565b899bc7c01bf2a5a83d35d", "has": "0x6001600160a01b031630141593508661034956"}
    found: present in 6,119 bytes
