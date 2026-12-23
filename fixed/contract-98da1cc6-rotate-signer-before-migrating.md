---
id: contract-98da1cc6-rotate-signer-before-migrating
format: 2
title: Payments and refunds stop if the permit signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: The permit functions stop working only if the signer's account takes real code; the admin can replace
  the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  code: bytecode
  code_url: https://etherscan.io/address/0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb#code
  proxy_of: '0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944'
  copies: 1
  upgradeable: 'yes'
  admin: '0x289dd2637f9f7aa51eead0f9a0152a2ca0fbaa11'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setAuthorizer before the signer's account takes real code.
evidence_level: bytecode
checks:
- id: proxy-code
  code: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  is: contract
  bytes: 2112
  says: the proxy address holds 2,112 bytes of proxy code
  for:
  - evidence-1
- id: impl-code
  code: '0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944'
  is: contract
  bytes: 4942
  says: the implementation address holds the 4,942-byte runtime code
  for:
  - evidence-1
- id: signer-code
  code: '0x8b26edb4048fcc1b15e9fef3ee7e9757b98c985a'
  is: empty
  says: the stored signer account has no code at the block
  for:
  - evidence-2
- id: admin-code
  code: '0x9487e4d57c777769df4495aa9795ee7c6b54f9d2'
  is: empty
  says: the admin account has no code at the block
  for:
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x300b7755fc0f49cc7ce8a68b6446a01929009bbc'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0x8b26edb4048fcc1b15e9fef3ee7e9757b98c985a'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - evidence-2
- id: admin-nonce
  nonce: '0x9487e4d57c777769df4495aa9795ee7c6b54f9d2'
  is: 4
  says: the admin account has sent 4 transactions, so it is live
  for:
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x300b7755fc0f49cc7ce8a68b6446a01929009bbc'
  is: 18
  says: the owner account has sent 18 transactions
  for:
  - notes
- id: signer-slot
  storage: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  slot: '0x68'
  is: '0x8b26edb4048fcc1b15e9fef3ee7e9757b98c985a'
  says: storage slot 0x68 holds the signer 0x8b26edb4048fcc1b15e9fef3ee7e9757b98c985a
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: admin-slot
  storage: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  slot: '0x69'
  is: '0x9487e4d57c777769df4495aa9795ee7c6b54f9d2'
  says: storage slot 0x69 holds the admin 0x9487e4d57c777769df4495aa9795ee7c6b54f9d2
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-slot
  storage: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  slot: '0x33'
  is: '0x300b7755fc0f49cc7ce8a68b6446a01929009bbc'
  says: storage slot 0x33 holds the owner 0x300b7755fc0f49cc7ce8a68b6446a01929009bbc
  for:
  - notes
- id: init-flag
  storage: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  slot: '0x0'
  is: '0x1'
  says: the initializer flag in slot 0 is set, so initialize is closed
  for:
  - notes
- id: proxy-impl
  storage: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944'
  says: the EIP-1967 implementation slot points at the implementation
  for:
  - notes
- id: proxy-eip1967-admin
  storage: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x289dd2637f9f7aa51eead0f9a0152a2ca0fbaa11'
  says: the EIP-1967 admin slot holds the ProxyAdmin contract
  for:
  - notes
- id: pay-count
  storage: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  slot: '0x65'
  is: '0x2'
  says: the payment counter in slot 0x65 is 2
  for:
  - evidence-3
- id: record1
  storage: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  slot: '0xe34b8b74e1cdcaa1b90aa77af7dd89e496ad9a4ae4a4d4759712101c7da2dce6'
  is: '0x2cf1931f62ce725'
  says: payment record 1 holds busnNo 0x2cf1931f62ce725
  for:
  - evidence-3
- id: record1-payer
  storage: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  slot: '0xe34b8b74e1cdcaa1b90aa77af7dd89e496ad9a4ae4a4d4759712101c7da2dce7'
  is: '0xde0470b8c9a97495065e07e6d97d63e0e52c2134'
  says: payment record 1 names the payer 0xde0470b8c9a97495065e07e6d97d63e0e52c2134
  for:
  - notes
