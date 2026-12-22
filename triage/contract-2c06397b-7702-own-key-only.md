---
id: contract-2c06397b-7702-own-key-only
format: 2
title: Account's own-key-only token logic stops working if it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-19
block: 26664000
contract:
  address: '0x2c06397b344b15123eb81d4c7219711256248dd8'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x2c06397b344b15123eb81d4c7219711256248dd8#code
  proxy_of: null
  copies: 1
  family: '0xcad0bf4f9cce00fe951635e590561fca6493b56b019becbf2b7a8cfa2f7c0104'
  upgradeable: null
  admin: null
value:
  usd: 36
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
sources:
- who: skylenet:T-01a28e56-8221-7186-acc1-fcc085460fc5, DeepSeek
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-4d6db5c3-7702-own-key-only
checks:
- id: sel-signed
  selector: '0xb5594799e3408aa7d578d067d8518b44c41bc3eb'
  fn: transferToken(address,address,uint256,bytes)
  says: the logic has a signed token transfer
  for:
  - what
- id: sel-batch
  selector: '0xb5594799e3408aa7d578d067d8518b44c41bc3eb'
  fn: batchTransferTokens((address,address,uint256)[],bytes)
  says: the logic has a signed batch token transfer
  for:
  - what
- id: own
  bytecode: '0xb5594799e3408aa7d578d067d8518b44c41bc3eb'
  has: 5b90503073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461057c576040517f08c379a0
  says: ADDRESS is compared (EQ) with a returned address; otherwise the call reverts with an error string
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own-batch
  bytecode: '0xb5594799e3408aa7d578d067d8518b44c41bc3eb'
  has: 5b90503073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610d45576040517f08c379a0
  says: a second such comparison of ADDRESS with a returned address reverts with an error string when it fails
  for:
  - evidence-1
  - what
- id: msg
  bytecode: '0xb5594799e3408aa7d578d067d8518b44c41bc3eb'
  has: 496e76616c6964207369676e6174757265
  says: the code holds the revert text 'Invalid signature'
  for:
  - evidence-1
- id: self
  bytecode: '0xb5594799e3408aa7d578d067d8518b44c41bc3eb'
  has: 5b3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461026357
  says: ADDRESS is compared (EQ) with CALLER, and the code continues only when they match
  for:
  - evidence-2
  - what
- id: no-1271
  selector: '0xb5594799e3408aa7d578d067d8518b44c41bc3eb'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic offers no ERC-1271 path
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
- id: sel-token-u
  selector: '0xb5594799e3408aa7d578d067d8518b44c41bc3eb'
  fn: transferToken(address,address,uint256)
  says: the logic has the unsigned token transfer entry
  for:
  - what
- id: sel-batch-u
  selector: '0xb5594799e3408aa7d578d067d8518b44c41bc3eb'
  fn: batchTransferTokens((address,address,uint256)[])
  says: the logic has the unsigned batch transfer entry
  for:
  - what
- id: sel-verify
  selector: '0xb5594799e3408aa7d578d067d8518b44c41bc3eb'
  fn: verifySignature(address,address,uint256,bytes,address)
  says: the logic has the verifySignature view
  for:
  - notes
- id: sel-verify-batch
  selector: '0xb5594799e3408aa7d578d067d8518b44c41bc3eb'
  fn: verifyBatchSignature((address,address,uint256)[],bytes,address)
  says: the logic has the verifyBatchSignature view
  for:
  - notes
- id: sel-recover
  selector: '0xb5594799e3408aa7d578d067d8518b44c41bc3eb'
  fn: recoverSigner(bytes32,bytes)
  says: the logic has the recoverSigner view
  for:
  - notes
- id: sel-msg
  selector: '0xb5594799e3408aa7d578d067d8518b44c41bc3eb'
  fn: getMessageHash(address,address,uint256)
  says: the logic has the getMessageHash view
  for:
  - notes
- id: sel-batch-msg
  selector: '0xb5594799e3408aa7d578d067d8518b44c41bc3eb'
  fn: getBatchMessageHash((address,address,uint256)[])
  says: the logic has the getBatchMessageHash view
  for:
  - notes
- id: self-token
  bytecode: '0xb5594799e3408aa7d578d067d8518b44c41bc3eb'
  has: 5b3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614610ac457
  says: the unsigned token transfer compares CALLER with ADDRESS, else reverts with a reason
  for:
  - evidence-2
  - what
- id: ecrec
  bytecode: '0xb5594799e3408aa7d578d067d8518b44c41bc3eb'
  has: 6020604051602081039080840390855afa15
  says: the signed paths recover the signer through the ecrecover precompile
  for:
  - evidence-1
  - what
- id: call-token
  bytecode: '0xb5594799e3408aa7d578d067d8518b44c41bc3eb'
  has: 63a9059cbb
  says: the transfer paths call the ERC-20 transfer selector 0xa9059cbb
  for:
  - notes
  - what
- id: call-sites
  bytecode: '0xb5594799e3408aa7d578d067d8518b44c41bc3eb'
  has: 6020604051808303815f875af115
  says: the transfer paths CALL the token and require success (pc 0x02f2, 0x060b, 0x0b0c, 0x0d8d)
  for:
  - notes
  - what
