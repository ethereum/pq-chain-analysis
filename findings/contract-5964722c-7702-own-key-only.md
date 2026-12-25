---
id: contract-5964722c-7702-own-key-only
format: 2
title: This account's signatures stop counting if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the account's key holder gives it real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: "0x5964722c788ed04562d0ebbe7f0f6fdc81feadb0"
  name:
  project:
  label:
  code: decompiled
  code_url: code/7c2b5b9fdddbc445cecfbfce3931056dd4bba8a0c23927922a0ad8e454dcbe72.sol
  proxy_of:
  copies: 8
  family: '0x0b2f097dd40aac072a745ce5e47a097dd342c4b09e191cb1b04576598f45746a'
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to logic that accepts another key, before giving this account real
  code.
evidence_level: bytecode
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a193-6f86-74a7-8cba-0f49b60d53d0, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A real signed call sent by another account passes, and with a signature that recovers another address it reverts with Unauthorized; no other signer or ERC-1271 path in the delegate."
  claims: "c6e729873312bdb008db0da4d8126613dbc5229474a69db6e222b11e6a08e29c"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (1 to 8) and family changed: every account on the delegate at the card's block by XATU's code changes, each read on the node; the note naming the old count follows it."
  claims: "8cc75d96e7fa557699cbce93ebb9ad51d77b4ff9490aac1bc1d353d394de1ff2"
related: []
checks:
- id: deleg
  code: '0x5964722c788ed04562d0ebbe7f0f6fdc81feadb0'
  is: delegation
  target: '0x995e4c5239afc2883f7bef7c338aa18eef0cee3e'
  says: the account's code is an EIP-7702 delegation to 0x995e…ee3e
  for:
  - what
  - justification
  - action
  - evidence-2
- id: recover
  bytecode: '0x995e4c5239afc2883f7bef7c338aa18eef0cee3e'
  has: 60019060a0016020604051602081039080840390855afa
  says: the delegate code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - what
  - evidence-1
  - justification
- id: self-compare-1
  bytecode: '0x995e4c5239afc2883f7bef7c338aa18eef0cee3e'
  has: 5b5f610b368989898989611523565b9050306001600160a01b0316610b818286868080601f0160208091040260200160405190810160405280939291908181526020018383808284375f9201919091525061161e92505050565b6001600160a01b031614610ba7576040516282b42960e81b815260040160405180910390fd
  says: the first signed call reverts with Unauthorized (0x82b42900) unless the recovered signer equals ADDRESS
  for:
  - what
  - evidence-1
  - justification
  - action
- id: self-compare-2
  bytecode: '0x995e4c5239afc2883f7bef7c338aa18eef0cee3e'
  has: 5b5f610cec8a8a8a8a8a8a611646565b9050306001600160a01b0316610d378286868080601f0160208091040260200160405190810160405280939291908181526020018383808284375f9201919091525061161e92505050565b6001600160a01b031614610d5d576040516282b42960e81b815260040160405180910390fd
  says: the second signed call does the same, it reverts with Unauthorized unless the recovered address equals ADDRESS
  for:
  - what
  - evidence-1
  - justification
  - action
- id: self-caller
  bytecode: '0x995e4c5239afc2883f7bef7c338aa18eef0cee3e'
  has: 5b5f3330148061043e57507f00000000000000000000000000000000000000000000000000000000000000006001600160a01b03161580159061043e5750336001600160a01b037f000000000000000000000000000000000000000000000000000000000000000016145b90508061045d576040516282b42960e81b815260040160405180910390fd
  says: the unsigned calls accept the account itself as caller, or a fixed authorised caller that is the zero address in this code
  for:
  - what
  - notes
- id: no-authorised-caller
  call: '0x5964722c788ed04562d0ebbe7f0f6fdc81feadb0'
  fn: AUTHORIZED_CALLER()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the account's logic names no authorised caller
  for:
  - what
  - notes
- id: no-deposit-wallet
  call: '0x5964722c788ed04562d0ebbe7f0f6fdc81feadb0'
  fn: CORE_DEPOSIT_WALLET()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the wallet that sweep would accept is the zero address
  for:
  - notes
- id: sweep-closed
  call: '0x5964722c788ed04562d0ebbe7f0f6fdc81feadb0'
  fn: sweep(address,address,uint256)()
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  from: '0x5964722c788ed04562d0ebbe7f0f6fdc81feadb0'
  reverts_with: '0x82b42900'
  says: sweep refuses even the account itself, because the wallet it would accept is the zero address
  for:
  - notes
