---
id: oracletoken-ff23afd0-rotate-signer-before-migrating
format: 2
title: ORT quote signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff23afd044a967f83868ef4042d1affafde59be8'
  name: OracleToken
  code: verified
  code_url: https://etherscan.io/address/0xff23afd044a967f83868ef4042d1affafde59be8#code
  copies: 8
  family: 8a7ca990cb30eb41d51afcab2aff9c99
  upgradeable: 'no'
  admin: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setAuthorizedSigner before moving the owner account 0x6759a93330364a4fbb7f3c4c67874360881c1b0f
  to real code.
evidence_level: executed
checks:
- id: before
  code: '0xff23afd044a967f83868ef4042d1affafde59be8'
  is: empty
  at: 23659517
  says: no code at this address at block 23,659,517
  for:
  - notes
- id: deployed
  code: '0xff23afd044a967f83868ef4042d1affafde59be8'
  is: contract
  bytes: 11882
  at: 23659518
  says: this token was deployed at block 23,659,518
  for:
  - notes
- id: name
  call: '0xff23afd044a967f83868ef4042d1affafde59be8'
  fn: name()(string)
  is: ORT
  says: the token is named ORT
  for:
  - notes
- id: owner
  call: '0xff23afd044a967f83868ef4042d1affafde59be8'
  fn: owner()(address)
  is: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  says: the owner is 0x6759a93330364a4fbb7f3c4c67874360881c1b0f
  for:
  - action
  - evidence-2
  - what
- id: signer
  call: '0xff23afd044a967f83868ef4042d1affafde59be8'
  fn: authorizedSigner()(address)
  is: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  says: the stored signer is the owner's own account
  for:
  - action
  - what
- id: signer-slot
  storage: '0xff23afd044a967f83868ef4042d1affafde59be8'
  slot: '0x9'
  is: '0x0000000000000000000000006759a93330364a4fbb7f3c4c67874360881c1b0f'
  says: storage slot 9 holds the signer address
  for:
  - notes
- id: owner-code
  code: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner and signer account holds an EIP-7702 delegation, not real code
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  is: 292
  says: the owner account has sent 292 transactions by the block
  for:
  - notes
- id: swap-sel
  selector: '0xff23afd044a967f83868ef4042d1affafde59be8'
  fn: swapExactTokensForTokens(uint256,uint256,address[],address,bytes)
  says: buys and sells go through swapExactTokensForTokens
  for:
  - what
- id: th-buy
  bytecode: '0xff23afd044a967f83868ef4042d1affafde59be8'
  has: 73f074b3824212380405583cf8c35468293d7647f7a5063bada894acfa411016
  says: the code holds the EIP-712 type hash of the Trade (buy) quote
  for:
  - what
- id: th-sell
  bytecode: '0xff23afd044a967f83868ef4042d1affafde59be8'
  has: 6c18fb125018199da1618bcfc336c8bfed96659001496718b167762eace5d07e
  says: the code holds the EIP-712 type hash of the SellTrade (sell) quote
  for:
  - what
- id: recover
  bytecode: '0xff23afd044a967f83868ef4042d1affafde59be8'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - what
- id: no1271
  selector: '0xff23afd044a967f83868ef4042d1affafde59be8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0xff23afd044a967f83868ef4042d1affafde59be8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy ERC-1271 selector 0x20c13b0b either
  for:
  - evidence-1
  - what
- id: sell-ok
  call: '0xff23afd044a967f83868ef4042d1affafde59be8'
  data: '0xd6ee0e650000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000ff23afd044a967f83868ef4042d1affafde59be8000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000016000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000000000000000000000000000000000174876e7ff6e6f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041eacd15a83e0a58e8009597f48de79fee7e29f0e741104e02d5402f3b65bc25b90387b4152427d7b07a676b9055f74dcfc1d27b185d3e877fa34df9d4e36232261b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xff23afd044a967f83868ef4042d1affafde59be8':
      stateDiff:
        '0xf043c50fe795c69f30b8ff78b84032dc53a9d87ca283ae10a1dacfbb648e83ef': '0x00000000000000000000000000000000000000000000003635c9adc5dea00000'
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x00000000000000000000000014791697260e4c9a71f18484c9f997b308e59325'
  reverts_with: Not enough balance
  says: a sell quote signed by a test key passes the signature check once slot 9 holds that key, and stops only
    at the vault's empty balance
  for:
  - evidence-1
  - what