- id: deleg
  code: '0x2c06397b344b15123eb81d4c7219711256248dd8'
  is: delegation
  target: '0xb5594799e3408aa7d578d067d8518b44c41bc3eb'
  says: the account's code is an EIP-7702 delegation to 0xb559…c3eb
  for:
  - what
  - justification
  - action
  - evidence-3
  - whose
- id: nonce
  nonce: '0x2c06397b344b15123eb81d4c7219711256248dd8'
  is: 1297
  says: the account's transaction nonce is 1297
  for:
  - evidence-3
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2c06397b344b15123eb81d4c7219711256248dd8'
  is: 4790918760271886
  says: the account holds 0.00479 ETH
  for:
  - evidence-3
- id: tok-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2c06397b344b15123eb81d4c7219711256248dd8'
  is: 15927554
  says: the account holds 15.93 USDC
  for:
  - evidence-3
  - notes
- id: tok-mkr
  call: '0x9f8f72aa9304c8b593d555f12ef6589cc3a579a2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2c06397b344b15123eb81d4c7219711256248dd8'
  is: 6188060000000000
  says: the account holds 0.00619 MKR
  for:
  - evidence-3
  - notes
- id: tok-aave
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2c06397b344b15123eb81d4c7219711256248dd8'
  is: 48000000000000000
  says: the account holds 0.048 AAVE
  for:
  - evidence-3
  - notes
- id: tok-crv
  call: '0xd533a949740bb3306d119cc777fa900ba034cd52'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2c06397b344b15123eb81d4c7219711256248dd8'
  is: 6435434450000000000
  says: the account holds 6.44 CRV
  for:
  - evidence-3
  - notes
- id: tok-wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2c06397b344b15123eb81d4c7219711256248dd8'
  is: 68
  says: the account holds 0.00000068 WBTC
  for:
  - evidence-3
  - notes
- id: tok-usde
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2c06397b344b15123eb81d4c7219711256248dd8'
  is: 19823156602560288
  says: the account holds 0.0198 USDe
  for:
  - evidence-3
  - notes
- id: tok-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2c06397b344b15123eb81d4c7219711256248dd8'
  is: 815097917043
  says: the account holds 0.000000815 WETH
  for:
  - evidence-3
  - notes
- id: tok-1inch
  call: '0x111111111117dc0aa78b770fa6a738034120c302'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2c06397b344b15123eb81d4c7219711256248dd8'
  is: 568064832420
  says: the account holds 0.000000568 1INCH
  for:
  - evidence-3
  - notes
- id: tok-shib
  call: '0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2c06397b344b15123eb81d4c7219711256248dd8'
  is: 140000000000
  says: the account holds 0.00000014 SHIB
  for:
  - notes
- id: tok-steth
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2c06397b344b15123eb81d4c7219711256248dd8'
  is: 1
  says: the account holds 0.000000000000000001 stETH
  for:
  - notes
---

## What happens

This account delegates to token transfer logic that moves its tokens on a signature only when it recovers the account itself, or when the account calls itself. A delegation keeps working. As real code its key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [logic](https://etherscan.io/address/0xb5594799e3408aa7d578d067d8518b44c41bc3eb#code) (unverified) compares the recovered signer with the address the code runs at, and reverts with 'Invalid signature' otherwise.
- Its [unsigned transfers](https://etherscan.io/address/0xb5594799e3408aa7d578d067d8518b44c41bc3eb#code) run only when the account calls itself.
- The [account](https://etherscan.io/address/0x2c06397b344b15123eb81d4c7219711256248dd8) delegates to this logic, has nonce 1297 and holds 0.00479 ETH, 15.93 USDC, 0.00619 MKR, 0.048 AAVE, 6.44 CRV, 0.00000068 WBTC, 0.0198 USDe, 0.000000815 WETH and 0.000000568 1INCH.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to unverified token transfer logic. transferToken and batchTransferTokens recover the signer through the 0x01 precompile, compare it with ADDRESS, and revert 'Invalid signature' when they differ; their unsigned forms require msg.sender == ADDRESS (else revert 'Invalid authority'). There is no ERC-1271 function. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code neither path can run.

### Checks

- At block 26,664,000: the account's code is an EIP-7702 delegation to 0xb5594799e3408aa7d578d067d8518b44c41bc3eb; the delegate's runtime code is 6,891 bytes and its hash equals the carded twin delegate 0xbea003d136b59c0fd742c54de8bb5419b218b786's code. The account holds 0.00479 ETH, 15.93 USDC, 0.00619 MKR, 0.048 AAVE, 6.44 CRV, 0.00000068 WBTC, 0.0198 USDe, 0.000000815 WETH, 0.000000568 1INCH, 0.00000014 SHIB and 0.000000000000000001 stETH and has nonce 1297.
- Accounts on this delegate: 1. This is the only account on the delegate.
- The code reading is the carded twin's (contract-4d6db5c3-7702-own-key-only); its checks on the delegate's code are asked at this delegate, and the account's delegation and holdings are read here.

### History

- 2026-12-19: found by the own-key-only class of delegate code on #3659; scaffolded by tools/new_finding.py at block 26664000; the code reading is the carded twin's (contract-4d6db5c3-7702-own-key-only).