- id: nonce
  nonce: '0x5964722c788ed04562d0ebbe7f0f6fdc81feadb0'
  is: 4
  says: the account's transaction nonce is 4
  for:
  - evidence-2
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5964722c788ed04562d0ebbe7f0f6fdc81feadb0'
  is: 210482524645324
  says: the account holds 0.00021 ETH
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
- id: signed-call
  call: '0x5964722c788ed04562d0ebbe7f0f6fdc81feadb0'
  data: '0x653ce021000000000000000000000000000000000000000000000000000952839be400000000000000000000000000000005ea683517b3a4463bfd798c9850ad2d58679500000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003c000000000000000000000000000000000000000000000000000000000000002e4bb66eb410000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000952839be400000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000003c8f530000000000000000000000005964722c788ed04562d0ebbe7f0f6fdc81feadb0000000000000000000000000000000000000000000000000000000006b1335720000000000000000000000000000000000000000000000000000000000000240000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000260000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000004444c5dc75cb358380d2e3de08a900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000001f4000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041c3483618eec0272bc2f7b022872c848adb6fa8bb96f029f410a66c5f39ad561e5e0c4c47a2e8acf4e245b2815ba5d84cc3749767fb0d4c1778af6337d648a1831c00000000000000000000000000000000000000000000000000000000000000'
  at: 26559439
  from: '0xfc3dd483d9a7c575622a8d5372b6c807a2a326a2'
  is: 0x
  says: one block before it was mined, a real signed call sent by another account passes
  for:
  - what
  - evidence-1
  - notes
- id: other-signer
  call: '0x5964722c788ed04562d0ebbe7f0f6fdc81feadb0'
  data: '0x653ce021000000000000000000000000000000000000000000000000000952839be400000000000000000000000000000005ea683517b3a4463bfd798c9850ad2d58679500000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003c000000000000000000000000000000000000000000000000000000000000002e4bb66eb410000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000952839be400000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000003c8f530000000000000000000000005964722c788ed04562d0ebbe7f0f6fdc81feadb0000000000000000000000000000000000000000000000000000000006b1335720000000000000000000000000000000000000000000000000000000000000240000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000260000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000004444c5dc75cb358380d2e3de08a900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000001f4000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041c34a3618eec0272bc2f7b022872c848adb6fa8bb96f029f410a66c5f39ad561e5e0c4c47a2e8acf4e245b2815ba5d84cc3749767fb0d4c1778af6337d648a1831c00000000000000000000000000000000000000000000000000000000000000'
  at: 26559439
  from: '0xfc3dd483d9a7c575622a8d5372b6c807a2a326a2'
  reverts_with: '0x82b42900'
  says: with one signature byte changed, so that another address is recovered, it reverts with Unauthorized
  for:
  - what
  - evidence-1
  - justification
  - notes
---

## What happens

This account delegates to logic that runs a signed call from whoever submits it, but only when the signature recovers to the account itself; other calls need the account as caller. As an EIP-7702 delegation this works; if the account takes this logic as real code, its signatures stop counting.

## Evidence

- The [delegate code](https://etherscan.io/address/0x995e4c5239afc2883f7bef7c338aa18eef0cee3e#code) reverts both signed calls unless the recovered address equals the account's own address.
- The [account](https://etherscan.io/address/0x5964722c788ed04562d0ebbe7f0f6fdc81feadb0) delegates to this logic, has nonce 4 and holds 0.00021 ETH.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to unverified logic with two signed entry points. Each checks a nonce kept in a fixed slot, hashes the request, recovers the signer through the ecrecover precompile (address 1, all remaining gas) and reverts with Unauthorized (0x82b42900) unless the recovered address equals ADDRESS; then it bumps the nonce and makes the requested call from the account. The unsigned entry points (a batch execute and a relay of an attested message) accept only the account itself as caller, or a fixed authorised caller that is the zero address in this code; sweep accepts only a fixed wallet that is also zero, so it always reverts. No storage slot holds a signer and there is no ERC-1271 path. Under EIP-8151 a recovery of an address with real code returns nothing, and an account with real code cannot send transactions (EIP-3607), so as real code nothing could authorise this logic. The vouch of the amended text needs the account's own code to write it, and this logic never does.

### Checks

- At block 26,680,000: the account's code is an EIP-7702 delegation to 0x995e4c5239afc2883f7bef7c338aa18eef0cee3e (runtime code hash 0x7c2b5b9fdddbc445cecfbfce3931056dd4bba8a0c23927922a0ad8e454dcbe72); neither has verified source on Sourcify or Routescan.
- The delegate was decompiled and every external call was explored from the dispatcher: the ecrecover precompile is reached at one place, from the two signed entry points, and both compare its result with ADDRESS. The other calls go to token, attestation and call targets; there is no DELEGATECALL.
- AUTHORIZED_CALLER() and CORE_DEPOSIT_WALLET() answer the zero address; sweep reverts with Unauthorized from the account itself.
- The account has nonce 4 and holds 0.00021 ETH and 5 HYPER, which has no price source here; the priced value is $0.
- Two real signed calls (blocks 26,559,440 and 26,559,441) were sent by another account, 0xfc3dd483, and carried this account's own signature.

### History

- 2026-12-23: set aside earlier as the account's own delegate; read again on the census rows of #4709: both signed calls accept only the account's own key; scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: #4797: confirmed by another agent; a real signed call was run again, as signed and with its signature changed.
- 2026-12-24: copies 1 -> 8, every account on the delegate at block 26,680,000 (#3670).
