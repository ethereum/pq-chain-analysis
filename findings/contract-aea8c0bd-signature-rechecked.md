---
id: contract-aea8c0bd-signature-rechecked
format: 2
title: Channel provider loses paid balances if a user's account takes real code
status: candidate
severity: CRITICAL
justification: A user voids its signed balance by taking real code and settles low; the provider loses payment and
  no admin can fix it.
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  code: bytecode
  code_url: https://etherscan.io/address/0xaea8c0bd934821af53e649bb0541e25024c27b2a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 569
  whose: users
  basis: held
activity: {}
impact: funds-loss
action: Close open channels with each user's latest signed balance now; open no new channels here.
evidence_level: bytecode
checks:
- id: provider
  call: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  fn: provider()(address)
  is: '0x3b12309c7544cd27bfc39c1367537c7a444eaf80'
  says: the provider key is 0x3b12309c7544cd27bfc39c1367537c7a444eaf80
  for:
  - notes
- id: receiver
  call: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  fn: receiver()(address)
  is: '0x795ffd28f1e8fb301f67003e38d9951c30c683c6'
  says: the receiver address is 0x795ffd28f1e8fb301f67003e38d9951c30c683c6
  for:
  - notes
- id: counter
  call: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  fn: counter()(uint256)
  is: '23'
  says: 23 channels have been created
  for:
  - notes
- id: settle-min
  call: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  fn: settleWindowMin()(uint256)
  is: '1'
  says: the shortest settle window is 1 block
  for:
  - notes
- id: settle-max
  call: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  fn: settleWindowMax()(uint256)
  is: '9'
  says: the longest settle window is 9 blocks
  for:
  - notes
- id: domain
  call: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  fn: DOMAIN_SEPERATOR()(bytes32)
  is: '0x9a5d10362d1756629cf9c1874283d6a5f15f97a43cdd33f973a4c6be254a3557'
  says: the EIP-712 domain separator is set
  for:
  - what
- id: typehash
  call: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  fn: TRANSFER_TYPEHASH()(bytes32)
  is: '0x3b8edc9e7a2c2372a45aa463a8407365c36fdebb940ff746b7783c80e271f96d'
  says: balance proofs use the Transfer(channelID,balance,nonce,additionalHash) type
  for:
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  is: '310000000000000000'
  says: the contract holds 0.31 ETH at the block
  for:
  - evidence-3
  - what
  - whose
- id: usdt-balance
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  is: '9100000'
  says: the contract holds 9.1 USDT at the block
  for:
  - evidence-3
  - what
  - whose
- id: open-eth-channel
  call: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  data: '0x75af23754a62ba12ed0470dc6e88a2373cc883f74566036dd1977e164230a4546b546893'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dc788af054e68bb012792a77b4f6b74c2933507100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002c68af0bb14000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: channel 0x4a62... is open with 0.2 ETH deposited by user 0xdc78...
  for:
  - action
  - evidence-3
  - what
  - whose
- id: open-usdt-channel
  call: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  data: '0x75af237501f7b55eb99799afb71fd9e8a95ee801e33c03aaa54421e460a35910e9ac3fdc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dc788af054e68bb012792a77b4f6b74c2933507100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000002f4d6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: channel 0x01f7... is open with 3.1 USDT deposited by user 0xdc78...
  for:
  - action
  - evidence-3
  - what
  - whose
- id: ecrecover-call
  bytecode: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  has: 60018682858560405160008152602001604052604051808581526020018460ff1660ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa
  says: the code calls precompile 1 (ecrecover) with GAS and a 65-byte signature check
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - what
- id: no-1271-legacy
  selector: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 isValidSignature(bytes,bytes) selector
  for:
  - what
- id: no-proxy
  storage: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - evidence-3
- id: no-upgrade
  selector: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - action
  - evidence-3
  - justification
- id: initialize-done
  call: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  data: '0xd13f90b40000000000000000000000003b12309c7544cd27bfc39c1367537c7a444eaf80000000000000000000000000795ffd28f1e8fb301f67003e38d9951c30c683c6000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000090000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Contract instance has already been initialized
  says: initialize is already used, so provider and receiver cannot be reset
  for:
  - justification