- id: sell-bad
  call: '0xff23afd044a967f83868ef4042d1affafde59be8'
  data: '0xd6ee0e650000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000ff23afd044a967f83868ef4042d1affafde59be8000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000016000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000000000000000000000000000000000174876e7ff6e6f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041eacd15a83e0a58e8009597f48de79fee7e29f0e741104e02d5402f3b65bc25b90387b4152427d7b07a676b9055f74dcfc1d27b185d3e877fa34df9d4e36232261b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xff23afd044a967f83868ef4042d1affafde59be8':
      stateDiff:
        '0xf043c50fe795c69f30b8ff78b84032dc53a9d87ca283ae10a1dacfbb648e83ef': '0x00000000000000000000000000000000000000000000003635c9adc5dea00000'
  reverts_with: Invalid signature
  says: 'the same signed sell with the stored signer reverts with Invalid signature: the recovered address is compared
    with slot 9'
  for:
  - evidence-1
  - what
- id: buy-bad
  call: '0xff23afd044a967f83868ef4042d1affafde59be8'
  data: '0xd6ee0e6500000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000ff23afd044a967f83868ef4042d1affafde59be80000000000000000000000000000000000000000000000000000000000000160000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000000000000000000000000000000000174876e7ff6e6f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000416a6283106e39ec3080bf00635a9ed6c81b4152ac33b0168a26dcedeaf5e645fe182a10de1c018dbf3703f3ce7c8da1a7e1522189334c6d4eae3382174b6472f31b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Invalid signature
  says: a buy quote not signed by the stored signer reverts with Invalid signature
  for:
  - what
- id: zero
  call: '0xff23afd044a967f83868ef4042d1affafde59be8'
  data: '0xd6ee0e650000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000ff23afd044a967f83868ef4042d1affafde59be8000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000016000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000000000000000000000000000000000174876e7ff6e6f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xff23afd044a967f83868ef4042d1affafde59be8':
      stateDiff:
        '0xf043c50fe795c69f30b8ff78b84032dc53a9d87ca283ae10a1dacfbb648e83ef': '0x00000000000000000000000000000000000000000000003635c9adc5dea00000'
  reverts_with: '0xf645eedf'
  says: a signature that recovers to zero reverts with the ECDSA library's ECDSAInvalidSignature()
  for:
  - what
- id: set-code
  bytecode: '0xff23afd044a967f83868ef4042d1affafde59be8'
  has: 600980546001600160a01b031916821790557f5553331329228fbd4123164423717a4a7539f6dfa1c3279a923b98fd681a6c73
  says: setAuthorizedSigner writes the new address into slot 9 and emits SignerUpdated(address)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-owner
  call: '0xff23afd044a967f83868ef4042d1affafde59be8'
  data: '0xd279b0ca0000000000000000000000002222222222222222222222222222222222222222'
  from: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  is: 0x
  says: the owner can call setAuthorizedSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-other
  call: '0xff23afd044a967f83868ef4042d1affafde59be8'
  data: '0xd279b0ca0000000000000000000000002222222222222222222222222222222222222222'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa70000000000000000000000001111111111111111111111111111111111111111'
  says: any other caller gets OwnableUnauthorizedAccount
  for:
  - evidence-2
- id: vault
  call: '0xff23afd044a967f83868ef4042d1affafde59be8'
  fn: vault()(address)
  is: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  says: the token pays into and out of the vault 0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b
  for:
  - what
- id: auth
  call: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  data: '0x9bc7c586000000000000000000000000ff23afd044a967f83868ef4042d1affafde59be8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the vault's authorizedTokens flag (selector 0x9bc7c586) is true for this token
  for:
  - notes
- id: vault-pass
  call: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  data: '0x2b3712950000000000000000000000006759a93330364a4fbb7f3c4c67874360881c1b0f0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xff23afd044a967f83868ef4042d1affafde59be8'
  reverts_with: Not enough balance
  says: a vault payout called by this token passes the authorization and stops only on the vault's empty balance
  for:
  - notes
- id: vault-other
  call: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  data: '0x2b3712950000000000000000000000006759a93330364a4fbb7f3c4c67874360881c1b0f0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Not authorized
  says: the same payout from an unauthorized caller reverts with Not authorized
  for:
  - notes
- id: vault-owner
  call: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  fn: owner()(address)
  is: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  says: the vault's owner is the same account
  for:
  - notes
- id: vault-list
  call: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  data: '0xb1cbce87'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000005000000000000000000000000ff23afd044a967f83868ef4042d1affafde59be80000000000000000000000004573e51337145e983b3e56987584ef56d60d7dde00000000000000000000000052c2c29af849213d1d5f2a0143d5810bc38d39f5000000000000000000000000ae5b3cb3e3c664be504362c3c80c4acf0a40f8730000000000000000000000004782aceda23706af3226837537ab63c1f426fafd'
  says: the vault's authorized list (selector 0xb1cbce87) holds this token, two more ORT builds and two other contracts
  for:
  - notes
- id: supply
  call: '0xff23afd044a967f83868ef4042d1affafde59be8'
  fn: totalSupply()(uint256)
  is: '0'
  says: no ORT of this token is outstanding
  for:
  - what
