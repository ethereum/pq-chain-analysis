---
id: oracletoken-52c2c29a-rotate-signer-before-migrating
format: 2
title: Dormant ORT25 token refuses trades once its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner's signing account takes real code, and the owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  name: OracleToken
  code: verified
  code_url: https://etherscan.io/address/0x52c2c29af849213d1d5f2a0143d5810bc38d39f5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setAuthorizedSigner before the owner account 0x6759a93330364a4fbb7f3c4c67874360881c1b0f
  takes real code.
evidence_level: executed
checks:
- id: before
  code: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  is: empty
  at: 23660270
  says: no code at this address at block 23,660,270
  for:
  - notes
- id: deployed
  code: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  is: contract
  bytes: 11882
  at: 23660271
  says: this token was deployed at block 23,660,271
  for:
  - notes
- id: symbol
  call: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  fn: symbol()(string)
  is: ORT25
  says: the token's symbol is ORT25
  for:
  - notes
- id: owner
  call: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  fn: owner()(address)
  is: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  says: the owner is 0x6759a93330364a4fbb7f3c4c67874360881c1b0f
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  fn: authorizedSigner()(address)
  is: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  says: the stored signer is the owner's own account
  for:
  - action
  - justification
  - what
- id: signer-slot
  storage: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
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
  selector: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  fn: swapExactTokensForTokens(uint256,uint256,address[],address,bytes)
  says: buys and sells go through swapExactTokensForTokens
  for:
  - what
- id: th-buy
  bytecode: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  has: 73f074b3824212380405583cf8c35468293d7647f7a5063bada894acfa411016
  says: the code holds the EIP-712 type hash of the Trade (buy) quote
  for:
  - what
- id: th-sell
  bytecode: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  has: 6c18fb125018199da1618bcfc336c8bfed96659001496718b167762eace5d07e
  says: the code holds the EIP-712 type hash of the SellTrade (sell) quote
  for:
  - what
- id: recover
  bytecode: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - what
- id: no1271
  selector: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy ERC-1271 selector 0x20c13b0b either
  for:
  - evidence-1
  - what
- id: buy-ok
  call: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  data: '0xd6ee0e6500000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000052c2c29af849213d1d5f2a0143d5810bc38d39f50000000000000000000000000000000000000000000000000000000000000160000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000005f5e10000000000000000000000000000000000000000000000000000000100000000007072000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041be105cfdc56e6851938314619dacf2428136cda41e5f942d8d1e087e45b8cf722db0486fa804a7af7fc80d570f43799799c3f68e5df3e8d589f200fd1094803d1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0x233b1b49de63438bb1ac1a57ef81babcc52ccd4555c968bb144593ea539bbebc': '0x0000000000000000000000000000000000000000000000000000000000989680'
        '0xfb374e4931183baf19f3bf7c28d610010df69e0b3536f673fa9807a8dec60df7': '0x000000000000000000000000000000000000000000000000000000e8d4a51000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000dcef33a6f838000'
  says: a 1 USDC buy quote signed by a test key, with slot 9 set to that key and the buyer given USDC, goes through
    the vault and mints 0.995 ORT
  for:
  - evidence-3
  - what
- id: buy-bad
  call: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  data: '0xd6ee0e6500000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000052c2c29af849213d1d5f2a0143d5810bc38d39f50000000000000000000000000000000000000000000000000000000000000160000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000005f5e10000000000000000000000000000000000000000000000000000000100000000007072000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041be105cfdc56e6851938314619dacf2428136cda41e5f942d8d1e087e45b8cf722db0486fa804a7af7fc80d570f43799799c3f68e5df3e8d589f200fd1094803d1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0x233b1b49de63438bb1ac1a57ef81babcc52ccd4555c968bb144593ea539bbebc': '0x0000000000000000000000000000000000000000000000000000000000989680'
        '0xfb374e4931183baf19f3bf7c28d610010df69e0b3536f673fa9807a8dec60df7': '0x000000000000000000000000000000000000000000000000000000e8d4a51000'
  reverts_with: Invalid signature
  says: 'the same buy against the stored signer reverts with Invalid signature: the recovered address is compared
    with slot 9'
  for:
  - evidence-1
  - what
- id: zero
  call: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  data: '0xd6ee0e6500000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000052c2c29af849213d1d5f2a0143d5810bc38d39f50000000000000000000000000000000000000000000000000000000000000160000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000005f5e10000000000000000000000000000000000000000000000000000000100000000007072000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0x233b1b49de63438bb1ac1a57ef81babcc52ccd4555c968bb144593ea539bbebc': '0x0000000000000000000000000000000000000000000000000000000000989680'
        '0xfb374e4931183baf19f3bf7c28d610010df69e0b3536f673fa9807a8dec60df7': '0x000000000000000000000000000000000000000000000000000000e8d4a51000'
  reverts_with: '0xf645eedf'
  says: a signature that recovers to zero reverts with the ECDSA library's ECDSAInvalidSignature()
  for:
  - what