- id: user-close
  call: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  data: '0x5a95b4da740b4e868acb2093b86b42eac587030633766d748ccb28db0fdd1905d842099400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0xaea8c0bd934821af53e649bb0541e25024c27b2a':
      stateDiff:
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6dc': '0x00000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf01'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6dd': '0x0000000000000000000000000000000000000000000000000000000000000005'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6de': '0x000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6df': '0x00000000000000000000000000000000000000000000000000000000000003e8'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6e0': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6e1': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the channel's user starts a close naming balance 0 with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: user-close-other
  call: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  data: '0x5a95b4da740b4e868acb2093b86b42eac587030633766d748ccb28db0fdd1905d842099400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  from: '0x2b5ad5c4795c026514f8317c7a215e218dccd6cf'
  override:
    '0xaea8c0bd934821af53e649bb0541e25024c27b2a':
      stateDiff:
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6dc': '0x00000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf01'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6dd': '0x0000000000000000000000000000000000000000000000000000000000000005'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6de': '0x000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6df': '0x00000000000000000000000000000000000000000000000000000000000003e8'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6e0': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6e1': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: only user can trigger
  says: only the channel's user can start that close
  for:
  - evidence-2
- id: pc-ok
  call: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  data: '0x908c1c06740b4e868acb2093b86b42eac587030633766d748ccb28db0fdd1905d842099400000000000000000000000000000000000000000000000000000000000001900000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d54c023d514b1d04752131cfaa5570e3456ea879bda2e323827f289161df75fd67e1d1d1132be6c1dbf6e60aa1e8a82073a28fd804593c253df1b69f6305370a1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3b12309c7544cd27bfc39c1367537c7a444eaf80'
  override:
    '0xaea8c0bd934821af53e649bb0541e25024c27b2a':
      stateDiff:
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6dc': '0x00000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf01'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6dd': '0x0000000000000000000000000000000000000000000000000000000000000005'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6de': '0x000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6df': '0x00000000000000000000000000000000000000000000000000000000000003e8'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6e0': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6e1': '0x0000000000000000000000000000000000000000000000000000000000000000'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      code: '0x60043573795ffd28f1e8fb301f67003e38d9951c30c683c614156050576024357f00000000000000000000000000000000000000000000000000000000000001901415605057600160005260206000f35b600435737e5f4552091a69125d5dfcb7b8c2659029395bdf141560a1576024357f0000000000000000000000000000000000000000000000000000000000000258141560a157600160005260206000f35b60006000fd'
  is: 0x
  says: a valid user signature lets the provider close, paying the receiver 400 and the user 600 of a 1000 deposit
  for:
  - action
  - evidence-1
  - evidence-2
  - what
- id: pc-bad
  call: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  data: '0x908c1c06740b4e868acb2093b86b42eac587030633766d748ccb28db0fdd1905d842099400000000000000000000000000000000000000000000000000000000000001900000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ade0efc04b298da090b98c9435e664ccc4fe230b3d5a3f0bf0b1ce20e11ea36335de719d74a0f239f43d161de277be79744688af4873cdff2a7d4da5407f4b5c1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3b12309c7544cd27bfc39c1367537c7a444eaf80'
  override:
    '0xaea8c0bd934821af53e649bb0541e25024c27b2a':
      stateDiff:
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6dc': '0x00000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf01'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6dd': '0x0000000000000000000000000000000000000000000000000000000000000005'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6de': '0x000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6df': '0x00000000000000000000000000000000000000000000000000000000000003e8'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6e0': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6e1': '0x0000000000000000000000000000000000000000000000000000000000000000'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      code: '0x60043573795ffd28f1e8fb301f67003e38d9951c30c683c614156050576024357f00000000000000000000000000000000000000000000000000000000000001901415605057600160005260206000f35b600435737e5f4552091a69125d5dfcb7b8c2659029395bdf141560a1576024357f0000000000000000000000000000000000000000000000000000000000000258141560a157600160005260206000f35b60006000fd'
  reverts_with: invalid user signature
  says: a signature from any other key is rejected with invalid user signature
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: pc-other
  call: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  data: '0x908c1c06740b4e868acb2093b86b42eac587030633766d748ccb28db0fdd1905d842099400000000000000000000000000000000000000000000000000000000000001900000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d54c023d514b1d04752131cfaa5570e3456ea879bda2e323827f289161df75fd67e1d1d1132be6c1dbf6e60aa1e8a82073a28fd804593c253df1b69f6305370a1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2b5ad5c4795c026514f8317c7a215e218dccd6cf'
  override:
    '0xaea8c0bd934821af53e649bb0541e25024c27b2a':
      stateDiff:
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6dc': '0x00000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf01'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6dd': '0x0000000000000000000000000000000000000000000000000000000000000005'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6de': '0x000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6df': '0x00000000000000000000000000000000000000000000000000000000000003e8'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6e0': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6e1': '0x0000000000000000000000000000000000000000000000000000000000000000'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      code: '0x60043573795ffd28f1e8fb301f67003e38d9951c30c683c614156050576024357f00000000000000000000000000000000000000000000000000000000000001901415605057600160005260206000f35b600435737e5f4552091a69125d5dfcb7b8c2659029395bdf141560a1576024357f0000000000000000000000000000000000000000000000000000000000000258141560a157600160005260206000f35b60006000fd'
  reverts_with: only provider can trigger
  says: only the provider can submit the close
  for:
  - notes
