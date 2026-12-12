---
id: contract-94e62035-rotate-signer-before-migrating
format: 2
title: Backend key of this USDT sale must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Purchases stop if the backend key's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  code: bytecode
  code_url: https://etherscan.io/address/0x94e620355505f78cbfd09d6e3a4de765012e9166#code
  proxy_of: '0x28648b2d137b426e4064d86a95dbe0a80a5a2de4'
  copies: 1
  upgradeable: 'yes'
  admin: '0x044a86aa6383a3f8b7159e4b5292aad0edd38aee'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the backend signing key with setBackendPubkey before moving that key's account to real code.
evidence_level: executed
checks:
- id: impl
  storage: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000028648b2d137b426e4064d86a95dbe0a80a5a2de4'
  says: the proxy runs implementation 0x28648b2d at the block
  for:
  - notes
- id: inited
  storage: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized at version 1
  for:
  - notes
- id: sel-box
  selector: '0x28648b2d137b426e4064d86a95dbe0a80a5a2de4'
  fn: buyBoxInstant((uint32,address,uint32,bytes32,uint32),bytes)
  says: the implementation has buyBoxInstant
  for:
  - what
- id: sel-ticket
  selector: '0x28648b2d137b426e4064d86a95dbe0a80a5a2de4'
  fn: buyCompetitionTicket((uint32,address,uint32,uint32[],uint32),bytes)
  says: the implementation has buyCompetitionTicket
  for:
  - what
- id: sel-set
  selector: '0x28648b2d137b426e4064d86a95dbe0a80a5a2de4'
  fn: setBackendPubkey(address)
  says: the implementation has setBackendPubkey
  for:
  - notes
- id: usdt
  call: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  fn: usdt()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: the sale's payment token is USDT
  for:
  - what
- id: key
  call: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  fn: backendPubkey()(address)
  is: '0x28dbA8FDC47D67dF39F1e47e0a9dF76610Dc6Fe1'
  says: the stored backend key is 0x28dba8fd
  for:
  - notes
- id: key-slot
  storage: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000004'
  is: '0x00000000000000000000000028dba8fdc47d67df39f1e47e0a9df76610dc6fe1'
  says: storage slot 4 holds the backend key
  for:
  - notes
- id: key-code
  code: '0x28dba8fdc47d67df39f1e47e0a9df76610dc6fe1'
  is: empty
  says: the backend key's account has no code at the block
  for:
  - what
- id: key-nonce
  nonce: '0x28dba8fdc47d67df39f1e47e0a9df76610dc6fe1'
  is: 0
  says: the backend key's account has never sent a transaction
  for:
  - notes
- id: sim-wrong
  call: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  data: '0x40c8847c00000000000000000000000000000000000000000000000000000000a6730ef1000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004121892fc81fe5d27f0ce833ecbd7d390f4ac3851eec3de03eedbdec33a9ffb4f15aa098835392d498228adf10a94760504f3f71d840408a8c569c8928dded984f1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Invalid signature
  says: a purchase approval signed by a test key is refused with Invalid signature
  for:
  - evidence-1
  - what
- id: sim-key
  call: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  data: '0x40c8847c00000000000000000000000000000000000000000000000000000000a6730ef1000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004121892fc81fe5d27f0ce833ecbd7d390f4ac3851eec3de03eedbdec33a9ffb4f15aa098835392d498228adf10a94760504f3f71d840408a8c569c8928dded984f1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x94e620355505f78cbfd09d6e3a4de765012e9166':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: Request expired
  says: with the stored key set to that test key, the same approval passes the signature check and stops at its
    expiry
  for:
  - evidence-1
  - justification
  - what
- id: zero-revert
  call: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  data: '0x40c8847c00000000000000000000000000000000000000000000000000000000a6730ef1000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xf645eedf'
  says: a signature whose recovery returns zero reverts with ECDSAInvalidSignature
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x28648b2d137b426e4064d86a95dbe0a80a5a2de4'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 isValidSignature call
  for:
  - notes
- id: not-paused
  call: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  fn: paused()(bool)
  is: 'false'
  says: purchases are not paused at the block
  for:
  - what
