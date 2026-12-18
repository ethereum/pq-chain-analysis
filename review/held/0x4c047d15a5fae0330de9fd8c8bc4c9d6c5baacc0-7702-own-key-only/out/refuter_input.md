# The author proposes: not-affected

This deployment already runs real code. The signed batch requires recovery of this contract's own address, and the other route requires a self-call. The signed batch nonce remains zero. A delegating account uses its own address and nonce. Only that separate account could lose its own signing path by installing this logic as real code.

# The author's checks, as run

- [ok] runtime: This deployment has real code, not a delegation indicator.
    {"code": "0x4c047d15a5fae0330de9fd8c8bc4c9d6c5baacc0", "bytes": 2132, "is": "contract"}
    found: contract, 2,132 bytes
- [ok] nonce: This deployment's nonce is zero.
    {"call": "0x4c047d15a5fae0330de9fd8c8bc4c9d6c5baacc0", "fn": "nonce()(uint256)", "is": 0}
    found: 0
- [ok] entry: The dispatcher has two batch selectors and a nonce getter.
    {"bytecode": "0x4c047d15a5fae0330de9fd8c8bc4c9d6c5baacc0", "has": "0x608060405260043610610036575f3560e01c8063086b4ec1146100415780633f707e6b14610056578063affed0e014610069575f5ffd"}
    found: present in 2,132 bytes
- [ok] guards: The signed batch checks a deadline and slot zero.
    {"bytecode": "0x4c047d15a5fae0330de9fd8c8bc4c9d6c5baacc0", "has": "0x5b834211156100b057604051630407b05b60e31b815260040160405180910390fd5b5f5485146100d157"}
    found: present in 2,132 bytes
- [ok] recover: The signature check forwards gas to precompile one.
    {"bytecode": "0x4c047d15a5fae0330de9fd8c8bc4c9d6c5baacc0", "has": "0x60019060a0016020604051602081039080840390855afa158015610262573d5f5f3e3d5ffd"}
    found: present in 2,132 bytes
- [ok] self: Zero and non-self results revert before the nonce update and batch.
    {"bytecode": "0x4c047d15a5fae0330de9fd8c8bc4c9d6c5baacc0", "has": "0x6001600160a01b038116158061028e57506001600160a01b0381163014155b156102ab576040516282b42960e81b815260040160405180910390fd5b600187015f556102bb898961047556"}
    found: present in 2,132 bytes
- [ok] direct: The second batch entry requires caller equal to the account.
    {"bytecode": "0x4c047d15a5fae0330de9fd8c8bc4c9d6c5baacc0", "has": "0x5b3330146102e5576040516282b42960e81b815260040160405180910390fd5b6102ef828261047556"}
    found: present in 2,132 bytes
- [ok] batch: The batch loop executes CALL.
    {"bytecode": "0x4c047d15a5fae0330de9fd8c8bc4c9d6c5baacc0", "has": "0x5f6040518083038185875af1925050503d"}
    found: present in 2,132 bytes
