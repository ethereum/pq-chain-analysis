# The author proposes: not-affected

At its own address this contract skips the account signature check. It exposes a caller-specific implementation lookup and privileged storage and call operations. Only execution at a different address reaches the ERC-1271 self-key check. Even there a mismatched or empty recovery falls through to a delegated implementation, so that account's signing options depend on its configuration.

# The author's checks, as run

- [ok] dispatch: Empty input stops. The jump to 0xaa requires ADDRESS to differ from this deployment.
    {"bytecode": "0x50ccda91c57e4f2bcb54756aeb000f4cb20f3504", "has": "0x3661000657005b5f3560e01c7f00000000000000000000000050ccda91c57e4f2bcb54756aeb000f4cb20f35048030036100aa57"}
    found: present in 415 bytes
- [ok] local: At 0x34 ordinary callers can read their implementation slot. The privileged branches call or store and stop without signature recovery.
    {"bytecode": "0x50ccda91c57e4f2bcb54756aeb000f4cb20f3504", "has": "0x5073a81dc026cc733784cddc341eb730cee024b106b6331461006657635c60da1b036100625733545f5260205ff35b5f5ffd5b80632129ccbc146100a15763b7bc1c041461007f575f5ffd5b5f8060246044358060040135918291018337816024356004355af11561006257005b6024356004355500"}
    found: present in 415 bytes
- [ok] other: The alternate context dispatches ERC-1271 at 0xf0. Failure at 0x128 jumps to 0xbd for implementation lookup and DELEGATECALL.
    {"bytecode": "0x50ccda91c57e4f2bcb54756aeb000f4cb20f3504", "has": "0x5b9081331461017357631626ba7e146100f0575b5f6004601c602093635c60da1b84525afa15610062575f808051368280378136915af43d5f803e6100ec573d5ffd5b3d5ff35b6024357f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a160448201351060418260040135141661012e575b506100bd56"}
    found: present in 415 bytes
- [ok] recover: At 0x12e recovery must return nonempty data matching ADDRESS for immediate success. An empty result or mismatch jumps back to 0x128.
    {"bytecode": "0x50ccda91c57e4f2bcb54756aeb000f4cb20f3504", "has": "0x5b60246040916004355f526045810135603f5301813760205f60808160015afa1561006257305f51143d151516610164575f610128565b630b135d3f60e11b5f5260205ff3"}
    found: present in 415 bytes
- [ok] direct: A direct ERC-1271 probe with empty signature reverts at the deployed address.
    {"call": "0x50ccda91c57e4f2bcb54756aeb000f4cb20f3504", "fn": "isValidSignature(bytes32,bytes)(bytes4)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x"], "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
