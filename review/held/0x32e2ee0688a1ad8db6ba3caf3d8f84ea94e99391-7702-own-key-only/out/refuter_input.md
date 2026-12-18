# The author proposes: not-affected

This address already has 8,050 bytes of real code. Its signed paths recover a signer and require the executing address itself. A direct call therefore needs a signature for the deployed contract address even today. There is no delegated key here to lose on migration. A separate account running this logic by delegation would compare against its own address and would face the migration issue if it installed the logic as real code.

# The author's checks, as run

- [ok] runtime: The row address has real runtime code at the pinned block, distinct from a delegation indicator.
    {"code": "0x32e2ee0688a1ad8db6ba3caf3d8f84ea94e99391", "is": "contract", "bytes": 8050}
    found: contract, 8,050 bytes
- [ok] recover: The helper at 0x1d93 calls precompile 1 and rejects zero recovery.
    {"bytecode": "0x32e2ee0688a1ad8db6ba3caf3d8f84ea94e99391", "has": "0x82805260015afa1561066d575f516001600160a01b03811615611e05579056"}
    found: present in 8,050 bytes
- [ok] match: The helper returns to 0x1845, where the masked signer is compared with ADDRESS and passed to the guard.
    {"bytecode": "0x32e2ee0688a1ad8db6ba3caf3d8f84ea94e99391", "has": "0x83611d93565b6001600160a01b031630146117ec565b"}
    found: present in 8,050 bytes
- [ok] second: The second path also returns from recovery to the same address comparison.
    {"bytecode": "0x32e2ee0688a1ad8db6ba3caf3d8f84ea94e99391", "has": "0x61184593969596611d5a565b95369161140a565b84611d9356"}
    found: present in 8,050 bytes
- [ok] guard: The guard at 0x17ec reverts on a failed comparison.
    {"bytecode": "0x32e2ee0688a1ad8db6ba3caf3d8f84ea94e99391", "has": "0x5b156117f357565b60405162461bcd60e51b81526020600482015260096024820152682130b229b4b3b732b960b91b6044820152606490fd"}
    found: present in 8,050 bytes
