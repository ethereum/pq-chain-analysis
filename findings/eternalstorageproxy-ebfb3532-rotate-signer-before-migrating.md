---
id: eternalstorageproxy-ebfb3532-rotate-signer-before-migrating
format: 2
title: Wrapped ETC bridge validator must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the validator's account takes real code; the owner can add another validator
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0'
  name: EternalStorageProxy
  code: bytecode
  code_url: https://etherscan.io/address/0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0#code
  proxy_of: '0x98233b9a48ee2caa87d1f7755e728e704ba0805c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x131c608ee32e18430edb439296d1d40819b509e9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new validator, then remove the old one, before the validator account takes real code; an EIP-7702
  delegation keeps working.
evidence_level: executed
checks:
- id: proxy-code
  code: '0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0'
  is: contract
  bytes: 1137
  says: the address holds 1,137 bytes of contract code
  for:
  - notes
- id: proxy-impl
  call: '0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0'
  fn: implementation()(address)
  is: '0x98233b9a48ee2caa87d1f7755e728e704ba0805c'
  says: the proxy implementation() returns 0x98233b9a48ee2caa87d1f7755e728e704ba0805c
  for:
  - evidence-1
  - proxy_of
  - what
- id: proxy-slot
  storage: '0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0'
  slot: '0x2'
  is: '0x00000000000000000000000098233b9a48ee2caa87d1f7755e728e704ba0805c'
  says: the proxy slot 2 holds the implementation address
  for:
  - evidence-1
  - proxy_of
  - what
- id: proxy-delegate
  bytecode: '0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0'
  has: 5af43d82016040523d6000833e
  says: the proxy code contains a DELEGATECALL and returns its data
  for:
  - notes
- id: impl-code
  code: '0x98233b9a48ee2caa87d1f7755e728e704ba0805c'
  is: contract
  bytes: 14771
  says: the implementation address holds 14,771 bytes of contract code
  for:
  - what
- id: proxy-owner
  call: '0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0'
  fn: proxyOwner()(address)
  is: '0x131c608ee32e18430edb439296d1d40819b509e9'
  says: the proxy owner is 0x131c608ee32e18430edb439296d1d40819b509e9
  for:
  - upgradeable
  - what
- id: bridge-owner
  call: '0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0'
  fn: owner()(address)
  is: '0x131c608ee32e18430edb439296d1d40819b509e9'
  says: the bridge owner is the same address 0x131c608ee32e18430edb439296d1d40819b509e9
  for:
  - justification
  - what