- id: box0
  call: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  fn: boxesInstant(uint32)(uint64,uint64,uint64,uint32,bool)
  args:
  - 0
  is:
  - '10000'
  - '20000'
  - '92233720368545802'
  - '1771705991'
  - 'true'
  says: instant box 0 exists, priced 0.01 USDT
  for:
  - what
- id: vrf
  call: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  fn: estimateVrfPayment(uint256)(uint256)
  args:
  - '1000000000'
  is: '187539400000000'
  says: the randomness service the box purchase pays answers a price quote
  for:
  - what
- id: comp0
  call: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  fn: competitions(uint32)(bool,uint8,uint32,uint32,uint32,uint64,uint8,uint8,uint32,uint32)
  args:
  - 0
  is:
  - 'true'
  - '1'
  - '0'
  - '1000'
  - '1771705715'
  - '10000'
  - '10'
  - '0'
  - '8'
  - '0'
  says: competition 0 exists, is active, and has sold 8 of 1,000 tickets
  for:
  - notes
- id: owner
  call: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  fn: owner()(address)
  is: '0x841cD0530C7B6184a5Cd729C4a9830e321f09179'
  says: the owner is 0x841cd053
  for:
  - what
- id: owner-code
  code: '0x841cd0530c7b6184a5cd729c4a9830e321f09179'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0x841cd0530c7b6184a5cd729c4a9830e321f09179'
  is: 165
  says: the owner has sent 165 transactions, so its key is in use
  for:
  - justification
  - what