- id: usdc-here
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xff23afd044a967f83868ef4042d1affafde59be8'
  is: '0'
  says: this token holds no USDC
  for:
  - notes
- id: usdc-vault
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  is: '0'
  says: the vault holds no USDC
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xff23afd044a967f83868ef4042d1affafde59be8'
  is: '0'
  says: this token holds no ETH
  for:
  - notes
- id: amm
  call: '0xff23afd044a967f83868ef4042d1affafde59be8'
  fn: getAMMPrice()(uint256)
  reverts_with: Invalid reserves
  says: the virtual AMM reserves are unset, so the AMM pricing reverts
  for:
  - notes
- id: faucet
  call: '0xff23afd044a967f83868ef4042d1affafde59be8'
  fn: faucet()()
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa70000000000000000000000001111111111111111111111111111111111111111'
  says: faucet is owner-only
  for:
  - notes
- id: c4573-code
  code: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  is: contract
  bytes: 11882
  says: 0x4573e51337145e983b3e56987584ef56d60d7dde holds a contract of the same size
  for:
  - notes
- id: c4573-owner
  call: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  fn: owner()(address)
  is: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  says: 0x4573e51337145e983b3e56987584ef56d60d7dde has the same owner
  for:
  - notes
- id: c4573-signer
  call: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  fn: authorizedSigner()(address)
  is: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  says: 0x4573e51337145e983b3e56987584ef56d60d7dde has the same signer
  for:
  - notes
- id: c4573-supply
  call: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  fn: totalSupply()(uint256)
  is: '0'
  says: no ORT of 0x4573e51337145e983b3e56987584ef56d60d7dde is outstanding
  for:
  - notes
- id: c52c2-code
  code: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  is: contract
  bytes: 11882
  says: 0x52c2c29af849213d1d5f2a0143d5810bc38d39f5 holds a contract of the same size
  for:
  - notes
- id: c52c2-owner
  call: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  fn: owner()(address)
  is: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  says: 0x52c2c29af849213d1d5f2a0143d5810bc38d39f5 has the same owner
  for:
  - notes
- id: c52c2-signer
  call: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  fn: authorizedSigner()(address)
  is: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  says: 0x52c2c29af849213d1d5f2a0143d5810bc38d39f5 has the same signer
  for:
  - notes
- id: c52c2-supply
  call: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  fn: totalSupply()(uint256)
  is: '0'
  says: no ORT of 0x52c2c29af849213d1d5f2a0143d5810bc38d39f5 is outstanding
  for:
  - notes
- id: c4573-before
  code: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  is: empty
  at: 23660048
  says: 0x4573e51337145e983b3e56987584ef56d60d7dde did not exist at block 23,660,048
  for:
  - notes
- id: c52c2-before
  code: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  is: empty
  at: 23660270
  says: 0x52c2c29af849213d1d5f2a0143d5810bc38d39f5 did not exist at block 23,660,270
  for:
  - notes
