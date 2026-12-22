---
id: contract-e3195053-7702-own-key-only
format: 2
title: Swap bot account's funds lock if it takes this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; it can keep the delegation or move its
  funds first.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-19
block: 26664000
contract:
  address: '0xe3195053f15aae88bb69c7ece0f4922e3e5a7b27'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xe3195053f15aae88bb69c7ece0f4922e3e5a7b27#code
  proxy_of: null
  copies: 1
  family: '0xac5917460ac5fcb64152123c976b0e36cfc08996851e7a5c2479aec6fb862140'
  upgradeable: null
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Keep the EIP-7702 delegation, or move the funds to an account with another key, before giving this account
  real code.
evidence_level: bytecode
sources:
- who: skylenet:T-01a28e56-8221-7186-acc1-fcc085460fc5, DeepSeek
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature compares the recovery with ADDRESS (ecself); operators only swap into the account (swapto) and only the account adds them (r-selfonly-add); impact liveness; hash equals twin's"
  claims: "9f43a4e8d16a315bd93a17ea8ed60f8caae1b637b5a7cef255ba651533214282"
related:
- contract-e6f87b8e-7702-own-key-only
checks:
- id: sel1271
  bytecode: '0x0fd118f89dc4b685d7bbd5d80da352b8ed385d77'
  has: 631626ba7e146108ee57
  says: the dispatcher routes isValidSignature (0x1626ba7e) to the signature check
  for:
  - evidence-1
  - what
- id: ecself
  bytecode: '0x0fd118f89dc4b685d7bbd5d80da352b8ed385d77'
  has: 602081039080840390855afa158015610a5f573d5f5f3e3d5ffd5b50506040517fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe001519150503073ffffffffffffffffffffffffffffffffffffffff82160361
  says: the precompile is called with all remaining gas and the recovered address is compared with the account's
    own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: opgate
  bytecode: '0x0fd118f89dc4b685d7bbd5d80da352b8ed385d77'
  has: 335f52806020525060405f205461
  says: the swap functions look the caller up in the operator mapping and revert if it is not set
  for:
  - evidence-2
  - what
- id: swapto
  bytecode: '0x0fd118f89dc4b685d7bbd5d80da352b8ed385d77'
  has: 63128acb0860e01b5f5230600452
  says: each swap call to a pool names the account itself as recipient
  for:
  - evidence-2
  - what
- id: cbpay
  bytecode: '0x0fd118f89dc4b685d7bbd5d80da352b8ed385d77'
  has: 5f5f5f5f84415af1
  says: the only ETH the logic sends goes to the block's builder
  for:
  - evidence-2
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
- id: r-selfonly-add
  bytecode: '0x0fd118f89dc4b685d7bbd5d80da352b8ed385d77'
  has: 333014610b7a57
  says: addOperator (0x9870d7fe) requires msg.sender == address(this)
  for:
  - what
  - evidence-2
- id: r-selfonly-rm
  bytecode: '0x0fd118f89dc4b685d7bbd5d80da352b8ed385d77'
  has: 333014610ce257
  says: 'removeOperator requires msg.sender == address(this): as real code nobody can remove an operator'
  for:
  - what
- id: r-guard
  bytecode: '0x0fd118f89dc4b685d7bbd5d80da352b8ed385d77'
  has: 61052e816105296084358561013c56
  says: the swap's only price guard is calldata word 0x84, supplied by the calling operator (output*1e27/word -
    input >= 0)
  for:
  - what
- id: deleg
  code: '0xe3195053f15aae88bb69c7ece0f4922e3e5a7b27'
  is: delegation
  target: '0x0fd118f89dc4b685d7bbd5d80da352b8ed385d77'
  says: the account's code is an EIP-7702 delegation to 0x0fd1…5d77
  for:
  - what
  - justification
  - action
  - evidence-3
- id: dcode
  code: '0x0fd118f89dc4b685d7bbd5d80da352b8ed385d77'
  is: contract
  bytes: 3667
  says: the delegate holds 3,667 bytes of runtime code
  for:
  - notes