- id: only-owner
  call: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  fn: setBackendPubkey(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Only owner
  says: setBackendPubkey from another account reverts with Only owner
  for:
  - evidence-3
  - what
- id: owner-set
  call: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  data: '0x81803f2b0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x841cd0530c7b6184a5cd729c4a9830e321f09179'
  is: 0x
  says: setBackendPubkey from the owner succeeds
  for:
  - action
  - evidence-3
  - what
- id: rotate
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x82ad56cb000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000010000000000000000000000000094e620355505f78cbfd09d6e3a4de765012e916600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002481803f2b0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000000000000000000000000000000000000000000000000000000000000094e620355505f78cbfd09d6e3a4de765012e91660000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000048b7d8dca00000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x94e620355505f78cbfd09d6e3a4de765012e9166':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000ca11bde05977b3631167028862be2a173976ca11'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: 'with Multicall3 as owner, setBackendPubkey(0x7e5f4552) followed by backendPubkey() returns the new key:
    the setter replaces the stored key'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: tx-ticket
  tx: '0xbc30cebfabd74759a07e00692c214aac4b30fe80a1cd80c373ed21b2e7c2c673'
  to: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  ok: true
  says: a buyCompetitionTicket call (selector 0xb4b35983) from the owner at block 24557959 succeeded
  for:
  - evidence-2
- id: key-then
  storage: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000004'
  at: 24557959
  is: '0x00000000000000000000000028dba8fdc47d67df39f1e47e0a9df76610dc6fe1'
  says: the stored backend key at that purchase's block was 0x28dba8fd
  for:
  - evidence-2
- id: impl-then
  storage: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  at: 24557959
  is: '0x00000000000000000000000028648b2d137b426e4064d86a95dbe0a80a5a2de4'
  says: the proxy ran the same implementation at that purchase's block
  for:
  - evidence-2
- id: blocked
  call: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  fn: getBlockedRewardAmount()(uint256)
  is: '0'
  says: no box reward is owed to buyers at the block
  for:
  - whose
- id: withdraw-all
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000094e620355505f78cbfd09d6e3a4de765012e91660000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000046865b8e700000000000000000000000000000000000000000000000000000000000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a0823100000000000000000000000094e620355505f78cbfd09d6e3a4de765012e916600000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x94e620355505f78cbfd09d6e3a4de765012e9166':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000ca11bde05977b3631167028862be2a173976ca11'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: 'with Multicall3 as owner, withdrawUsdt leaves the sale''s USDT balance at zero: the owner can take all
    of it'
  for:
  - whose
- id: admin-owner
  call: '0x044a86aa6383a3f8b7159e4b5292aad0edd38aee'
  fn: owner()(address)
  is: '0xd8a07Dc31ba7BF29f23D04c36ecC3ED3d76bE2bf'
  says: the ProxyAdmin is owned by 0xd8a07dc3
  for:
  - notes
- id: no-fixed-gas
  bytecode: '0x28648b2d137b426e4064d86a95dbe0a80a5a2de4'
  has: 610bb8fa
  absent: true
  says: the implementation has no PUSH2 3000 directly before a STATICCALL
  for:
  - notes
- id: mtb-op1
  bytecode: '0x28648b2d137b426e4064d86a95dbe0a80a5a2de4'
  has: 63a6730ef1
  says: the implementation holds the box-purchase opcode constant 0xa6730ef1
  for:
  - what
- id: mtb-op2
  bytecode: '0x28648b2d137b426e4064d86a95dbe0a80a5a2de4'
  has: 63a6730ef2
  says: the implementation holds the ticket-purchase opcode constant 0xa6730ef2
  for:
  - what
- id: mtb-src
  source: '0x96b1704d0ba25d364e54caece411a69035638161'
  file: project/contracts/mtb/base/MtbBase.sol
  lines:
  - 17
  - 18
  has: OPCODE_BUY_BOX_INSTANT = 0xa6730ef1
  says: the verified MoreThanBlocks defines the same two purchase opcodes
  for:
  - notes
- id: impl-size
  code: '0x28648b2d137b426e4064d86a95dbe0a80a5a2de4'
  is: contract
  bytes: 18651
  says: the implementation is 18,651 bytes
  for:
  - notes
- id: no-usdc
  selector: '0x28648b2d137b426e4064d86a95dbe0a80a5a2de4'
  fn: usdc()
  absent: true
  says: the implementation has no usdc() function
  for:
  - notes
- id: sel-usdt
  selector: '0x28648b2d137b426e4064d86a95dbe0a80a5a2de4'
  fn: usdt()
  says: the implementation has a usdt() function
  for:
  - notes
- id: verified-usdc
  selector: '0x96b1704d0ba25d364e54caece411a69035638161'
  fn: usdc()
  says: the verified MoreThanBlocks 0x96b1704d has usdc(), so its code differs from this implementation
  for:
  - notes
- id: comp0-then
  call: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  fn: competitions(uint32)(bool,uint8,uint32,uint32,uint32,uint64,uint8,uint8,uint32,uint32)
  args:
  - 0
  is:
  - 'true'
  - '1'
  - '0'
  - '1000'
  - '1771705715'
  - '10000'
  - '10'
  - '0'
  - '8'
  - '0'
  says: competition 0 has sold 8 tickets at block 24558212
  at: 24558212
  for:
  - what
- id: comp1-then
  call: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  fn: competitions(uint32)(bool,uint8,uint32,uint32,uint32,uint64,uint8,uint8,uint32,uint32)
  args:
  - 1
  is:
  - 'true'
  - '1'
  - '0'
  - '1000'
  - '1771705943'
  - '0'
  - '5'
  - '0'
  - '5'
  - '0'
  says: competition 1 has sold 5 tickets at block 24558212
  at: 24558212
  for:
  - what
- id: comp2-then
  call: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  fn: competitions(uint32)(bool,uint8,uint32,uint32,uint32,uint64,uint8,uint8,uint32,uint32)
  args:
  - 2
  is:
  - 'true'
  - '1'
  - '0'
  - '1000'
  - '1771705955'
  - '10000'
  - '5'
  - '0'
  - '0'
  - '0'
  says: competition 2 has sold 0 tickets at block 24558212
  at: 24558212
  for:
  - what
- id: usdt-then
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  is: '60000'
  says: the sale holds 0.06 USDT at block 24558212
  at: 24558212
  for:
  - what
- id: comp0-now
  call: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  fn: competitions(uint32)(bool,uint8,uint32,uint32,uint32,uint64,uint8,uint8,uint32,uint32)
  args:
  - 0
  is:
  - 'true'
  - '1'
  - '0'
  - '1000'
  - '1771705715'
  - '10000'
  - '10'
  - '0'
  - '8'
  - '0'
  says: competition 0 has sold 8 tickets at the as-of block
  for:
  - what
- id: comp1-now
  call: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  fn: competitions(uint32)(bool,uint8,uint32,uint32,uint32,uint64,uint8,uint8,uint32,uint32)
  args:
  - 1
  is:
  - 'true'
  - '1'
  - '0'
  - '1000'
  - '1771705943'
  - '0'
  - '5'
  - '0'
  - '5'
  - '0'
  says: competition 1 has sold 5 tickets at the as-of block
  for:
  - what
- id: comp2-now
  call: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  fn: competitions(uint32)(bool,uint8,uint32,uint32,uint32,uint64,uint8,uint8,uint32,uint32)
  args:
  - 2
  is:
  - 'true'
  - '1'
  - '0'
  - '1000'
  - '1771705955'
  - '10000'
  - '5'
  - '0'
  - '0'
  - '0'
  says: competition 2 has sold 0 tickets at the as-of block
  for:
  - what
- id: usdt-now
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  is: '60000'
  says: the sale holds 0.06 USDT at the as-of block
  for:
  - what
  - whose
- id: comp3-now
  call: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  fn: competitions(uint32)(bool,uint8,uint32,uint32,uint32,uint64,uint8,uint8,uint32,uint32)
  args:
  - 3
  is:
  - 'false'
  - '0'
  - '0'
  - '0'
  - '0'
  - '0'
  - '0'
  - '0'
  - '0'
  - '0'
  says: no competition 3 exists at the as-of block, so no new competition has sold tickets
  for:
  - what
- id: usdc-sale-key
  call: '0x21c3d6f83f2e59aa1d29f0212faa4e49ba5fe057'
  fn: backendPubkey()(address)
  is: '0x28dba8fdc47d67df39f1e47e0a9df76610dc6fe1'
  says: the USDC sale 0x21c3d6f8 trusts the same backend key 0x28dba8fd
  for:
  - what
- id: usdc-sale-usdc
  call: '0x21c3d6f83f2e59aa1d29f0212faa4e49ba5fe057'
  fn: usdc()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: 0x21c3d6f8 takes USDC
  for:
  - what
- id: usdc-sale-then
  call: '0x21c3d6f83f2e59aa1d29f0212faa4e49ba5fe057'
  fn: competitions(uint32)(bool,uint8,uint32,uint32,uint32,uint64,uint8,uint8,uint32,uint32)
  args:
  - 0
  at: 25800000
  is:
  - 'true'
  - '1'
  - '0'
  - '1000'
  - '1772318591'
  - '10000'
  - '10'
  - '0'
  - '27'
  - '0'
  says: the USDC sale's competition 0 had sold 27 tickets at block 25800000
  for:
  - what
- id: usdc-sale-now
  call: '0x21c3d6f83f2e59aa1d29f0212faa4e49ba5fe057'
  fn: competitions(uint32)(bool,uint8,uint32,uint32,uint32,uint64,uint8,uint8,uint32,uint32)
  args:
  - 0
  is:
  - 'true'
  - '1'
  - '0'
  - '1000'
  - '1772318591'
  - '10000'
  - '10'
  - '0'
  - '34'
  - '0'
  says: the USDC sale's competition 0 has sold 34 tickets at the as-of block
  for:
  - what
- id: box1
  call: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  fn: boxesInstant(uint32)(uint64,uint64,uint64,uint32,bool)
  args:
  - 1
  is:
  - '10000'
  - '20000'
  - '9131138316486226933'
  - '1771706039'
  - 'true'
  says: instant box 1 exists, priced 0.01 USDT
  for:
  - what
- id: box2
  call: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  fn: boxesInstant(uint32)(uint64,uint64,uint64,uint32,bool)
  args:
  - 2
  is:
  - '1000000'
  - '1010000'
  - '18081462012844015574'
  - '1771705979'
  - 'true'
  says: instant box 2 exists, priced 1 USDT
  for:
  - what
- id: box3
  call: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  fn: boxesInstant(uint32)(uint64,uint64,uint64,uint32,bool)
  args:
  - 3
  is:
  - '0'
  - '0'
  - '0'
  - '0'
  - 'false'
  says: instant box 3 does not exist
  for:
  - what
- id: usdc-sale-owner
  call: '0x21c3d6f83f2e59aa1d29f0212faa4e49ba5fe057'
  fn: owner()(address)
  is: '0x320c4c044f7FcBd217F7B5250c440F140E3aaefA'
  says: the USDC sale's owner is 0x320c4c04
  for:
  - what
- id: usdc-owner-singleton
  storage: '0x320c4c044f7fcbd217f7b5250c440f140e3aaefa'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a'
  says: that owner is a proxy whose singleton is 0x41675c09
  for:
  - what
- id: usdc-owner-version
  call: '0x320c4c044f7fcbd217f7b5250c440f140e3aaefa'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner answers Safe version 1.4.1
  for:
  - what
- id: usdc-owner-threshold
  call: '0x320c4c044f7fcbd217f7b5250c440f140e3aaefa'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner Safe needs two signatures
  for:
  - what
- id: user-mismatch
  call: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  data: '0x40c8847c00000000000000000000000000000000000000000000000000000000a6730ef1000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004121892fc81fe5d27f0ce833ecbd7d390f4ac3851eec3de03eedbdec33a9ffb4f15aa098835392d498228adf10a94760504f3f71d840408a8c569c8928dded984f1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x94e620355505f78cbfd09d6e3a4de765012e9166':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: User mismatch
  says: with the test key stored, its approval sent by an account other than the named buyer reverts with User mismatch
  for:
  - notes
- id: set-zero
  call: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  data: '0x81803f2b0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x841cd0530c7b6184a5cd729c4a9830e321f09179'
  reverts_with: Backend pubkey cannot be zero address
  says: setBackendPubkey refuses the zero address, even from the owner
  for:
  - notes
- id: admin-slot
  storage: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000044a86aa6383a3f8b7159e4b5292aad0edd38aee'
  says: the proxy's admin is the ProxyAdmin 0x044a86aa
  for:
  - notes
- id: admin-upgrade
  selector: '0x044a86aa6383a3f8b7159e4b5292aad0edd38aee'
  fn: upgradeAndCall(address,address,bytes)
  says: the ProxyAdmin has upgradeAndCall
  for:
  - notes
- id: verified-size
  code: '0x96b1704d0ba25d364e54caece411a69035638161'
  is: contract
  bytes: 18651
  says: the verified MoreThanBlocks 0x96b1704d is also 18,651 bytes
  for:
  - notes
- id: sel-wusdt
  selector: '0x28648b2d137b426e4064d86a95dbe0a80a5a2de4'
  fn: withdrawUsdt()
  says: the implementation has withdrawUsdt
  for:
  - notes
- id: t-wrong
  call: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  data: '0xb4b359830000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000a6730ef2000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041a2eb3a09207f75031f07584e34dcd2f69bc007580ba8513e3eb377d4a85d046b382a08a7cd4f954f94bf3a3e155f6577c2b0a7dbc73149b13069d6c702f2756a1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Invalid signature
  says: a ticket approval signed by a test key is refused with Invalid signature
  for:
  - what
- id: t-key
  call: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  data: '0xb4b359830000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000a6730ef2000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041a2eb3a09207f75031f07584e34dcd2f69bc007580ba8513e3eb377d4a85d046b382a08a7cd4f954f94bf3a3e155f6577c2b0a7dbc73149b13069d6c702f2756a1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x94e620355505f78cbfd09d6e3a4de765012e9166':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: Signature expired
  says: with the stored key set to that test key, the ticket approval passes the signature check and stops at its
    expiry
  for:
  - justification
  - what
- id: t-other
  call: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  data: '0xb4b359830000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000a6730ef2000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041bf336ba9fefa99f1c67f179f8234747c92bfa460861c07e33c5bedd2330456f97da670a6fc5d1213c81713c7ee20dc37c77658c53d7bab9421c2d73ad7a403bf1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x94e620355505f78cbfd09d6e3a4de765012e9166':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: Invalid signature
  says: with the test key stored, the same ticket approval signed by another key is refused with Invalid signature
  for:
  - what
- id: t-zero
  call: '0x94e620355505f78cbfd09d6e3a4de765012e9166'
  data: '0xb4b359830000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000a6730ef2000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xf645eedf'
  says: a ticket signature whose recovery returns zero reverts with ECDSAInvalidSignature
  for:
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
- who: r-94e62035, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MoreThanBlocks USDT sale proxy 0x94e6 (added in review; unverified code, judged from bytecode
    and simulations): every purchase needs an approval that ECDSA-recovers to the stored backend key 0x28db (no
    code); a zero recovery reverts ECDSAInvalidSignature; no direct purchase path (PQ-17); the owner (no code, nonce
    165) can setBackendPubkey. Dormant: no ticket sold and 0.06 USDT held unchanged from block 24,558,212; the team
    sells through its USDC sale 0x21c3 (same key, already a card). INFORMATIONAL, liveness. The refuter objected
    that it read as active and that a test approval passes the check then expires; the author fixed both, and the
    refuter then agreed.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Pinned-block simulations confirm backend-only approvals, zero-recovery rejection and owner key rotation; guard and activity reads support dormancy, and no duplicate is filed."
  claims: "f49d84cea3dea3bd4fb3fddf3f61027293109fe59547bc4c99880dcf12dd67a3"
related: []
---

## What happens

This USDT sale's purchases need an ECDSA approval from its backend key. Dormant: no ticket sold since block 24,558,212; 0.06 USDT held then and now. Sales go on at USDC sale 0x21c3d6f8, same key. If the key's account takes real code, sales revert; EIP-7702 delegation works. The owner can swap keys.

## Evidence

- [buyBoxInstant](https://etherscan.io/address/0x28648b2d137b426e4064d86a95dbe0a80a5a2de4#code) refuses a test key's approval; with that key stored, it passes the signature check, then reverts: expired.
- [A ticket purchase](https://etherscan.io/tx/0xbc30cebfabd74759a07e00692c214aac4b30fe80a1cd80c373ed21b2e7c2c673) approved while the backend key was 0x28dba8fd succeeded.
- [setBackendPubkey](https://etherscan.io/address/0x28648b2d137b426e4064d86a95dbe0a80a5a2de4#code) replaces the stored backend key and answers only the owner.

## Reviewer notes

### Mechanism

The proxy (EIP-1967, initialized) runs unverified implementation 0x28648b2d, whose purchase opcode constants match those of the verified MoreThanBlocks 0x96b1704d; it has usdt() and withdrawUsdt() but no usdc(). Every statement below about its behaviour comes from simulations of this code. buyBoxInstant and buyCompetitionTicket recover a backend approval and compare it with backendPubkey (slot 4, 0x28dba8fd, no code, nonce 0). Simulated at the block for both functions: a test key's approval reverts Invalid signature; with slot 4 set to the test key it passes the signature check and stops at its expiry, while another key's approval still reverts. A signature recovering zero reverts ECDSAInvalidSignature (0xf645eedf) in both, so under EIP-8151 a backend key with real code blocks every purchase. Guards: paused() false, boxes 0-2 exist, competitions 0-2 active, the VRF wrapper quotes a price. setBackendPubkey is owner-only (Only owner otherwise), refuses zero, and replaces slot 4 (Multicall3 simulation as owner). The owner 0x841cd053 is an account without code with nonce 165. The ProxyAdmin 0x044a86aa, owned by 0xd8a07dc3, can also upgrade. The sale holds 0.06 USDT, as at block 24558212, and competitions 0-2 sold no ticket since then (competition 3 does not exist); sales continue at the USDC sale 0x21c3d6f8, owned by a 2-signature Safe 1.4.1, which trusts the same backend key; no box reward is owed and withdrawUsdt lets the owner take all of it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path for a backend key with code: the implementation has no isValidSignature selector, and a zero recovery reverts (simulated).
- Ruled out: a direct purchase without the backend approval, or a direct call by the key holder for the same act: with a test key stored, its approval sent by another account than the named buyer reverts with User mismatch, so the buyer must be the caller and must hold an approval; the backend key's account has never sent a transaction.
- Ruled out: the address being a retired copy: the proxy is initialized, not paused, and its owner's key is in use; the USDC sale 0x21c3d6f8 is a separate deployment.
- Ruled out: the old note's 'behind 0x96b1704d': this proxy runs other code, 0x28648b2d.
- Ruled out: a fixed 3,000-gas budget for the recovery: the implementation's code has no PUSH2 3000 directly before a STATICCALL (610bb8fa absent).
- Ruled out: a pending reward owed to buyers in the held USDT: getBlockedRewardAmount is 0 at the block.
- Ruled out: a set-aside as unverified code with no use (review/README.md, fourth recipe): that needs nothing held, no token priced or not, and a row no reader added as the account in use; it holds 0.06 USDT (usdt-now) and a reader added it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