- id: src-swap
  source: '0xff23afd044a967f83868ef4042d1affafde59be8'
  file: contracts/oracleToken.sol
  line: 206
  has: function swapExactTokensForTokens(
  says: buys and sells go through swapExactTokensForTokens
  for:
  - what
- id: src-buypath
  source: '0xff23afd044a967f83868ef4042d1affafde59be8'
  file: contracts/oracleToken.sol
  line: 220
  has: if (path[0] == address(usdc) && path[1] == address(this)) {
  says: the USDC to ORT path is a buy
  for:
  - what
- id: src-sig-buy
  source: '0xff23afd044a967f83868ef4042d1affafde59be8'
  file: contracts/oracleToken.sol
  line: 237
  has: require(ECDSA.recover(digest, signature) == authorizedSigner, "Invalid signature");
  says: a buy requires a quote whose ECDSA recovery equals the stored signer
  for:
  - evidence-1
  - what
- id: src-buy-vault
  source: '0xff23afd044a967f83868ef4042d1affafde59be8'
  file: contracts/oracleToken.sol
  line: 320
  has: vault.depositToVault(address(this), netUsdc);
  says: the signed-price buy deposits the buyer's USDC into the vault
  for:
  - notes
- id: src-sellpath
  source: '0xff23afd044a967f83868ef4042d1affafde59be8'
  file: contracts/oracleToken.sol
  line: 331
  has: else if (path[0] == address(this) && path[1] == address(usdc)) {
  says: the ORT to USDC path is a sell
  for:
  - what
- id: src-sig-sell
  source: '0xff23afd044a967f83868ef4042d1affafde59be8'
  file: contracts/oracleToken.sol
  line: 349
  has: require(ECDSA.recover(digest, signature) == authorizedSigner, "Invalid signature");
  says: a sell requires a quote whose ECDSA recovery equals the stored signer
  for:
  - evidence-1
  - what
- id: src-sell-vault
  source: '0xff23afd044a967f83868ef4042d1affafde59be8'
  file: contracts/oracleToken.sol
  line: 417
  has: vault.withdrawToUser(msg.sender, usdcOut);
  says: the signed-price sell pays the seller from the vault
  for:
  - notes
- id: src-set
  source: '0xff23afd044a967f83868ef4042d1affafde59be8'
  file: contracts/oracleToken.sol
  lines:
  - 132
  - 136
  has: function setAuthorizedSigner(address _signer) external onlyOwner {
  says: the owner replaces the signer with any nonzero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: src-owner
  source: '0xff23afd044a967f83868ef4042d1affafde59be8'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 63
  - 67
  has: revert OwnableUnauthorizedAccount(_msgSender());
  says: onlyOwner reverts for any caller other than the owner
  for:
  - evidence-2
  - justification
  - what
- id: src-zero
  source: '0xff23afd044a967f83868ef4042d1affafde59be8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 151
  has: if (signer == address(0)) {
  says: a zero recovery is marked InvalidSignature
  for:
  - what
- id: src-zero-revert
  source: '0xff23afd044a967f83868ef4042d1affafde59be8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: and the library reverts with ECDSAInvalidSignature()
  for:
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
- who: r-ff23afd0, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ORT build 0xff23 (unverified, judged from bytecode and simulations): every buy and sell, including
    the AMM-priced variants, needs a quote that ECDSA-recovers to slot 9, the owner''s own account 0x6759 (EIP-7702-delegated);
    zero recovery reverts ECDSAInvalidSignature; no ERC-1271; owner-only setAuthorizedSigner. Live: the vault 0x6679
    authorizes it. No ORT outstanding; vault, USDC and ETH balances zero; whose empty. Requeued from unreviewed
    as one of the copies in use after 0xa197. LOW -> INFORMATIONAL PQ-17, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm ECDSA-only quotes, owner-controlled signer rotation, stated balances and unset AMM reserves; no duplicate or equivalent user bypass exists."
  claims: "29cb59a9de97043f0cfbfb40231640cfcf3af0cb3cb7eee25e8cb1eddac45b2d"
related: []
---

## What happens

Buys and sells of this ORT token need a price quote signed with ECDSA by its stored signer, the owner's own account. If that account takes real code, quotes stop verifying until the owner sets a new signer; its EIP-7702 delegation keeps working. No ORT is outstanding and its vault holds no USDC.

## Evidence

- [swapExactTokensForTokens](https://etherscan.io/address/0xff23afd044a967f83868ef4042d1affafde59be8#code) requires each buy or sell quote's ECDSA recovery to equal the stored signer; it has no ERC-1271 call.
- [setAuthorizedSigner](https://etherscan.io/address/0xff23afd044a967f83868ef4042d1affafde59be8#code) lets only the owner 0x6759a93330364a4fbb7f3c4c67874360881c1b0f replace the signer.

## Reviewer notes

### Mechanism

swapExactTokensForTokens (lines 206-431) takes the USDC-to-ORT path as a buy (line 220) and ORT-to-USDC as a sell (line 331). Each decodes a Trade or SellTrade quote and a signature, hashes it under EIP-712 (domain OracleToken, version 1, this address) and requires the OpenZeppelin ECDSA recovery to equal authorizedSigner, else Invalid signature (lines 237, 349). A signed buy deposits the USDC into the vault (line 320); a signed sell pays from it (line 417). Simulations agree: a quote signed by a test key passes once slot 9 holds that key and stops at the vault's empty balance, and fails with Invalid signature against the stored signer. A zero recovery, what EIP-8151 returns for a signer with real code, reverts with ECDSAInvalidSignature() (ECDSA lines 148-151, 173). There is no ERC-1271 path. The signer is the owner's account 0x6759a93330364a4fbb7f3c4c67874360881c1b0f, which holds an EIP-7702 delegation and so still recovers. setAuthorizedSigner (lines 132-136), owner-only, writes a new nonzero signer. The vault 0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b, owned by the same account, authorizes this token; at the block total supply is 0, the vault and the token hold no USDC, the token no ETH, and the AMM reserves are unset.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: neither isValidSignature selector is in the code.
- Ruled out: a direct call for the same act: faucet mints to the owner only and is no user buy or sell; no owner function trades for a user.
- Ruled out: a retired copy: the same owner deployed this token at block 23,659,518 and two more ORT builds of the same size and signer, 0x4573e51337145e983b3e56987584ef56d60d7dde (block 23,660,049) and 0x52c2c29af849213d1d5f2a0143d5810bc38d39f5 (block 23,660,271); the vault authorizes all three, and none has ORT outstanding.
- Ruled out: an earlier build 0xa1975d282fb861c77175eb31002251dc21d8d679 runs other code and is filed on its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