- id: set-code
  bytecode: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  has: 600980546001600160a01b031916821790557f5553331329228fbd4123164423717a4a7539f6dfa1c3279a923b98fd681a6c73
  says: setAuthorizedSigner writes the new address into slot 9 and emits SignerUpdated(address)
  for:
  - action
  - evidence-2
  - justification
- id: set-owner
  call: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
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
  call: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  data: '0xd279b0ca0000000000000000000000002222222222222222222222222222222222222222'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa70000000000000000000000001111111111111111111111111111111111111111'
  says: any other caller gets OwnableUnauthorizedAccount
  for:
  - action
  - evidence-2
- id: faucet
  call: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  fn: faucet()()
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa70000000000000000000000001111111111111111111111111111111111111111'
  says: faucet is owner-only
  for:
  - notes
- id: vault
  call: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  fn: vault()(address)
  is: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  says: the token pays into and out of the vault 0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b
  for:
  - notes
- id: auth-tx
  tx: '0x1b43158cda47522c3472ae7dc2d0b37a80fa6a2a2ecb1466753f04682925bff0'
  to: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  ok: true
  says: the owner's setAuthorizedToken transaction for this token at block 23,660,280 succeeded
  for:
  - evidence-3
- id: auth
  call: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  data: '0x9bc7c58600000000000000000000000052c2c29af849213d1d5f2a0143d5810bc38d39f5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the vault's authorizedTokens flag (selector 0x9bc7c586) is true for this token at the block
  for:
  - evidence-3
  - what
- id: vault-pass
  call: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  data: '0x2b3712950000000000000000000000006759a93330364a4fbb7f3c4c67874360881c1b0f0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  reverts_with: Not enough balance
  says: a vault payout called by this token passes the authorization and stops only on the vault's empty balance
  for:
  - evidence-3
  - what
- id: vault-other
  call: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  data: '0x2b3712950000000000000000000000006759a93330364a4fbb7f3c4c67874360881c1b0f0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Not authorized
  says: the same payout from an unauthorized caller reverts with Not authorized
  for:
  - what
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
  says: the vault's authorized list (selector 0xb1cbce87) holds this token, 0xff23afd0, 0x4573e513, 0xae5b3cb3 and
    0x4782aced
  for:
  - evidence-3
- id: supply
  call: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  fn: totalSupply()(uint256)
  is: '0'
  says: no ORT of this token is outstanding
  for:
  - what
- id: usdc-here
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  is: '0'
  says: this token holds no USDC
  for:
  - what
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
  - '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  is: '0'
  says: this token holds no ETH
  for:
  - notes
- id: amm
  call: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  fn: getAMMPrice()(uint256)
  reverts_with: Invalid reserves
  says: the virtual AMM reserves are unset, so quotes marked for AMM pricing revert
  for:
  - what
- id: ff23-code
  code: '0xff23afd044a967f83868ef4042d1affafde59be8'
  is: contract
  bytes: 11882
  says: 0xff23afd044a967f83868ef4042d1affafde59be8 holds a contract of the same size
  for:
  - notes
- id: ff23-symbol
  call: '0xff23afd044a967f83868ef4042d1affafde59be8'
  fn: symbol()(string)
  is: ORT25
  says: 0xff23afd044a967f83868ef4042d1affafde59be8 is also ORT25
  for:
  - notes
- id: ff23-owner
  call: '0xff23afd044a967f83868ef4042d1affafde59be8'
  fn: owner()(address)
  is: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  says: 0xff23afd044a967f83868ef4042d1affafde59be8 has the same owner
  for:
  - notes
- id: ff23-signer
  call: '0xff23afd044a967f83868ef4042d1affafde59be8'
  fn: authorizedSigner()(address)
  is: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  says: 0xff23afd044a967f83868ef4042d1affafde59be8 has the same signer
  for:
  - notes
- id: ff23-vault
  call: '0xff23afd044a967f83868ef4042d1affafde59be8'
  fn: vault()(address)
  is: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  says: 0xff23afd044a967f83868ef4042d1affafde59be8 uses the same vault
  for:
  - notes
- id: ff23-supply
  call: '0xff23afd044a967f83868ef4042d1affafde59be8'
  fn: totalSupply()(uint256)
  is: '0'
  says: no ORT of 0xff23afd044a967f83868ef4042d1affafde59be8 is outstanding
  for:
  - notes
- id: c4573-code
  code: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  is: contract
  bytes: 11882
  says: 0x4573e51337145e983b3e56987584ef56d60d7dde holds a contract of the same size
  for:
  - notes
