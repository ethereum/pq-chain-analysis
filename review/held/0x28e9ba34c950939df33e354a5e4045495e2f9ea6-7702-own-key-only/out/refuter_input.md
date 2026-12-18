# The author proposes: not-affected

This address already holds real contract code. Both the signature predicate and the sweep compare the recovered signer to the executing address itself (0x207 and 0x280). On a direct call that is this contract, which has no own account key to migrate. No signing path here is lost through its holder moving to real code. With EIP-7702 the comparison instead names the delegating account, which keeps signing while delegated. Taking this logic as real code would affect that separate account. Reader follow-up: the pinned runs table reports one EIP-7702 runner for the family, but the dossier does not identify it. Which account points here and what does it hold?

# The author's checks, as run

- [ok] deployment: This address already has a full contract runtime, not a delegation indicator.
    {"code": "0x28e9ba34c950939df33e354a5e4045495e2f9ea6", "is": "contract", "bytes": 3297}
    found: contract, 3,297 bytes
- [ok] dispatch: The dispatcher routes the signature predicate and the sweep to separate entries.
    {"bytecode": "0x28e9ba34c950939df33e354a5e4045495e2f9ea6", "has": "0x608060405260043610610071575f3560e01c8063a3f4df7e1161004c578063a3f4df7e146100f9578063dcb3422e14610143578063f698da2514610162578063ffa1ad7414610176575f5ffd5b80633bf652561461007c5780633fea3c6a146100b057"}
    found: present in 3,297 bytes
- [ok] predicate: The predicate calls the recovery helper and compares the result to ADDRESS.
    {"bytecode": "0x28e9ba34c950939df33e354a5e4045495e2f9ea6", "has": "0x6107ca92505050565b6001600160a01b03163014915050"}
    found: present in 3,297 bytes
- [ok] sweep: The sweep uses the same helper and requires equality with ADDRESS to proceed.
    {"bytecode": "0x28e9ba34c950939df33e354a5e4045495e2f9ea6", "has": "0x5f6102736101c230898989610636565b90506001600160a01b03811630146102cd57"}
    found: present in 3,297 bytes
- [ok] failure: The branch for a mismatch reports a bad signature.
    {"bytecode": "0x28e9ba34c950939df33e354a5e4045495e2f9ea6", "has": "0x447261696e4578656375746f723a20626164207369676e6174757265"}
    found: present in 3,297 bytes
- [ok] recover: The helper calls precompile 1 with available gas and checks for a nonzero recovered address.
    {"bytecode": "0x28e9ba34c950939df33e354a5e4045495e2f9ea6", "has": "0x60019060a0016020604051602081039080840390855afa158015610961573d5f5f3e3d5ffd5b5050604051601f1901519150506001600160a01b0381166109c457"}
    found: present in 3,297 bytes