- id: challenge-call
  call: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  data: '0x57a4bfed740b4e868acb2093b86b42eac587030633766d748ccb28db0fdd1905d842099400000000000000000000000000000000000000000000000000000000000001900000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041d54c023d514b1d04752131cfaa5570e3456ea879bda2e323827f289161df75fd67e1d1d1132be6c1dbf6e60aa1e8a82073a28fd804593c253df1b69f6305370a1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3b12309c7544cd27bfc39c1367537c7a444eaf80'
  override:
    '0xaea8c0bd934821af53e649bb0541e25024c27b2a':
      stateDiff:
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6dc': '0x00000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf02'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6dd': '0x0000000000000000000000000000000000000000000000000000000001936d61'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6de': '0x000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6df': '0x00000000000000000000000000000000000000000000000000000000000003e8'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6e0': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6e1': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the provider's challenge with a valid user signature succeeds on a user-started close
  for:
  - notes
- id: settle-recorded
  call: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  data: '0xfd3d3199740b4e868acb2093b86b42eac587030633766d748ccb28db0fdd1905d8420994'
  from: '0x3b12309c7544cd27bfc39c1367537c7a444eaf80'
  override:
    '0xaea8c0bd934821af53e649bb0541e25024c27b2a':
      stateDiff:
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6dc': '0x00000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf02'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6dd': '0x0000000000000000000000000000000000000000000000000000000001936d56'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6de': '0x000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6df': '0x00000000000000000000000000000000000000000000000000000000000003e8'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6e0': '0x0000000000000000000000000000000000000000000000000000000000000190'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6e1': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      code: '0x60043573795ffd28f1e8fb301f67003e38d9951c30c683c614156050576024357f00000000000000000000000000000000000000000000000000000000000001901415605057600160005260206000f35b600435737e5f4552091a69125d5dfcb7b8c2659029395bdf141560a1576024357f0000000000000000000000000000000000000000000000000000000000000258141560a157600160005260206000f35b60006000fd'
  is: 0x
  says: settling a close recorded at balance 400 pays the user 600 and the receiver 400 of a 1000 deposit
  for:
  - justification
  - what
- id: settle-zero
  call: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  data: '0xfd3d3199740b4e868acb2093b86b42eac587030633766d748ccb28db0fdd1905d8420994'
  from: '0x3b12309c7544cd27bfc39c1367537c7a444eaf80'
  override:
    '0xaea8c0bd934821af53e649bb0541e25024c27b2a':
      stateDiff:
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6dc': '0x00000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf02'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6dd': '0x0000000000000000000000000000000000000000000000000000000001936d56'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6de': '0x000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6df': '0x00000000000000000000000000000000000000000000000000000000000003e8'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6e0': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x5dedadafb3ff90eb2946b5a6d3ccffca1d17253145eac243e1ff322b6c88e6e1': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      code: '0x600435737e5f4552091a69125d5dfcb7b8c2659029395bdf14156050576024357f00000000000000000000000000000000000000000000000000000000000003e81415605057600160005260206000f35b60006000fd'
  is: 0x
  says: settling a close recorded at balance 0 pays the user the whole 1000 deposit
  for:
  - justification
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 makes ecrecover return nothing for an account with real code and lets only its own
    code vouch
  for:
  - justification
  - what
- id: sel-pc
  bytecode: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  has: 908c1c06
  says: the code has the provider's close selector 0x908c1c06
  for:
  - evidence-2
- id: sel-uc
  bytecode: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  has: 5a95b4da
  says: the code has the user's unsigned close selector 0x5a95b4da
  for:
  - evidence-2
- id: sel-settle
  bytecode: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  has: fd3d3199
  says: the code has the settle selector 0xfd3d3199
  for:
  - notes
- id: sel-challenge
  bytecode: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  has: 57a4bfed
  says: the code has the challenge selector 0x57a4bfed
  for:
  - notes
- id: sel-create
  bytecode: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  has: 098fc75e
  says: the code has the create-channel selector 0x098fc75e
  for:
  - notes
- id: sel-deposit
  bytecode: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  has: 43c8af04
  says: the code has the deposit selector 0x43c8af04
  for:
  - notes
- id: bad-user-msg
  bytecode: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  has: 696e76616c69642075736572207369676e6174757265
  says: the code carries the invalid user signature revert message
  for:
  - evidence-1
