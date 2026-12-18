# The author proposes: not-affected

This address already has real code. Its ERC-1271 check compares the recovered signer with the address where the check runs. Here that is the deployed contract itself, so there is no signing account here moving from delegation to real code. Under delegation the comparison instead names the delegating account. That separate account still recovers while delegated and would face the migration issue if it adopted this logic as real code.

# The author's checks, as run

- [ok] runtime: The address already has real runtime code at the pinned block.
    {"code": "0x9010e920d1f981c9aa831c709b417a15f333122d", "is": "contract", "bytes": 2377}
    found: contract, 2,377 bytes
- [ok] dispatch: The ERC-1271 selector jumps to 0x57.
    {"bytecode": "0x9010e920d1f981c9aa831c709b417a15f333122d", "has": "0x631626ba7e1461005757"}
    found: present in 2,377 bytes
- [ok] entry: After decoding, the signature check jumps to 0x569.
    {"bytecode": "0x9010e920d1f981c9aa831c709b417a15f333122d", "has": "0x5b348015610062575f80fd5b50610076610071366004610647565b61056956"}
    found: present in 2,377 bytes
- [ok] self: The validator calls recovery with GAS and returns ERC-1271 success when the recovered address matches ADDRESS, failure otherwise.
    {"bytecode": "0x9010e920d1f981c9aa831c709b417a15f333122d", "has": "0x5b604080515f808252602080830180855287905285840135821a938301849052853560608401819052908601356080840181905291939092849060019060a0016020604051602081039080840390855afa1580156105c8573d5f803e3d5ffd5b5050604051601f190151915050306001600160a01b038216036105f95750630b135d3f60e11b935061060992505050565b506001600160e01b031993505050505b939250505056"}
    found: present in 2,377 bytes
