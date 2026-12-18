# The author proposes: not-affected

This deployment already has real code. Both recoveries require the executing address itself and the local self-indexed slot is zero. Under delegation the signer is the delegating account, whose migration would affect that account. This deployment itself has no delegation to lose.

# The author's checks, as run

- [ok] runtime: This address already has real contract code, not a delegation indicator.
    {"code": "0x63e1197aa86985687d66bcd43c61e62fc01477e9", "bytes": 3542, "is": "contract"}
    found: contract, 3,542 bytes
- [ok] first: The first recovery calls precompile 1 and requires the result to equal ADDRESS before writing the self-indexed mapping at slot zero.
    {"bytecode": "0x63e1197aa86985687d66bcd43c61e62fc01477e9", "has": "0x6001858386866040515f8152602001604052604051610501949392919093845260ff9290921660208401526040830152606082015260800190565b6020604051602081039080840390855afa158015610521573d5f803e3d5ffd5b5050604051601f1901519150506001600160a01b03811630146105565760405162a624d160e31b815260040160405180910390fd5b305f908152602081905260408082208b9055"}
    found: present in 3,542 bytes
- [ok] second: The second recovery calls precompile 1 and requires the result to equal ADDRESS before writing the self-indexed mapping at slot zero.
    {"bytecode": "0x63e1197aa86985687d66bcd43c61e62fc01477e9", "has": "0x6001858386866040515f815260200160405260405161074b949392919093845260ff9290921660208401526040830152606082015260800190565b6020604051602081039080840390855afa15801561076b573d5f803e3d5ffd5b5050604051601f1901519150506001600160a01b03811630146107a05760405162a624d160e31b815260040160405180910390fd5b305f908152602081905260408082208b9055"}
    found: present in 3,542 bytes
- [ok] state: The slot for this address in mapping zero is zero.
    {"storage": "0x63e1197aa86985687d66bcd43c61e62fc01477e9", "slot": "0xc20e1b6e49a5ad9c684ad00b16264751d73d1e8dc1b0aa63aedfa412a8acccf2", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