- id: c4573-symbol
  call: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  fn: symbol()(string)
  is: ORT25
  says: 0x4573e51337145e983b3e56987584ef56d60d7dde is also ORT25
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
- id: c4573-vault
  call: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  fn: vault()(address)
  is: '0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b'
  says: 0x4573e51337145e983b3e56987584ef56d60d7dde uses the same vault
  for:
  - notes
- id: c4573-supply
  call: '0x4573e51337145e983b3e56987584ef56d60d7dde'
  fn: totalSupply()(uint256)
  is: '0'
  says: no ORT of 0x4573e51337145e983b3e56987584ef56d60d7dde is outstanding
  for:
  - notes
- id: ae5b-code
  code: '0xae5b3cb3e3c664be504362c3c80c4acf0a40f873'
  is: contract
  bytes: 19236
  says: 0xae5b3cb3e3c664be504362c3c80c4acf0a40f873 holds other code of 19,236 bytes
  for:
  - notes
- id: ae5b-owner
  call: '0xae5b3cb3e3c664be504362c3c80c4acf0a40f873'
  fn: owner()(address)
  is: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  says: 0xae5b3cb3e3c664be504362c3c80c4acf0a40f873 has the same owner
  for:
  - notes
- id: c4782-code
  code: '0x4782aceda23706af3226837537ab63c1f426fafd'
  is: contract
  bytes: 20141
  says: 0x4782aceda23706af3226837537ab63c1f426fafd holds other code of 20,141 bytes
  for:
  - notes
- id: c4782-owner
  call: '0x4782aceda23706af3226837537ab63c1f426fafd'
  fn: owner()(address)
  is: '0x6759a93330364a4fbb7f3c4c67874360881c1b0f'
  says: 0x4782aceda23706af3226837537ab63c1f426fafd has the same owner
  for:
  - notes
