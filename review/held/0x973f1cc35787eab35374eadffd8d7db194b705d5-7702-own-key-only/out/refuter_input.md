# The author proposes: not-affected

This address already holds 18,491 bytes of real code. The recovery at 0x45c compares its result with ADDRESS at 0x48f–0x4a6. In a direct call that means this deployed contract, not a signing account that can migrate to real code. Under delegation the comparison instead uses the delegating account, whose EIP-7702 designation remains exempt. A later migration by that account concerns its own address.

# The author's checks, as run

- [ok] runtime: The address already has full runtime code rather than an EIP-7702 designation.
    {"code": "0x973f1cc35787eab35374eadffd8d7db194b705d5", "is": "contract", "bytes": 18491}
    found: contract, 18,491 bytes
- [ok] self: The runtime sets up precompile 1, calls it with GAS and compares the returned address with ADDRESS.
    {"bytecode": "0x973f1cc35787eab35374eadffd8d7db194b705d5", "has": "0x60018c8c8c8c8c8c60405160200161041696959493929190613df4565b604051602081830303815290604052805190602001208386866040515f815260200160405260405161044b9493929190613e5d565b6020604051602081039080840390855afa15801561046b573d5f5f3e3d5ffd5b5050506020604051035190508073ffffffffffffffffffffffffffffffffffffffff163073ffffffffffffffffffffffffffffffffffffffff16146104e557"}
    found: present in 18,491 bytes