- id: hash
  call: '0x000000000000000000000000000000000000c0de'
  fn: codehash(address)(bytes32)
  args:
  - '0x0fd118f89dc4b685d7bbd5d80da352b8ed385d77'
  override:
    '0x000000000000000000000000000000000000c0de':
      code: '0x6004353f5f5260205ff3'
  is: '0xa99be9cb3f5f76bc5345908490e10757e392ab0c26abd8fc7ec5bf4d524569b1'
  says: keccak256 of the delegate's runtime code, read by EXTCODEHASH in a probe that the call places at an unused address
  for:
  - notes
  - what
- id: twinhash
  call: '0x000000000000000000000000000000000000c0de'
  fn: codehash(address)(bytes32)
  args:
  - '0x3525f1c4ba12279747fb7f06a2291d406508d1ff'
  override:
    '0x000000000000000000000000000000000000c0de':
      code: '0x6004353f5f5260205ff3'
  is: '0xa99be9cb3f5f76bc5345908490e10757e392ab0c26abd8fc7ec5bf4d524569b1'
  says: the same probe gives the same hash for the delegate of the related card, so both run the same code
  for:
  - notes
  - what
- id: nonce
  nonce: '0xe3195053f15aae88bb69c7ece0f4922e3e5a7b27'
  is: 52
  says: the account's transaction nonce is 52
  for:
  - evidence-3
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe3195053f15aae88bb69c7ece0f4922e3e5a7b27'
  is: 15282789466869
  says: the account holds 0.0000153 ETH
  for:
  - evidence-3
- id: tok-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe3195053f15aae88bb69c7ece0f4922e3e5a7b27'
  is: 6520
  says: the account holds 0.00652 USDC
  for:
  - evidence-3
  - notes
- id: tok-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe3195053f15aae88bb69c7ece0f4922e3e5a7b27'
  is: 4444
  says: the account holds 0.00444 USDT
  for:
  - evidence-3
  - notes
- id: tok-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe3195053f15aae88bb69c7ece0f4922e3e5a7b27'
  is: 2020000003350
  says: the account holds 0.00000202 WETH
  for:
  - evidence-3
  - notes
---

## What happens

It runs swap bot logic through an EIP-7702 delegation, which keeps working. It accepts a signature only if ECDSA recovers itself; operators only swap, at a price floor they set. As real code it cannot sign, send or change operators; only operator swaps then move what it holds.

## Evidence

- The [deployed logic](https://etherscan.io/address/0x0fd118f89dc4b685d7bbd5d80da352b8ed385d77#code) answers isValidSignature only when ECDSA recovers the account's own address.
- Allow-listed [operators](https://etherscan.io/address/0x0fd118f89dc4b685d7bbd5d80da352b8ed385d77#code) only swap into the account through Uniswap V3 pools; only the account itself adds an operator.
- The [account](https://etherscan.io/address/0xe3195053f15aae88bb69c7ece0f4922e3e5a7b27) delegates to this logic, has nonce 52 and holds 0.0000153 ETH, 0.00652 USDC, 0.00444 USDT and 0.00000202 WETH.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to unverified swap bot logic. isValidSignature calls ecrecover with all remaining gas and accepts only the account's own address; the swap functions accept only operators the account itself added, swap through Uniswap V3 pools with the account as recipient, and pay ETH only to the block's builder. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code it cannot sign, send or change operators, and only existing operator swaps can move its funds.

### Checks

- At block 26,664,000: the account's code is an EIP-7702 delegation to 0x0fd118f89dc4b685d7bbd5d80da352b8ed385d77; the delegate's runtime code is 3,667 bytes and its hash equals that of the carded twin delegate 0x3525f1c4ba12279747fb7f06a2291d406508d1ff (checks dcode, hash, twinhash). The account holds 0.0000153 ETH, 0.00652 USDC, 0.00444 USDT and 0.00000202 WETH and has nonce 52.
- The code reading is the carded twin's (contract-e6f87b8e-7702-own-key-only); its checks on the delegate's code are asked at this delegate, and the account's delegation and holdings are read here.

### History

- 2026-12-19: found by the own-key-only class of delegate code on #3659; scaffolded by tools/new_finding.py at block 26664000; the code reading is the carded twin's (contract-e6f87b8e-7702-own-key-only).
- 2026-12-20: confirmed on #3735 by a reader who is not the finder: the delegate's code hash equals the twin delegate's at the block, so the twin card's reading applies; the account's delegation, nonce and holdings were re-read.