- id: record2
  storage: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  slot: '0x8a9614ba8c677ead4620d2169d8ea794c0a1c3b5c9b380bc9dc10aaa393fb419'
  is: '0x2cf1931f77f7041'
  says: payment record 2 holds busnNo 0x2cf1931f77f7041
  for:
  - evidence-3
- id: paid-map
  storage: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  slot: '0x7b4f23600e1365a289ae86659b849f35dea2688a9e8821cb1024c3512a7a94da'
  is: '0x1'
  says: busnNo 0x2cf1931f62ce725 maps to payment record 1
  for:
  - evidence-3
- id: domain-sep
  storage: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  slot: '0x6b'
  is: '0x6985fdd2665ce5cf8186f57f4d4a846ba12a79dd89a5c84a60a50e1874bc976a'
  says: the EIP-712 domain separator in slot 0x6b is set
  for:
  - notes
- id: sel-setauth
  selector: '0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944'
  fn: setAuthorizer(address)
  says: the implementation has setAuthorizer(address)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-setadmin
  selector: '0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944'
  fn: setAdmin(address)
  says: the implementation has setAdmin(address)
  for:
  - notes
- id: sel-init
  selector: '0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944'
  fn: initialize(address,address)
  says: the implementation has initialize(address,address)
  for:
  - notes
- id: sel-owner
  selector: '0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944'
  fn: owner()
  says: the implementation has owner()
  for:
  - notes
- id: sel-transferowner
  selector: '0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944'
  fn: transferOwnership(address)
  says: the implementation has transferOwnership(address)
  for:
  - notes
- id: sel-renounce
  selector: '0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944'
  fn: renounceOwnership()
  says: the implementation has renounceOwnership()
  for:
  - notes
- id: ec-permit1
  bytecode: '0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944'
  has: 6001602094fa
  says: the 9-argument permit path calls the ecrecover precompile 0x01
  for:
  - evidence-1
  - justification
  - what
- id: ec-permit2
  bytecode: '0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944'
  has: 60015afa
  says: the 7-argument permit path calls the ecrecover precompile 0x01
  for:
  - evidence-1
  - justification
  - what
- id: signer-load
  bytecode: '0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944'
  has: '6068546040805160208101'
  says: the permit digest loads the signer from storage slot 0x68
  for:
  - evidence-1
  - what
- id: setauth-store
  bytecode: '0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944'
  has: 80156109f3576001600160601b0360a01b6068541617606855
  says: setAuthorizer checks for zero and stores its argument in slot 0x68
  for:
  - action
  - justification
  - what
- id: setadmin-store
  bytecode: '0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944'
  has: 5b16906001600160601b0360a01b1617606955
  says: setAdmin stores its argument in slot 0x69
  for:
  - notes
- id: inv-str
  bytecode: '0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944'
  has: 496e76616c6964207369676e6174757265
  says: the bytecode holds the revert string Invalid signature
  for:
  - what
- id: permit-str
  bytecode: '0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944'
  has: 5065726d69742861646472657373207369676e6572
  says: the bytecode holds the EIP-712 type string Permit(address signer,...)
  for:
  - notes
- id: ec-gas1
  bytecode: '0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944'
  has: 905a916000916001602094fa
  says: the first ecrecover call gets all remaining gas, not a fixed amount
  for:
  - justification
- id: ec-gas2
  bytecode: '0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944'
  has: 039060015afa
  says: the second ecrecover call gets all remaining gas, not a fixed amount
  for:
  - justification
- id: owner-call
  call: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  fn: owner()(address)
  is: '0x300b7755fc0f49cc7ce8a68b6446a01929009bbc'
  says: owner() returns 0x300b7755fc0f49cc7ce8a68b6446a01929009bbc
  for:
  - notes
- id: init-closed
  call: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  data: '0x485cc95500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000003'
  reverts_with: 'Initializable: contract is already initialized'
  says: 'initialize reverts: the proxy is already initialized'
  for:
  - notes