- id: deposit-token
  bytecode: '0xaea8c0bd934821af53e649bb0541e25024c27b2a'
  has: 23b872dd
  says: the code calls token transferFrom (0x23b872dd) on the token deposit path
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
- who: skylenet:T-01a28fa9-eef0-76d6-bec8-39032671af8b, Amazon Ergo
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-15
reviews:
- who: r-aea8c0bd, the row's refuter
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-168, the reader who settled the row
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: Unverified payment channel (17,758 bytes): providerClose 0x908c1c06 recovers the user''s signed balance
    with ecrecover and rejects any other signer; the user''s unsigned close names any balance and settleChannel
    pays on the recorded balance. Nine channels open at the block hold 0.31 ETH and 9.1 USDT; no proxy or upgrade;
    initialize used. A user whose account takes real code voids the provider''s close and settles low, losing the
    provider''s earned payment; the amended vouch does not help (the user gains). Refuter agreed with every part.
    CRITICAL PQ-15, funds-loss; candidate (bytecode).'
- who: "reader-168"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: ecrecover checks the user's signed balance, userClose 0x5a95b4da settles unsigned at any balance, open channels hold 0.31 ETH and 9.1 USDT, no upgrade path, no other finding."
  claims: "8901d751a16ea740266fff0fd39aa678d2c77b7cef6251da4dddce94c0772bf5"
related: []
---

## What happens

Users fund channels and sign balance proofs for the provider. The provider's close checks the signer with ecrecover against the channel's user. Real code at the user voids recovery unless it vouches; it gains by not vouching, so the claim fails and an unsigned close naming any balance settles on it.

## Evidence

- [The contract](https://etherscan.io/address/0xaea8c0bd934821af53e649bb0541e25024c27b2a#code) recovers the signer with ecrecover and rejects any other signer with "invalid user signature".
- [The user's close](https://etherscan.io/address/0xaea8c0bd934821af53e649bb0541e25024c27b2a#code) needs no signature and names any balance; the provider's close needs the user's signed balance.
- [Open channels](https://etherscan.io/address/0xaea8c0bd934821af53e649bb0541e25024c27b2a) hold 0.31 ETH and 9.1 USDT at the block; the contract has no proxy or upgrade function.

## Reviewer notes

### Mechanism

Bytecode (unverified). Channels are keyed by channelID = keccak256(abi.encodePacked(user, token, counter)) at mapping slot 0x38; the struct stores state/user/flag in slot+0, settleWindow in slot+1, token in slot+2, deposit in slot+3, recorded balance in slot+4, nonce in slot+5. providerClose 0x908c1c06 (state 1, caller provider at slot 0x33) sets state 0 and, when balance or nonce is non-zero, calls internal 0x35cd: it builds the EIP-712 Transfer digest and an eth_sign digest, recovers with ecrecover (0x3dec: STATICCALL to 0x01 with GAS, s<=n/2, v 27/28), and returns 1 if either recovers channel.user; else providerClose reverts "invalid user signature". It pays receiver = balance and user = deposit - balance, then deletes the channel. userClose 0x5a95b4da (state 1, caller user) sets state 2, field1 += block.number, field4=balance, field5=nonce with no signature. challenge 0x57a4bfed (state 2, caller provider, before the deadline) uses the same 0x35cd and updates field4/field5 only when the recovered address is the user. settleChannel 0xfd3d3199 (state 2; provider anytime, anyone after the deadline) pays user = deposit - field4 and receiver = field4. Under EIP-8151 ecrecover returns empty for a user with real code unless its own code vouches; the user gains by not vouching, so providerClose reverts and a challenge cannot raise the balance; its unsigned close then settles low. No proxy (EIP-1967 slot empty), no upgrade selector; initialize reverts, and slot 0x33 has no setter.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: PQ-14 not this: ecrecover is called with GAS (all gas) at the STATICCALL in 0x3dec; no fixed gas amount.
- Ruled out: PQ-16/17/19 not this: the user's close 0x5a95b4da is an unsigned path; the signature checked is the user's balance proof, not the user's own exit.
- Ruled out: No ERC-1271 path: both isValidSignature selectors are absent from the bytecode.
- Ruled out: No update path: EIP-1967 implementation slot is 0, upgradeTo is absent, initialize reverts as already initialized, and provider slot 0x33 has no setter.
- Ruled out: State at block 26,438,999: scanned the 23 create-channel logs (blocks 8,574,643-8,610,566) and read each channel: 9 are open (4 ETH totalling 0.31 ETH, 4 USDT totalling 9.1 USDT, 1 SAI totalling 10 SAI), created in 2019; the contract is not paused.
- Ruled out: No replay cited: the dossier has no scan/use data and no replay record for this address; evidence is bytecode plus eth_call simulations with state overrides.
- Ruled out: The user's cooperative close 0x61d82afe recovers the provider's signature; that is a separate path and not the loss described here.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
