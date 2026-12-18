# The author proposes: not-affected

This deployment already has real code. Its signed batch requires recovery of the executing address itself. The deployment has no account key to migrate. Under delegation the comparison instead uses the delegating account, which EIP-8151 still allows to sign. Installing this logic as real code at that account would affect a different address.

# The author's checks, as run

- [ok] runtime: The reviewed address already has 3,333 bytes of real code.
    {"code": "0x26dd27babb3a80feb73bd1cbea34ee87609a6f14", "bytes": 3333, "is": "contract"}
    found: contract, 3,333 bytes
- [ok] recover: The signature routine forwards available gas to ecrecover and reverts on empty output.
    {"bytecode": "0x26dd27babb3a80feb73bd1cbea34ee87609a6f14", "has": "5b5f60405160011561054d578251604081146104e657604181146105055750610540565b6040840151601b8160ff1c016020528060011b60011c60605250610518565b60608401515f1a60205260408401516060525b50835f5260208301516040526020600160805f60015afa5191505f606052806040523d61054d575b638baa579f5f526004601cfd5b509291505056"}
    found: present in 3,333 bytes
- [ok] self: The routine returns to 0x2bd. The comparison requires the recovered address to equal ADDRESS before proceeding to the batch loop.
    {"bytecode": "0x26dd27babb3a80feb73bd1cbea34ee87609a6f14", "has": "5f6102bd8288888080601f0160208091040260200160405190810160405280939291908181526020018383808284375f81840152601f19601f820116905080830192505050505050506104c3565b90503073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610324576040517f8baa579f00000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b61032e898961055456"}
    found: present in 3,333 bytes