- id: setauth-admin
  call: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  data: '0x058a628f000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x9487e4d57c777769df4495aa9795ee7c6b54f9d2'
  is: 0x
  says: the admin can call setAuthorizer to replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setauth-other
  call: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  data: '0x058a628f000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x0000000000000000000000000000000000000003'
  reverts_with: Illegal user operation
  says: any other caller cannot call setAuthorizer
  for:
  - evidence-2
  - what
- id: setauth-zero
  call: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  data: '0x058a628f0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9487e4d57c777769df4495aa9795ee7c6b54f9d2'
  reverts_with: Invalid authorizer
  says: setAuthorizer refuses the zero address
  for:
  - what
- id: setadmin-admin
  call: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  data: '0x704b6c02000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x9487e4d57c777769df4495aa9795ee7c6b54f9d2'
  is: 0x
  says: the admin can call setAdmin
  for:
  - notes
- id: setadmin-other
  call: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  data: '0x704b6c02000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x0000000000000000000000000000000000000003'
  reverts_with: Illegal user operation
  says: any other caller cannot call setAdmin
  for:
  - notes
- id: withdraw-other
  call: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  data: '0x9e1d5d3500000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000064'
  from: '0x0000000000000000000000000000000000000003'
  reverts_with: Illegal user operation
  says: any other caller cannot withdraw the contract ETH
  for:
  - notes
- id: withdraw-nobal
  call: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  data: '0x9e1d5d3500000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000001bc16d674ec80000'
  from: '0x9487e4d57c777769df4495aa9795ee7c6b54f9d2'
  reverts_with: No balance for withdrawal
  says: an admin withdraw of 2 ETH reverts because the contract holds 0 ETH
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  is: '0'
  says: the proxy holds 0 ETH at the block
  for:
  - notes
- id: pay-bad
  call: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  data: '0x03421068000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000015b3000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Invalid signature
  says: a payment with a wrong signature reverts Invalid signature
  for:
  - what
- id: pay-good
  call: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  data: '0x03421068000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000001094000000000000000000000000000000000000000000000000000000000000001c7b52dfcf6d3a6c1bea12cfe8f419bcd19fef2501edf142a33bb1745978fb3b2742deffc3a728a2471336d9bc7173441b70dd4ff04be996def42f2d97174b984d'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000068': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: 0x
  says: a payment with a valid permit succeeds when slot 0x68 is the signer
  for:
  - what
- id: permit1-bad
  call: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  data: '0x02e7a08400000000000000000000000000000000000000000000000000000000000000090000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000001c800000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000001093000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Invalid signature
  says: the 9-argument permit with a wrong signature reverts Invalid signature
  for:
  - what
- id: permit1-good
  call: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  data: '0x02e7a08400000000000000000000000000000000000000000000000000000000000000090000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000001c800000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000001093000000000000000000000000000000000000000000000000000000000000001c60ef5972813876c7d9a0ec95ccc2c0d4a195342f1fb99f120b8dc75b5633465b1f60e28064864e03586762452c3759c28e2efa075eb77b9c37300d0d8a9bb192'
  override:
    '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000068': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: 0x
  says: the 9-argument permit succeeds when slot 0x68 is the signer
  for:
  - what
- id: permit2-bad
  call: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  data: '0x3f3a307d0000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000007b00000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000001092000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Invalid signature
  says: the 7-argument permit with a wrong signature reverts Invalid signature
  for:
  - evidence-1
  - what
- id: permit2-good
  call: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  data: '0x3f3a307d0000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000007b00000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000001092000000000000000000000000000000000000000000000000000000000000001c7bb118fa8bcca2e376184ebbe6a7a77e037952e016a7cd71d80e917c335958195c01d03b367ca6a4b1e2ccbde4742e9e0f87d750252170a7684b1aa381e3768c'
  override:
    '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000068': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: 0x
  says: the 7-argument permit succeeds when slot 0x68 is the signer
  for:
  - evidence-1
  - what
- id: zero-revert
  call: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  data: '0x3f3a307d0000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000007b00000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000001092000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: a signature that recovers nothing reverts Invalid signature
  for:
  - what
