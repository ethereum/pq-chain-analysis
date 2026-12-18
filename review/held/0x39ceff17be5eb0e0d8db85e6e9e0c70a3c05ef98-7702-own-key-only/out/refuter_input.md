# The author proposes: not-affected

This SponsoredAccount deployment already has real code. Signed execution and signature validation compare the recovered signer with the executing address. A direct call therefore requires the contract’s own address, which is not a delegating account that can lose its signing key path on migration. An account delegating here would check its own address instead. Only that separate account adopting the logic as real code faces the proposed migration issue.

# The author's checks, as run

- [ok] runtime: This address already has 4,502 bytes of real code, distinct from an EIP-7702 delegation.
    {"code": "0x39ceff17be5eb0e0d8db85e6e9e0c70a3c05ef98", "bytes": 4502, "is": "contract"}
    found: contract, 4,502 bytes
- [ok] domain: The SponsoredAccount domain names this deployment as the verifying contract on direct calls.
    {"call": "0x39ceff17be5eb0e0d8db85e6e9e0c70a3c05ef98", "data": "0x84b0196e", "is": "0x0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000100000000000000000000000039ceff17be5eb0e0d8db85e6e9e0c70a3c05ef9800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000001053706f6e736f7265644163636f756e7400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000131000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000012000000000
- [ok] recover: The runtime calls recovery at address 1 with available gas and checks for a zero result.
    {"bytecode": "0x39ceff17be5eb0e0d8db85e6e9e0c70a3c05ef98", "has": "0x60015afa15610ddb575f5173ffffffffffffffffffffffffffffffffffffffff811615610dd157"}
    found: present in 4,502 bytes
- [ok] batch: The signed execution path rejects a recovered address different from ADDRESS.
    {"bytecode": "0x39ceff17be5eb0e0d8db85e6e9e0c70a3c05ef98", "has": "0x5b90929192610cac565b73ffffffffffffffffffffffffffffffffffffffff3091160361078457"}
    found: present in 4,502 bytes
- [ok] validation: Signature validation also tests equality with ADDRESS.
    {"bytecode": "0x39ceff17be5eb0e0d8db85e6e9e0c70a3c05ef98", "has": "0x5b73ffffffffffffffffffffffffffffffffffffffff16301490505f610b3156"}
    found: present in 4,502 bytes
- [ok] context: Domain logic compares ADDRESS against this embedded deployment address.
    {"bytecode": "0x39ceff17be5eb0e0d8db85e6e9e0c70a3c05ef98", "has": "0x5b73ffffffffffffffffffffffffffffffffffffffff7f00000000000000000000000039ceff17be5eb0e0d8db85e6e9e0c70a3c05ef981630148061113757"}
    found: present in 4,502 bytes
