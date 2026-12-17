# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Payments and refunds stop if the permit signer moves to real code

Contract: unnamed 0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb#code)

Why this severity: The permit functions stop working only if the signer's account takes real code; the admin can replace the signer first.

What happens: Payments, refunds and permit checks require an ECDSA signature from the signer key stored in the contract. If the signer's account takes real code, its signatures stop recovering and these calls revert until the admin replaces the signer with setAuthorizer. An EIP-7702 delegation keeps working.

What the team can do: Replace the signer with setAuthorizer before the signer's account takes real code.

Evidence:
- The [proxy](https://etherscan.io/address/0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb#code) delegates to unverified [implementation](https://etherscan.io/address/0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944#code) 0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944, whose bytecode calls ecrecover and compares the result with storage slot 0x68.
- The [stored signer](https://etherscan.io/address/0x8b26edb4048fcc1b15e9fef3ee7e9757b98c985a) has no code; the [admin](https://etherscan.io/address/0x9487e4d57c777769df4495aa9795ee7c6b54f9d2) can replace the signer with setAuthorizer.
- Two payments are recorded in the [contract's storage](https://etherscan.io/address/0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb#code) (records 1 and 2).

# Sentences of What happens

- what-1: Payments, refunds and permit checks require an ECDSA signature from the signer key stored in the contract.  (checks: ec-permit1, ec-permit2, signer-slot, signer-load, pay-bad, pay-good, refund-bad, refund-good, permit1-bad, permit1-good, permit2-bad, permit2-good)
- what-2: If the signer's account takes real code, its signatures stop recovering and these calls revert until the admin replaces the signer with setAuthorizer.  (checks: eip, zero-revert, inv-str, ec-permit1, ec-permit2, pay-bad, refund-bad, permit1-bad, permit2-bad, admin-slot, admin-code, admin-nonce, sel-setauth, setauth-store, setauth-admin, setauth-other, setauth-zero)
- what-3: An EIP-7702 delegation keeps working.  (checks: eip)

# Other parts and their checks

- evidence-1: checks proxy-code, impl-code, ec-permit1, ec-permit2, signer-slot, signer-load, permit2-bad, permit2-good
- evidence-2: checks signer-slot, signer-code, signer-nonce, admin-slot, admin-code, admin-nonce, sel-setauth, setauth-admin, setauth-other
- evidence-3: checks pay-count, record1, record2, paid-map
- justification: checks eip, ec-permit1, ec-permit2, ec-gas1, ec-gas2, signer-slot, admin-slot, admin-code, admin-nonce, sel-setauth, setauth-admin, setauth-store
- action: checks sel-setauth, setauth-admin, setauth-store, admin-slot, eip
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] proxy-code: the proxy address holds 2,112 bytes of proxy code
    {"code": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "is": "contract", "bytes": 2112}
    found: contract, 2,112 bytes
- [ok] impl-code: the implementation address holds the 4,942-byte runtime code
    {"code": "0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944", "is": "contract", "bytes": 4942}
    found: contract, 4,942 bytes
- [ok] signer-code: the stored signer account has no code at the block
    {"code": "0x8b26edb4048fcc1b15e9fef3ee7e9757b98c985a", "is": "empty"}
    found: empty, 0 bytes
- [ok] admin-code: the admin account has no code at the block
    {"code": "0x9487e4d57c777769df4495aa9795ee7c6b54f9d2", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-code: the owner account has no code at the block
    {"code": "0x300b7755fc0f49cc7ce8a68b6446a01929009bbc", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-nonce: the signer account has never sent a transaction
    {"nonce": "0x8b26edb4048fcc1b15e9fef3ee7e9757b98c985a", "is": 0}
    found: 0
- [ok] admin-nonce: the admin account has sent 4 transactions, so it is live
    {"nonce": "0x9487e4d57c777769df4495aa9795ee7c6b54f9d2", "is": 4}
    found: 4
- [ok] owner-nonce: the owner account has sent 18 transactions
    {"nonce": "0x300b7755fc0f49cc7ce8a68b6446a01929009bbc", "is": 18}
    found: 18
- [ok] signer-slot: storage slot 0x68 holds the signer 0x8b26edb4048fcc1b15e9fef3ee7e9757b98c985a
    {"storage": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "slot": "0x68", "is": "0x8b26edb4048fcc1b15e9fef3ee7e9757b98c985a"}
    found: 0x0000000000000000000000008b26edb4048fcc1b15e9fef3ee7e9757b98c985a
- [ok] admin-slot: storage slot 0x69 holds the admin 0x9487e4d57c777769df4495aa9795ee7c6b54f9d2
    {"storage": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "slot": "0x69", "is": "0x9487e4d57c777769df4495aa9795ee7c6b54f9d2"}
    found: 0x0000000000000000000000009487e4d57c777769df4495aa9795ee7c6b54f9d2
- [ok] owner-slot: storage slot 0x33 holds the owner 0x300b7755fc0f49cc7ce8a68b6446a01929009bbc
    {"storage": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "slot": "0x33", "is": "0x300b7755fc0f49cc7ce8a68b6446a01929009bbc"}
    found: 0x000000000000000000000000300b7755fc0f49cc7ce8a68b6446a01929009bbc
- [ok] init-flag: the initializer flag in slot 0 is set, so initialize is closed
    {"storage": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "slot": "0x0", "is": "0x1"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] proxy-impl: the EIP-1967 implementation slot points at the implementation
    {"storage": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944"}
    found: 0x0000000000000000000000008447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944
- [ok] proxy-eip1967-admin: the EIP-1967 admin slot holds the ProxyAdmin contract
    {"storage": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "slot": "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103", "is": "0x289dd2637f9f7aa51eead0f9a0152a2ca0fbaa11"}
    found: 0x000000000000000000000000289dd2637f9f7aa51eead0f9a0152a2ca0fbaa11
- [ok] pay-count: the payment counter in slot 0x65 is 2
    {"storage": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "slot": "0x65", "is": "0x2"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000002
- [ok] record1: payment record 1 holds busnNo 0x2cf1931f62ce725
    {"storage": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "slot": "0xe34b8b74e1cdcaa1b90aa77af7dd89e496ad9a4ae4a4d4759712101c7da2dce6", "is": "0x2cf1931f62ce725"}
    found: 0x00000000000000000000000000000000000000000000000002cf1931f62ce725
- [ok] record1-payer: payment record 1 names the payer 0xde0470b8c9a97495065e07e6d97d63e0e52c2134
    {"storage": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "slot": "0xe34b8b74e1cdcaa1b90aa77af7dd89e496ad9a4ae4a4d4759712101c7da2dce7", "is": "0xde0470b8c9a97495065e07e6d97d63e0e52c2134"}
    found: 0x000000000000000000000000de0470b8c9a97495065e07e6d97d63e0e52c2134
- [ok] record2: payment record 2 holds busnNo 0x2cf1931f77f7041
    {"storage": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "slot": "0x8a9614ba8c677ead4620d2169d8ea794c0a1c3b5c9b380bc9dc10aaa393fb419", "is": "0x2cf1931f77f7041"}
    found: 0x00000000000000000000000000000000000000000000000002cf1931f77f7041
- [ok] paid-map: busnNo 0x2cf1931f62ce725 maps to payment record 1
    {"storage": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "slot": "0x7b4f23600e1365a289ae86659b849f35dea2688a9e8821cb1024c3512a7a94da", "is": "0x1"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] domain-sep: the EIP-712 domain separator in slot 0x6b is set
    {"storage": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "slot": "0x6b", "is": "0x6985fdd2665ce5cf8186f57f4d4a846ba12a79dd89a5c84a60a50e1874bc976a"}
    found: 0x6985fdd2665ce5cf8186f57f4d4a846ba12a79dd89a5c84a60a50e1874bc976a
- [ok] sel-setauth: the implementation has setAuthorizer(address)
    {"selector": "0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944", "fn": "setAuthorizer(address)"}
    found: 0x058a628f present
- [ok] sel-setadmin: the implementation has setAdmin(address)
    {"selector": "0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944", "fn": "setAdmin(address)"}
    found: 0x704b6c02 present
- [ok] sel-init: the implementation has initialize(address,address)
    {"selector": "0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944", "fn": "initialize(address,address)"}
    found: 0x485cc955 present
- [ok] sel-owner: the implementation has owner()
    {"selector": "0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944", "fn": "owner()"}
    found: 0x8da5cb5b present
- [ok] sel-transferowner: the implementation has transferOwnership(address)
    {"selector": "0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944", "fn": "transferOwnership(address)"}
    found: 0xf2fde38b present
- [ok] sel-renounce: the implementation has renounceOwnership()
    {"selector": "0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944", "fn": "renounceOwnership()"}
    found: 0x715018a6 present
- [ok] ec-permit1: the 9-argument permit path calls the ecrecover precompile 0x01
    {"bytecode": "0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944", "has": "6001602094fa"}
    found: present in 4,942 bytes
- [ok] ec-permit2: the 7-argument permit path calls the ecrecover precompile 0x01
    {"bytecode": "0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944", "has": "60015afa"}
    found: present in 4,942 bytes
- [ok] signer-load: the permit digest loads the signer from storage slot 0x68
    {"bytecode": "0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944", "has": "6068546040805160208101"}
    found: present in 4,942 bytes
- [ok] setauth-store: setAuthorizer checks for zero and stores its argument in slot 0x68
    {"bytecode": "0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944", "has": "80156109f3576001600160601b0360a01b6068541617606855"}
    found: present in 4,942 bytes
- [ok] setadmin-store: setAdmin stores its argument in slot 0x69
    {"bytecode": "0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944", "has": "5b16906001600160601b0360a01b1617606955"}
    found: present in 4,942 bytes
- [ok] inv-str: the bytecode holds the revert string Invalid signature
    {"bytecode": "0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944", "has": "496e76616c6964207369676e6174757265"}
    found: present in 4,942 bytes
- [ok] permit-str: the bytecode holds the EIP-712 type string Permit(address signer,...)
    {"bytecode": "0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944", "has": "5065726d69742861646472657373207369676e6572"}
    found: present in 4,942 bytes
- [ok] ec-gas1: the first ecrecover call gets all remaining gas, not a fixed amount
    {"bytecode": "0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944", "has": "905a916000916001602094fa"}
    found: present in 4,942 bytes
- [ok] ec-gas2: the second ecrecover call gets all remaining gas, not a fixed amount
    {"bytecode": "0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944", "has": "039060015afa"}
    found: present in 4,942 bytes
- [ok] owner-call: owner() returns 0x300b7755fc0f49cc7ce8a68b6446a01929009bbc
    {"call": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "fn": "owner()(address)", "is": "0x300b7755fc0f49cc7ce8a68b6446a01929009bbc"}
    found: 0x300b7755fc0f49cc7ce8a68b6446a01929009bbc
- [ok] init-closed: initialize reverts: the proxy is already initialized
    {"call": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "data": "0x485cc95500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002", "from": "0x0000000000000000000000000000000000000003", "reverts_with": "Initializable: contract is already initialized"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Initializable: contract is already initialized', 'data': '0x08c379a000000000000000000000000000000000000000)
- [ok] setauth-admin: the admin can call setAuthorizer to replace the signer
    {"call": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "data": "0x058a628f000000000000000000000000000000000000000000000000000000000000beef", "from": "0x9487e4d57c777769df4495aa9795ee7c6b54f9d2", "is": "0x"}
    found: 0x
- [ok] setauth-other: any other caller cannot call setAuthorizer
    {"call": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "data": "0x058a628f000000000000000000000000000000000000000000000000000000000000beef", "from": "0x0000000000000000000000000000000000000003", "reverts_with": "Illegal user operation"}
    found: reverted (eth_call: {'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001649)
- [ok] setauth-zero: setAuthorizer refuses the zero address
    {"call": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "data": "0x058a628f0000000000000000000000000000000000000000000000000000000000000000", "from": "0x9487e4d57c777769df4495aa9795ee7c6b54f9d2", "reverts_with": "Invalid authorizer"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Invalid authorizer', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000)
- [ok] setadmin-admin: the admin can call setAdmin
    {"call": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "data": "0x704b6c02000000000000000000000000000000000000000000000000000000000000beef", "from": "0x9487e4d57c777769df4495aa9795ee7c6b54f9d2", "is": "0x"}
    found: 0x
- [ok] setadmin-other: any other caller cannot call setAdmin
    {"call": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "data": "0x704b6c02000000000000000000000000000000000000000000000000000000000000beef", "from": "0x0000000000000000000000000000000000000003", "reverts_with": "Illegal user operation"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Illegal user operation', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000)
- [ok] withdraw-other: any other caller cannot withdraw the contract ETH
    {"call": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "data": "0x9e1d5d3500000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000064", "from": "0x0000000000000000000000000000000000000003", "reverts_with": "Illegal user operation"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Illegal user operation', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000)
- [ok] withdraw-nobal: an admin withdraw of 2 ETH reverts because the contract holds 0 ETH
    {"call": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "data": "0x9e1d5d3500000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000001bc16d674ec80000", "from": "0x9487e4d57c777769df4495aa9795ee7c6b54f9d2", "reverts_with": "No balance for withdrawal"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: No balance for withdrawal', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000)
- [ok] eth-bal: the proxy holds 0 ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb"], "is": "0"}
    found: 0
- [ok] pay-bad: a payment with a wrong signature reverts Invalid signature
    {"call": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "data": "0x03421068000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000015b3000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001", "from": "0x1111111111111111111111111111111111111111", "reverts_with": "Invalid signature"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Invalid signature', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000)
- [ok] pay-good: a payment with a valid permit succeeds when slot 0x68 is the signer
    {"call": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "data": "0x03421068000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000001094000000000000000000000000000000000000000000000000000000000000001c7b52dfcf6d3a6c1bea12cfe8f419bcd19fef2501edf142a33bb1745978fb3b2742deffc3a728a2471336d9bc7173441b70dd4ff04be996def42f2d97174b984d", "from": "0x1111111111111111111111111111111111111111", "override": {"0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000068": "0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8"}}}, "is": "0x"}
    found: 0x
- [ok] permit1-bad: the 9-argument permit with a wrong signature reverts Invalid signature
    {"call": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "data": "0x02e7a08400000000000000000000000000000000000000000000000000000000000000090000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000001c800000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000001093000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001", "reverts_with": "Invalid signature"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Invalid signature', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000)
- [ok] permit1-good: the 9-argument permit succeeds when slot 0x68 is the signer
    {"call": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "data": "0x02e7a08400000000000000000000000000000000000000000000000000000000000000090000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000001c800000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000001093000000000000000000000000000000000000000000000000000000000000001c60ef5972813876c7d9a0ec95ccc2c0d4a195342f1fb99f120b8dc75b5633465b1f60e28064864e03586762452c3759c28e2efa075eb77b9c37300d0d8a9bb192", "override": {"0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000068": "0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8"}}}, "is": "0x"}
    found: 0x
- [ok] permit2-bad: the 7-argument permit with a wrong signature reverts Invalid signature
    {"call": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "data": "0x3f3a307d0000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000007b00000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000001092000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001", "reverts_with": "Invalid signature"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Invalid signature', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000)
- [ok] permit2-good: the 7-argument permit succeeds when slot 0x68 is the signer
    {"call": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "data": "0x3f3a307d0000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000007b00000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000001092000000000000000000000000000000000000000000000000000000000000001c7bb118fa8bcca2e376184ebbe6a7a77e037952e016a7cd71d80e917c335958195c01d03b367ca6a4b1e2ccbde4742e9e0f87d750252170a7684b1aa381e3768c", "override": {"0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000068": "0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8"}}}, "is": "0x"}
    found: 0x
- [ok] zero-revert: a signature that recovers nothing reverts Invalid signature
    {"call": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "data": "0x3f3a307d0000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000007b00000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000001092000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "reverts_with": "Invalid signature"}
    found: reverted (eth_call: {'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001149)
- [ok] salt-used: a salt already marked used in mapping 0x6a reverts Salt has be used
    {"call": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "data": "0x3f3a307d0000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000007b00000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000001092000000000000000000000000000000000000000000000000000000000000001c7bb118fa8bcca2e376184ebbe6a7a77e037952e016a7cd71d80e917c335958195c01d03b367ca6a4b1e2ccbde4742e9e0f87d750252170a7684b1aa381e3768c", "override": {"0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000068": "0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8", "0x64b216c506066540514ac6e5ef2d9ec9e4501033242f5ce4e3176554978c4716": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}, "reverts_with": "Salt has be used"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Salt has be used', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000)
- [ok] refund-bad: a refund with a wrong signature reverts Invalid signature
    {"call": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "data": "0x4d335ec400000000000000000000000000000000000000000000000002cf1931f62ce72500000000000000000000000000000000000000000000000002c68af0bb14000000000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000001095000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001", "from": "0xde0470b8c9a97495065e07e6d97d63e0e52c2134", "reverts_with": "Invalid signature"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Invalid signature', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000)
- [ok] refund-good: a refund with a valid permit passes the check and reaches the ETH transfer
    {"call": "0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb", "data": "0x4d335ec400000000000000000000000000000000000000000000000002cf1931f62ce72500000000000000000000000000000000000000000000000002c68af0bb14000000000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000001095000000000000000000000000000000000000000000000000000000000000001bb9db1d13f3c202115173be4e075df134e53b440b07a6c5cfec1e264b28574e6e0427a9022934c3a9b4ea872bbcbcad1386373e7d18e48144850cbfe278bc4237", "from": "0xde0470b8c9a97495065e07e6d97d63e0e52c2134", "override": {"0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000068": "0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8"}}}, "reverts_with": "ETH_TRANSFER_FAILED"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: ETH_TRANSFER_FAILED', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200)
- [skip] eip: EIP-8151 returns nothing from ecrecover for an account with real code and still recovers an EIP-7702 delegation
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