- id: salt-used
  call: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  data: '0x3f3a307d0000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000007b00000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000001092000000000000000000000000000000000000000000000000000000000000001c7bb118fa8bcca2e376184ebbe6a7a77e037952e016a7cd71d80e917c335958195c01d03b367ca6a4b1e2ccbde4742e9e0f87d750252170a7684b1aa381e3768c'
  override:
    '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000068': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
        '0x64b216c506066540514ac6e5ef2d9ec9e4501033242f5ce4e3176554978c4716': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Salt has be used
  says: a salt already marked used in mapping 0x6a reverts Salt has be used
  for:
  - notes
- id: refund-bad
  call: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  data: '0x4d335ec400000000000000000000000000000000000000000000000002cf1931f62ce72500000000000000000000000000000000000000000000000002c68af0bb14000000000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000001095000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0xde0470b8c9a97495065e07e6d97d63e0e52c2134'
  reverts_with: Invalid signature
  says: a refund with a wrong signature reverts Invalid signature
  for:
  - what
- id: refund-good
  call: '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb'
  data: '0x4d335ec400000000000000000000000000000000000000000000000002cf1931f62ce72500000000000000000000000000000000000000000000000002c68af0bb14000000000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000001095000000000000000000000000000000000000000000000000000000000000001bb9db1d13f3c202115173be4e075df134e53b440b07a6c5cfec1e264b28574e6e0427a9022934c3a9b4ea872bbcbcad1386373e7d18e48144850cbfe278bc4237'
  from: '0xde0470b8c9a97495065e07e6d97d63e0e52c2134'
  override:
    '0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000068': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  reverts_with: ETH_TRANSFER_FAILED
  says: a refund with a valid permit passes the check and reaches the ETH transfer
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns nothing from ecrecover for an account with real code and still recovers an EIP-7702 delegation
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-98da1cc6-1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Proxy 0x98da1cc6 (EIP-1967 implementation 0x8447e6a3, unverified; ProxyAdmin 0x289dd2637f9f7aa51eead0f9a0152a2ca0fbaa11)
    runs unverified bytecode whose permit functions (0x03421068 payment, 0x4d335ec4 refund, 0x02e7a084 and a fourth)
    call ecrecover over an EIP-712 digest (domain slot 0x6b, name Tranching Protocol) and compare with slot 0x68.
    State-override probes: with slot 0x68 stubbed to the test key a valid permit passes and reaches the ETH transfer
    (ETH_TRANSFER_FAILED, contract holds no ETH); invalid/foreign signatures revert; ecrecover forwards all gas.
    Stored signer 0x8b26edb4048fcc1b15e9fef3ee7e9757b98c985a holds no code; slot 0x69 admin 0x9487e4d57c777769df4495aa9795ee7c6b54f9d2
    holds no code, has sent transactions; setAuthorizer from the admin writes slot 0x68, from another caller reverts.
    Two payment records in storage. Candidate (bytecode evidence, implementation unverified); PQ-17 migration notice
    INFORMATIONAL fits. Refuter agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: the proxy 0x98da1cc6 delegates (EIP-1967 slot) to unverified implementation 0x8447e6a3; its bytecode has the permit selectors 0x03421068, 0x4d335ec4, 0x02e7a084 and the fourth, each calling ecrecover over the EIP-712 digest (domain slot 0x6b, name Tranching Protocol) and comparing with storage slot 0x68. State-override probes: with slot 0x68 stubbed to the test key a valid permit passes the check and reaches the ETH transfer (ETH_TRANSFER_FAILED because the contract holds no ETH), and invalid/foreign signatures revert; both ecrecover calls forward all gas. The stored signer 0x8b26edb4048fcc1b15e9fef3ee7e9757b98c985a holds no code; slot 0x69 admin 0x9487e4d57c777769df4495aa9795ee7c6b54f9d2 holds no code and has sent transactions; setAuthorizer (selector present) from the admin writes slot 0x68, from another caller reverts. Two payment records exist in storage; contract holds 0 ETH. Candidate status is right (unverified bytecode evidence); PQ-17 migration notice INFORMATIONAL fits; no other finding for this address."
  claims: "269a59b9fc51cbb7ebf50a59bbdfff492bb191042d2ba214360c8fbb42e9d94a"