- id: upgrade-src
  source: '0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0'
  file: EternalStorageProxy.sol
  line: 252
  has: function upgradeTo(uint256 version, address implementation) public onlyProxyOwner {
  says: the proxy source makes upgradeTo callable only by its proxy owner
  for:
  - upgradeable
- id: owner-eoa
  code: '0x131c608ee32e18430edb439296d1d40819b509e9'
  is: empty
  says: the owner and validator account holds no code at the block
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: owner-nonce
  nonce: '0x131c608ee32e18430edb439296d1d40819b509e9'
  min: 1
  says: the owner and validator account has sent transactions
  for:
  - evidence-2
  - justification
  - upgradeable
  - what
- id: validator-contract
  call: '0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0'
  fn: validatorContract()(address)
  is: '0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1'
  says: the bridge names 0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1 as its validator contract
  for:
  - evidence-1
  - evidence-2
  - what
- id: v-impl
  call: '0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1'
  fn: implementation()(address)
  is: '0x79789942fd638efcbb42dfb2873002097bc700fa'
  says: the validator proxy implementation() returns 0x79789942fd638efcbb42dfb2873002097bc700fa
  for:
  - evidence-2
- id: v-slot
  storage: '0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1'
  slot: '0x2'
  is: '0x00000000000000000000000079789942fd638efcbb42dfb2873002097bc700fa'
  says: the validator proxy slot 2 holds its implementation address
  for:
  - evidence-2
- id: v-owner
  call: '0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1'
  fn: owner()(address)
  is: '0x131c608ee32e18430edb439296d1d40819b509e9'
  says: the validator contract owner is the same 0x131c608ee32e18430edb439296d1d40819b509e9
  for:
  - evidence-2
  - justification
  - what
- id: v-proxy-owner
  call: '0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1'
  fn: proxyOwner()(address)
  is: '0x131c608ee32e18430edb439296d1d40819b509e9'
  says: the validator proxy owner is the same address
  for:
  - notes
- id: v-required
  call: '0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1'
  fn: requiredSignatures()(uint256)
  is: 1
  says: the validator contract requires one signature
  for:
  - evidence-2
  - what
- id: v-count
  call: '0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1'
  fn: validatorCount()(uint256)
  is: 1
  says: the validator contract has one validator
  for:
  - evidence-2
  - what
- id: v-list
  call: '0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1'
  fn: validatorList()(address[])
  is:
  - '0x131c608ee32e18430edb439296d1d40819b509e9'
  says: the validator list holds only 0x131c608ee32e18430edb439296d1d40819b509e9
  for:
  - evidence-2
  - what
- id: v-isval-owner
  call: '0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1'
  fn: isValidator(address)(bool)
  args:
  - '0x131c608ee32e18430edb439296d1d40819b509e9'
  is: true
  says: the validator contract accepts the owner address as a validator
  for:
  - evidence-2
  - what
- id: v-isval-test
  call: '0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1'
  fn: isValidator(address)(bool)
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: false
  says: a fresh test key is not a validator at the block
  for:
  - notes
- id: req
  call: '0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0'
  fn: requiredSignatures()(uint256)
  is: 1
  says: the bridge returns one required signature
  for:
  - notes
- id: bridge-req-slot
  storage: '0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0'
  slot: '0x8a247e09a5673bd4d93a4e76d8fb9553523aa0d77f51f3d576e7421f5295b9bc'
  is: 0
  says: the bridge's own requiredSignatures storage slot is zero
  for:
  - notes
- id: v-req-slot
  storage: '0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1'
  slot: '0x8a247e09a5673bd4d93a4e76d8fb9553523aa0d77f51f3d576e7421f5295b9bc'
  is: 1
  says: the validator contract's requiredSignatures storage slot holds one
  for:
  - notes
- id: req-override
  call: '0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0'
  fn: requiredSignatures()(uint256)
  is: 2
  override:
    '0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1':
      stateDiff:
        '0x8a247e09a5673bd4d93a4e76d8fb9553523aa0d77f51f3d576e7421f5295b9bc': '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: overriding the validator contract's requiredSignatures slot to two makes the bridge return two
  for:
  - notes
- id: exec-sel
  selector: '0x98233b9a48ee2caa87d1f7755e728e704ba0805c'
  fn: executeSignatures(uint8[],bytes32[],bytes32[],bytes)
  says: the implementation has the executeSignatures selector
  for:
  - evidence-1
  - what
- id: msg-prefix
  bytecode: '0x98233b9a48ee2caa87d1f7755e728e704ba0805c'
  has: 19457468657265756d205369676e6564204d6573736167653a0a
  says: the implementation holds the signed-message prefix
  for:
  - evidence-1
  - what
- id: msg-104
  bytecode: '0x98233b9a48ee2caa87d1f7755e728e704ba0805c'
  has: 7f313034
  says: the implementation pushes the message length 104
  for:
  - evidence-1
  - what
- id: ecrecover-call
  bytecode: '0x98233b9a48ee2caa87d1f7755e728e704ba0805c'
  has: 6001848a848151811015156122ec57fe5b906020019060200201518a8581518110151561230457fe5b906020019060200201518a8681518110151561231c57fe5b60209081029091018101516040805160008082528185018084529790975260ff9095168582015260608501939093526080840152905160a0808401949293601f19830193908390039091019190865af1
  says: the signature loop calls precompile 1 with a 128-byte input and reads a 32-byte address
  for:
  - evidence-1
  - what
- id: isval-sel
  selector: '0x98233b9a48ee2caa87d1f7755e728e704ba0805c'
  fn: isValidator(address)
  says: the implementation contains the isValidator selector
  for:
  - evidence-1
  - what
- id: mint-sel
  selector: '0x98233b9a48ee2caa87d1f7755e728e704ba0805c'
  fn: mint(address,uint256)
  says: the implementation contains the token mint selector
  for:
  - evidence-3
  - what
- id: no-1271
  bytecode: '0x98233b9a48ee2caa87d1f7755e728e704ba0805c'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 signature selector
  for:
  - notes
- id: v-src-isval
  source: '0x79789942fd638efcbb42dfb2873002097bc700fa'
  file: .sol
  lines:
  - 184
  - 185
  has: function isValidator(address _validator) public view returns (bool)
  says: the verified validator implementation defines isValidator on its validator list
  for:
  - evidence-1
  - evidence-2
  - what
- id: v-src-add
  source: '0x79789942fd638efcbb42dfb2873002097bc700fa'
  file: .sol
  line: 270
  has: function addValidator(address _validator, address _reward) external onlyOwner {
  says: addValidator is onlyOwner in the verified validator implementation
  for:
  - action
  - evidence-2
  - justification
  - what
- id: v-src-remove
  source: '0x79789942fd638efcbb42dfb2873002097bc700fa'
  file: .sol
  line: 277
  has: function removeValidator(address _validator) external onlyOwner {
  says: removeValidator is onlyOwner in the verified validator implementation
  for:
  - action
  - evidence-2
- id: v-src-only
  source: '0x79789942fd638efcbb42dfb2873002097bc700fa'
  file: .sol
  lines:
  - 85
  - 88
  has: require(msg.sender == owner());
  says: the onlyOwner modifier requires the caller to equal owner()
  for:
  - action
  - evidence-2
  - justification
  - what
- id: v-src-remguard
  source: '0x79789942fd638efcbb42dfb2873002097bc700fa'
  file: .sol
  lines:
  - 154
  - 156
  has: require(validatorCount() > requiredSignatures());
  says: removing a validator requires more validators than required signatures
  for:
  - action
  - justification
  - what
- id: add-guard
  call: '0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1'
  data: '0xb1819c2b00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: addValidator reverts for a caller that is not the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add-ok
  call: '0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1'
  data: '0xb1819c2b00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  from: '0x131c608ee32e18430edb439296d1d40819b509e9'
  reverts: false
  is: 0x
  says: the owner's addValidator call passes
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove-now
  call: '0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1'
  data: '0x40a141ff000000000000000000000000131c608ee32e18430edb439296d1d40819b509e9'
  from: '0x131c608ee32e18430edb439296d1d40819b509e9'
  reverts: true
  says: removing the last validator reverts while the count equals requiredSignatures
  for:
  - action
  - justification
  - what
- id: probe-ok
  call: '0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0'
  data: '0x232a2c1d000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000018302b323cabb924c80bfb302e9dd414fbf7a5482637e215a4bb44e9d65e21f20000000000000000000000000000000000000000000000000000000000000000104c559caf83583463a5a4c8bedcc29e7c4a9619768f52eaeb2d93927a7bc29e1000000000000000000000000000000000000000000000000000000000000006870997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000deadbeefebfb3532ede8d9b1528fe8762d9ba6978112e4d0000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1':
      stateDiff:
        '0xd28b8fa8354d86faefa8c255470a6e18b549d4e53650b60474899c1c8b4515ba': '0x000000000000000000000000ffffffffffffffffffffffffffffffffffffffff'
    '0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a':
      code: '0x60003560e01c6340c10f191415601a57600160005260206000f35b60006000fd'
  reverts: false
  is: 0x
  says: a 104-byte message signed by a test key executes once that key is a validator, calling token mint
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: probe-real-token
  call: '0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0'
  data: '0x232a2c1d000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000018302b323cabb924c80bfb302e9dd414fbf7a5482637e215a4bb44e9d65e21f20000000000000000000000000000000000000000000000000000000000000000104c559caf83583463a5a4c8bedcc29e7c4a9619768f52eaeb2d93927a7bc29e1000000000000000000000000000000000000000000000000000000000000006870997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000deadbeefebfb3532ede8d9b1528fe8762d9ba6978112e4d0000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1':
      stateDiff:
        '0xd28b8fa8354d86faefa8c255470a6e18b549d4e53650b60474899c1c8b4515ba': '0x000000000000000000000000ffffffffffffffffffffffffffffffffffffffff'
  reverts: false
  is: 0x
  says: the same message executes with the real WETC token once the test key is a validator
  for:
  - evidence-1
  - evidence-3
  - what
- id: probe-no-validator
  call: '0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0'
  data: '0x232a2c1d000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000018302b323cabb924c80bfb302e9dd414fbf7a5482637e215a4bb44e9d65e21f20000000000000000000000000000000000000000000000000000000000000000104c559caf83583463a5a4c8bedcc29e7c4a9619768f52eaeb2d93927a7bc29e1000000000000000000000000000000000000000000000000000000000000006870997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000deadbeefebfb3532ede8d9b1528fe8762d9ba6978112e4d0000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a':
      code: '0x60003560e01c6340c10f191415601a57600160005260206000f35b60006000fd'
  reverts: true
  says: the same message reverts when the signer is not a validator
  for:
  - evidence-1
  - evidence-3
  - what
- id: probe-wrong-signer
  call: '0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0'
  data: '0x232a2c1d000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000001e24cfb130c84d0a237b04051ef3b8a403435d08af2fd0e9b954404186a71e037000000000000000000000000000000000000000000000000000000000000000163c0ff4e4deaff31cec2cbfbcb117455417b61ff3abbe50663b7ced39a88b803000000000000000000000000000000000000000000000000000000000000006870997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000deadbeefebfb3532ede8d9b1528fe8762d9ba6978112e4d0000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1':
      stateDiff:
        '0xd28b8fa8354d86faefa8c255470a6e18b549d4e53650b60474899c1c8b4515ba': '0x000000000000000000000000ffffffffffffffffffffffffffffffffffffffff'
    '0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a':
      code: '0x60003560e01c6340c10f191415601a57600160005260206000f35b60006000fd'
  reverts: true
  says: a signature from another key reverts
  for:
  - evidence-1
  - evidence-3
  - what
- id: probe-token-revert
  call: '0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0'
  data: '0x232a2c1d000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000018302b323cabb924c80bfb302e9dd414fbf7a5482637e215a4bb44e9d65e21f20000000000000000000000000000000000000000000000000000000000000000104c559caf83583463a5a4c8bedcc29e7c4a9619768f52eaeb2d93927a7bc29e1000000000000000000000000000000000000000000000000000000000000006870997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000deadbeefebfb3532ede8d9b1528fe8762d9ba6978112e4d0000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1':
      stateDiff:
        '0xd28b8fa8354d86faefa8c255470a6e18b549d4e53650b60474899c1c8b4515ba': '0x000000000000000000000000ffffffffffffffffffffffffffffffffffffffff'
    '0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a':
      code: '0x60006000fd'
  reverts: true
  says: the call reverts when the token mint reverts
  for:
  - evidence-3
  - what
- id: probe-wrong-contract
  call: '0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0'
  data: '0x232a2c1d000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000104e5a8e76fa730806ed8037c63814f55d9060da56bf9c7c3c89b941c9f2387de00000000000000000000000000000000000000000000000000000000000000016b10284957cf18e39e4fa35a42ea56332a93002dcfeb45647d931a0de3b425e8000000000000000000000000000000000000000000000000000000000000006870997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000deadbeef3c44cdddb6a900fa2b585dd299e03d12fa4293bc000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1':
      stateDiff:
        '0xd28b8fa8354d86faefa8c255470a6e18b549d4e53650b60474899c1c8b4515ba': '0x000000000000000000000000ffffffffffffffffffffffffffffffffffffffff'
    '0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a':
      code: '0x60003560e01c6340c10f191415601a57600160005260206000f35b60006000fd'
  reverts: true
  says: a message naming another contract address reverts
  for:
  - what
- id: probe-short
  call: '0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0'
  data: '0x232a2c1d000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000001413f002e76c34670e2592b0299b6417c308da6e5a482ed354d5174c96f2ae1da0000000000000000000000000000000000000000000000000000000000000001531df96aa3c21b4f3c3a68a18abfb07c6258c0ddf23f49dd5e59adc24aed1307000000000000000000000000000000000000000000000000000000000000006770997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000deadbeefebfb3532ede8d9b1528fe8762d9ba6978112e400000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1':
      stateDiff:
        '0xd28b8fa8354d86faefa8c255470a6e18b549d4e53650b60474899c1c8b4515ba': '0x000000000000000000000000ffffffffffffffffffffffffffffffffffffffff'
    '0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a':
      code: '0x60003560e01c6340c10f191415601a57600160005260206000f35b60006000fd'
  reverts: true
  says: a message shorter than 104 bytes reverts
  for:
  - what
- id: wetc-token
  call: '0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0'
  fn: erc677token()(address)
  is: '0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a'
  says: the bridge names 0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a as its token
  for:
  - evidence-3
  - what
- id: wetc-name
  call: '0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a'
  fn: name()(string)
  is: WrappedETC
  says: the token name is WrappedETC
  for:
  - evidence-3
  - what
- id: wetc-symbol
  call: '0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a'
  fn: symbol()(string)
  is: WETC
  says: the token symbol is WETC
  for:
  - evidence-3
  - what
- id: wetc-owner
  call: '0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a'
  fn: owner()(address)
  is: '0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0'
  says: the bridge is the token owner and can mint
  for:
  - evidence-3
  - what
- id: wetc-supply
  call: '0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a'
  fn: totalSupply()(uint256)
  is: 0
  says: the WETC total supply is zero at the block
  for:
  - evidence-3
  - what
- id: bridge-wetc
  call: '0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0'
  is: 0
  says: the bridge holds no WETC at the block
  for:
  - evidence-3
- id: bridge-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0'
  is: 0
  says: the bridge holds no ETH at the block
  for:
  - evidence-3
- id: wetc-mint-open
  call: '0xae2dc7508767a8ee157d97d81261ceb8a7fcf62a'
  fn: mintingFinished()(bool)
  is: false
  says: the token's minting is not finished
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ebfb3532-1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EternalStorageProxy 0xebfb3532 (1,137 bytes verified; EIP-1967-style implementation slot 2 and implementation()
    = 0x98233b9a48ee2caa87d1f7755e728e704ba0805c, unverified): proxyOwner/owner 0x131c608ee32e18430edb439296d1d40819b509e9
    is an EOA (no code, nonce 72). Implementation 0x232a2c1d decodes (vs, rs, ss, message), checks 104-byte length,
    calls validatorContract.requiredSignatures(), hashes the prefixed message, recovers with ecrecover and checks
    each signer with validatorContract.isValidator; override probes: a fresh key as validator executes a signed
    test message, wrong signer and no validator revert. Validator contract 0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1
    (RewardableValidators) holds one validator (the owner EOA), requiredSignatures 1; addValidator/removeValidator
    are onlyOwner, add succeeds from owner, remove reverts while count == requiredSignatures. Bridge holds no ETH
    or WETC; WETC supply 0. PQ-17 migration notice INFORMATIONAL fits. Refuter agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds from the re-run checks at block 26,438,999: the verified EternalStorageProxy 0xebfb3532 (1,137 bytes) delegatecalls implementation 0x98233b9a (unverified, slot 2 and implementation() name it); proxyOwner/owner is 0x131c608ee32e18430edb439296d1d40819b509e9 (EOA, no code, nonce 72). The implementation's 0x232a2c1d decodes (vs, rs, ss, message), checks 104-byte length, calls validatorContract.requiredSignatures(), hashes the prefixed message, recovers with ecrecover and checks each signer with validatorContract.isValidator; override probes: a fresh key as validator executes a signed test message, wrong signer and no validator revert. The validator contract 0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1 (RewardableValidators) holds one validator, the owner EOA, requiredSignatures 1; addValidator/removeValidator are onlyOwner, add succeeds from the owner, remove reverts while count == requiredSignatures. Bridge holds no ETH or WETC; WETC supply 0. PQ-17 migration notice INFORMATIONAL fits; no other finding for this address."
  claims: "f7dd8456d4840bdc7c881973e79fd9e786221b2d6dab8565ec1e82a994cfcbd0"
related: []
---

## What happens

The bridge mints Wrapped ETC for a 104-byte message signed with ECDSA by its validator contract's validators. The sole validator is also the owner, an EOA; if it takes real code, signed transfers revert until another validator is added; an EIP-7702 delegation keeps working. The WETC supply is zero.

## Evidence

- The [bridge](https://etherscan.io/address/0xebfb3532ede8d9b1528fe8762d9ba6978112e4d0#code) recovers 104-byte message signatures with ecrecover and checks each signer with its validator contract.
- The [validator contract](https://etherscan.io/address/0x6faa16bfc8a0014fd04ec04cc0c57390bbe63dd1#code) holds one validator, the owner, an EOA; only the owner can add or remove validators.
- The bridge holds no ETH or [WETC](https://etherscan.io/address/0xAe2dc7508767a8ee157d97D81261CeB8A7FCf62a#code) and the WETC supply is zero; a test message signed by a fresh key executes once that key is a validator.

## Reviewer notes

### Mechanism

Proxy 0xebfb... is EternalStorageProxy (verified): slot 2 and implementation() hold 0x98233b..., its fallback delegatecalls to it (lines 68-107), proxyOwner and owner are 0x131c... (no code, nonce 72). Implementation 0x98233b... (unverified) dispatches 0x232a2c1d to 0x088f: it decodes (vs, rs, ss, message), checks length 104 (0x34b1), calls validatorContract.requiredSignatures() at 0x225c, hashes the '\x19Ethereum Signed Message:\n104' prefix (byte 13524) and message (0x34c5), then loops ecrecover precompile 1 at 0x236c (GAS forwarded) and validatorContract.isValidator(recovered) at 0x23e7, rejecting duplicates. 0x246c parses recipient, amount, txHash, contractAddress; 0x088f requires contractAddress == address(this), txHash unrelayed and in execution limits, then 0x2595 calls erc677token().mint (0x40c10f19) at 0x269d. Validator contract 0x6faa... is EternalStorageProxy -> 0x79789942 (RewardableValidators, verified): isValidator reads validatorsList; requiredSignatures=1, validatorCount=1, validatorList=[0x131c...], owner=0x131c...; addValidator/removeValidator are onlyOwner (lines 270, 277); addValidator from the owner passes; removeValidator(0x131c...) reverts while count equals requiredSignatures (lines 154-156). Probes: a 104-byte message signed by a test key executes only when validatorsList[test key] is set and the token stub accepts mint; another signer, wrong contract, 103-byte message or reverting token reverts; requiredSignatures is read from the validator contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: 0x1626ba7e is absent from the implementation bytecode, and the signature loop calls precompile 1 and validatorContract.isValidator.
- Ruled out: A fixed gas amount: the ecrecover call forwards GAS at 0x236b, so the higher recovery cost does not fail the call by itself.
- Ruled out: A signature re-checked after another party acted: the message is verified and executed in one call, with no stored signature checked later.
- Ruled out: An own-signature exit: the recovered signers are the validator set, not the user named in the message.
- Ruled out: A direct owner path doing the same act: the dispatcher has owner setters, claimTokens, and the proxy's upgradeTo/upgradeToAndCall; no owner call mints or relays a message.
- Ruled out: Unused code: the proxy is initialized, its validator key is a live EOA (nonce 72), and a simulated message executes; the implementation row was removed as unused, but this proxy runs it with its own state.
- Ruled out: Dormancy closing the path: the bridge holds no ETH or WETC and the WETC supply is zero at the block, but the owner and validator are live and the signed path still executes.
- Ruled out: Other copies: the row lists this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
