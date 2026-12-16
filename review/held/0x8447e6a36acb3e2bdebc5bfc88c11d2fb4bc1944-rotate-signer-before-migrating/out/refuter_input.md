# The author proposes: not-affected

0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944 is implementation code, not a live instance: its own storage was never initialized (the initializer flag in slot 0, the owner in slot 0x33, the signer in slot 0x68 and the admin in slot 0x69 are all zero at block 26,438,999), an unprivileged call of initialize(address,address) still succeeds, and it holds no ETH. Its code runs at the proxy 0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb, whose EIP-1967 implementation slot points at this address and whose own storage is initialized (owner 0x300b7755fc0f49cc7ce8a68b6446a01929009bbc, signer 0x8b26edb4048fcc1b15e9fef3ee7e9757b98c985a, admin 0x9487e4d57c777769df4495aa9795ee7c6b54f9d2). That proxy is the copy in use and belongs in its own row.

# The author's checks, as run

- [ok] impl-code: this address holds the 4,942-byte implementation code
    {"code": "0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944", "is": "contract", "bytes": 4942}
    found: contract, 4,942 bytes
- [ok] never-init: the initializer flag and initializing bit in slot 0 are zero
    {"storage": "0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944", "slot": "0x0", "is": "0x0"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no-owner: the owner slot is zero at the block
    {"storage": "0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944", "slot": "0x33", "is": "0x0"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no-signer: the stored signer slot is zero at the block
    {"storage": "0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944", "slot": "0x68", "is": "0x0"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no-admin: the admin slot is zero at the block
    {"storage": "0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944", "slot": "0x69", "is": "0x0"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] init-open: initialize(address,address) still succeeds from an unprivileged caller at the block
    {"call": "0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944", "data": "0x485cc95500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002", "from": "0x0000000000000000000000000000000000000003", "is": "0x"}
    found: 0x
- [ok] eth-balance: this address holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944"], "is": "0"}
    found: 0
- [ok] proxy-code: the proxy address holds 2,112 bytes of proxy code
    {"code": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "is": "contract", "bytes": 2112}
    found: contract, 2,112 bytes
- [ok] proxy-impl: the proxy's EIP-1967 implementation slot points at this address
    {"storage": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944"}
    found: 0x0000000000000000000000008447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944
- [ok] proxy-init: the proxy's initializer flag is set, so the proxy was initialized
    {"storage": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "slot": "0x0", "is": "0x1"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] proxy-owner: the proxy's owner slot holds 0x300b7755fc0f49cc7ce8a68b6446a01929009bbc
    {"storage": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "slot": "0x33", "is": "0x300b7755fc0f49cc7ce8a68b6446a01929009bbc"}
    found: 0x000000000000000000000000300b7755fc0f49cc7ce8a68b6446a01929009bbc
- [ok] proxy-signer: the proxy's stored signer slot holds 0x8b26edb4048fcc1b15e9fef3ee7e9757b98c985a
    {"storage": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "slot": "0x68", "is": "0x8b26edb4048fcc1b15e9fef3ee7e9757b98c985a"}
    found: 0x0000000000000000000000008b26edb4048fcc1b15e9fef3ee7e9757b98c985a
- [ok] proxy-admin: the proxy's admin slot holds 0x9487e4d57c777769df4495aa9795ee7c6b54f9d2
    {"storage": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "slot": "0x69", "is": "0x9487e4d57c777769df4495aa9795ee7c6b54f9d2"}
    found: 0x0000000000000000000000009487e4d57c777769df4495aa9795ee7c6b54f9d2
- [ok] proxy-domain: the proxy's EIP-712 domain separator slot is set
    {"storage": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "slot": "0x6b", "is": "0x6985fdd2665ce5cf8186f57f4d4a846ba12a79dd89a5c84a60a50e1874bc976a"}
    found: 0x6985fdd2665ce5cf8186f57f4d4a846ba12a79dd89a5c84a60a50e1874bc976a