related: []
---

## What happens

Payments, refunds and permit checks require an ECDSA signature from the signer key stored in the contract. If the signer's account takes real code, its signatures stop recovering and these calls revert until the admin replaces the signer with setAuthorizer. An EIP-7702 delegation keeps working.

## Evidence

- The [proxy](https://etherscan.io/address/0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb#code) delegates to unverified [implementation](https://etherscan.io/address/0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944#code) 0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944, whose bytecode calls ecrecover and compares the result with storage slot 0x68.
- The [stored signer](https://etherscan.io/address/0x8b26edb4048fcc1b15e9fef3ee7e9757b98c985a) has no code; the [admin](https://etherscan.io/address/0x9487e4d57c777769df4495aa9795ee7c6b54f9d2) can replace the signer with setAuthorizer.
- Two payments are recorded in the [contract's storage](https://etherscan.io/address/0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb#code) (records 1 and 2).

## Reviewer notes

### Mechanism

The proxy 0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb (EIP-1967 implementation 0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944, admin 0x289dd2637f9f7aa51eead0f9a0152a2ca0fbaa11) runs unverified code. Four functions verify an EIP-712 Permit (domain name Tranching Protocol, slot 0x6b): 0x03421068 (payable payment, records a payment and marks it paid), 0x4d335ec4 (refund to the recorded payer), 0x02e7a084 and 0x3f3a307d (consume a permit, marking its salt used). Each calls precompile 0x01 with all gas, compares the recovered address with slot 0x68, and reverts Invalid signature when it is zero or differs. setAuthorizer(address) (0x058a628f) stores a nonzero address in slot 0x68 and requires msg.sender == slot 0x69; setAdmin(address) (0x704b6c02) stores slot 0x69 under the same gate. initialize sets both and the separator once (slot 0 = 1). Owner (slot 0x33) has only Ownable functions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Signer slot 0x68 is set (0x8b26edb4048fcc1b15e9fef3ee7e9757b98c985a, no code, nonce 0), so the path is live and the key is presumed live.
- Ruled out: initialize is closed: slot 0 is 1 and an unprivileged call reverts Initializable: contract is already initialized.
- Ruled out: setAuthorizer and setAdmin require msg.sender == slot 0x69 (admin 0x9487e4d57c777769df4495aa9795ee7c6b54f9d2, no code, nonce 4): other callers revert Illegal user operation, setAuthorizer(0) reverts Invalid authorizer, and the admin's calls succeed.
- Ruled out: The owner in slot 0x33 (0x300b7755fc0f49cc7ce8a68b6446a01929009bbc, no code, nonce 18) has only Ownable functions; none writes slot 0x68 or 0x69.
- Ruled out: With a wrong signature the permit calls revert Invalid signature; a test key's EIP-712 signature is accepted only when slot 0x68 is overridden to it, so the recovered address is compared with slot 0x68.
- Ruled out: A valid permit on 0x4d335ec4 passes the check and reaches the ETH transfer, which reverts ETH_TRANSFER_FAILED because the balance is 0.
- Ruled out: The ecrecover calls receive all gas, the check runs in the same call that uses the signature, and the recovered address is compared with a stored key rather than the caller or a named user, so it is not fixed-gas, signature-rechecked, own-signature-only-exit or signed-shortcut-lost.
- Ruled out: Implementation 0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944 is not used on its own (its proxy runs it: this address); settled separately as not in use; this proxy is the copy in use.
- Ruled out: The EIP-1967 admin 0x289dd2637f9f7aa51eead0f9a0152a2ca0fbaa11 is a ProxyAdmin that can upgrade the implementation, a separate route from setAuthorizer.
- Ruled out: The contract holds 0 ETH and no priced tokens; two payment records (0x2cf1931f62ce725 and 0x2cf1931f77f7041, 0.2 ETH each) show the path was used.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