- id: src-swap
  source: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  file: contracts/oracleToken.sol
  line: 206
  has: function swapExactTokensForTokens(
  says: buys and sells go through swapExactTokensForTokens
  for:
  - what
- id: src-buypath
  source: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  file: contracts/oracleToken.sol
  line: 220
  has: if (path[0] == address(usdc) && path[1] == address(this)) {
  says: the USDC to ORT path is a buy
  for:
  - what
- id: src-buyer
  source: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  file: contracts/oracleToken.sol
  line: 223
  has: require(trade.buyer == msg.sender, "Not buyer");
  says: a buy must be sent by the buyer the quote names
  for:
  - notes
- id: src-sig-buy
  source: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  file: contracts/oracleToken.sol
  line: 237
  has: require(ECDSA.recover(digest, signature) == authorizedSigner, "Invalid signature");
  says: a buy requires a quote whose ECDSA recovery equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: src-buy-vault
  source: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  file: contracts/oracleToken.sol
  line: 320
  has: vault.depositToVault(address(this), netUsdc);
  says: the signed-price buy deposits the buyer's USDC into the vault
  for:
  - notes
- id: src-sellpath
  source: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  file: contracts/oracleToken.sol
  line: 331
  has: else if (path[0] == address(this) && path[1] == address(usdc)) {
  says: the ORT to USDC path is a sell
  for:
  - what
- id: src-seller
  source: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  file: contracts/oracleToken.sol
  line: 334
  has: require(trade.seller == msg.sender, "Not seller");
  says: a sell must be sent by the seller the quote names
  for:
  - notes
- id: src-sig-sell
  source: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  file: contracts/oracleToken.sol
  line: 349
  has: require(ECDSA.recover(digest, signature) == authorizedSigner, "Invalid signature");
  says: a sell requires a quote whose ECDSA recovery equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: src-sell-vault
  source: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  file: contracts/oracleToken.sol
  line: 417
  has: vault.withdrawToUser(msg.sender, usdcOut);
  says: the signed-price sell pays the seller from the vault
  for:
  - notes
- id: src-set
  source: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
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
- id: src-faucet
  source: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  file: contracts/oracleToken.sol
  lines:
  - 433
  - 435
  has: _mint(msg.sender, 1_000_000 * TOKEN_SCALE);
  says: the owner's faucet mints ORT to the owner itself
  for:
  - notes
- id: src-owner
  source: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 63
  - 67
  has: revert OwnableUnauthorizedAccount(_msgSender());
  says: onlyOwner reverts for any caller other than the owner
  for:
  - evidence-2
  - justification
- id: src-zero
  source: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 151
  has: if (signer == address(0)) {
  says: a zero recovery is marked InvalidSignature
  for:
  - what
- id: src-zero-revert
  source: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: and the library reverts with ECDSAInvalidSignature()
  for:
  - what
- id: usdc-res
  call: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  fn: usdcReserveVirtual()(uint256)
  is: '0'
  says: the virtual USDC reserve of the AMM is 0 at the block
  for:
  - what
- id: ort-res
  call: '0x52c2c29af849213d1d5f2a0143d5810bc38d39f5'
  fn: ortReserveVirtual()(uint256)
  is: '0'
  says: the virtual ORT reserve of the AMM is 0 at the block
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
- who: r-52c2c29a, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ORT OracleToken build 0x52c2 (ORT25, added in review): buys and sells need a quote ECDSA-signed
    by the stored signer, the owner 0x6759 (EIP-7702-delegated), who can setAuthorizedSigner. Dormant: no ORT outstanding,
    no USDC in the token or the vault, AMM reserves 0; the vault still authorizes it, so the owner restarts it by
    signing quotes (simulated). INFORMATIONAL PQ-17, liveness. The refuter objected that the card read as a working
    product; the author reworded it as dormant with checks, and the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks establish ECDSA-only quotes, owner-controlled signer rotation, and dormant but restartable trading; no duplicate is listed."
  claims: "7e27fe4f49f569015d41f4417c611b6326cd49e0c768662ffdbeb4b2e89b7388"
related: []
---

## What happens

This ORT token is idle: no ORT outstanding, no USDC in it or its vault, no AMM reserves. Trades need quotes the owner signs with ECDSA, so the owner can restart it; the vault still authorizes it. If that account takes real code, quotes fail until a new signer is set; EIP-7702 delegation still works.

## Evidence

- [swapExactTokensForTokens](https://etherscan.io/address/0x52c2c29af849213d1d5f2a0143d5810bc38d39f5#code) requires each quote's ECDSA recovery to equal the stored signer, with no ERC-1271 call.
- [setAuthorizedSigner](https://etherscan.io/address/0x52c2c29af849213d1d5f2a0143d5810bc38d39f5#code) lets only the owner replace the signer.
- [The vault authorized this token](https://etherscan.io/tx/0x1b43158cda47522c3472ae7dc2d0b37a80fa6a2a2ecb1466753f04682925bff0) and still does, so a signed quote restarts trading.

## Reviewer notes

### Mechanism

swapExactTokensForTokens (lines 206-431) takes the USDC-to-ORT path as a buy (line 220) and ORT-to-USDC as a sell (line 331). Each decodes a Trade or SellTrade quote and a signature, requires the sender to be the quote's buyer or seller (lines 223, 334), hashes the quote under EIP-712 (domain OracleToken, version 1, this address) and requires the OpenZeppelin ECDSA recovery to equal authorizedSigner, else Invalid signature (lines 237, 349). A signed buy deposits the USDC into the vault 0x6679877cc011a8a1b8dd8af6a23fb210c3dc269b (line 320); a signed sell pays from it (line 417). At the block the token is idle: total supply 0, no USDC in the token or the vault, and both virtual AMM reserves 0, so quotes marked for AMM pricing revert. The vault still authorizes this token, so the owner restarts trading by signing quotes. Simulations at the block: a 1 USDC buy quote signed by a test key, with slot 9 set to that key and USDC given to the buyer, goes through and mints 0.995 ORT; the same quote against the stored signer reverts with Invalid signature; a signature that recovers to zero, what EIP-8151 returns for a signer with real code, reverts with ECDSAInvalidSignature(). The stored signer is the owner 0x6759a93330364a4fbb7f3c4c67874360881c1b0f, which holds an EIP-7702 delegation; setAuthorizedSigner (lines 132-136, onlyOwner) writes a new signer to slot 9.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: neither isValidSignature selector is in the code.
- Ruled out: a direct call for the same act: a trade must be sent by the buyer or seller the quote names (lines 223, 334); faucet is owner-only and mints to the owner (lines 433-435), no user trade.
- Ruled out: a path closed for good: the token is idle at the block, but the vault still authorizes it and a simulated signed buy goes through, so the owner, who is the signer, restarts it by signing quotes; it is dormant.
- Ruled out: breaks by itself: the code calls the ecrecover precompile with all remaining gas; no fixed gas amount.
- Ruled out: a retired copy: the vault also authorizes 0xff23afd044a967f83868ef4042d1affafde59be8 and 0x4573e51337145e983b3e56987584ef56d60d7dde (ORT25 builds of the same size, owner, signer and vault, no ORT outstanding) and two contracts of other code by the same owner, 0xae5b3cb3e3c664be504362c3c80c4acf0a40f873 and 0x4782aceda23706af3226837537ab63c1f426fafd; this token is still authorized and live, so it keeps its own card. Those are rows of their own.
- Ruled out: value: no ORT outstanding; this token holds no ETH and no USDC and the vault holds no USDC; other tokens were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
