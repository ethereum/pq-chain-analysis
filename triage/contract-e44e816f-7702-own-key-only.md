---
id: contract-e44e816f-7702-own-key-only
format: 2
title: 'Signed-transfer account''s funds lock if it takes its logic as real code'
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; as an EIP-7702 delegation it keeps working.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xe44e816fb3d8cc9cb5a5c812d0d14890677eaeaa"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe44e816fb3d8cc9cb5a5c812d0d14890677eaeaa#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 14
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.'
evidence_level: bytecode
checks:
- id: deleg
  code: '0xe44e816fb3d8cc9cb5a5c812d0d14890677eaeaa'
  is: delegation
  target: '0x049fef0c603b9b787f085c192f8e70e3537174b4'
  says: 'the account''s code is an EIP-7702 delegation to unverified logic at 0x049fef0c'
  for:
  - what
  - evidence-3
  - justification
- id: nonce
  nonce: '0xe44e816fb3d8cc9cb5a5c812d0d14890677eaeaa'
  is: 80
  says: 'the account''s transaction nonce is 80: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe44e816fb3d8cc9cb5a5c812d0d14890677eaeaa'
  is: '9734140061838508'
  says: the account holds 0.00973 ETH
  for:
  - evidence-3
- id: own
  bytecode: '0x049fef0c603b9b787f085c192f8e70e3537174b4'
  has: 1901519150506001600160a01b03811630146105aa5760405162a624d160e31b815260040160405180910390fd
  says: 'the recovered address, masked to 160 bits, must equal ADDRESS, else the call reverts with custom error 0x05312688'
  for:
  - action
  - evidence-1
  - justification
  - what
  - evidence-2
- id: own2
  bytecode: '0x049fef0c603b9b787f085c192f8e70e3537174b4'
  has: 1901519150506001600160a01b03811630146107f45760405162a624d160e31b815260040160405180910390fd
  says: 'a second site: the masked recovered address must equal ADDRESS, else the call reverts with custom error 0x05312688'
  for:
  - evidence-2
  - what
- id: sel1
  bytecode: '0x049fef0c603b9b787f085c192f8e70e3537174b4'
  has: '63181939621461008357'
  says: the dispatcher routes selector 0x18193962
  for:
  - evidence-2
- id: sel2
  bytecode: '0x049fef0c603b9b787f085c192f8e70e3537174b4'
  has: 635e30efc6146100a257
  says: the dispatcher routes selector 0x5e30efc6
  for:
  - evidence-2
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md'
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: 'https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md'
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This account runs unverified transfer logic through an EIP-7702 delegation, which keeps working. Anyone may submit a transfer, but it runs only with a signature from the account's own key. As real code its key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [account's logic](https://etherscan.io/address/0x049fef0c603b9b787f085c192f8e70e3537174b4#code) runs a signed transfer only when the signature recovers the account itself.
- Both of its [signed functions](https://etherscan.io/address/0x049fef0c603b9b787f085c192f8e70e3537174b4#code) compare the recovered signer with the account's own address and revert otherwise.
- The [account](https://etherscan.io/address/0xe44e816fb3d8cc9cb5a5c812d0d14890677eaeaa) delegates to this logic, has nonce 80 and holds 0.00973 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic at 0x049fef0c603b9b787f085c192f8e70e3537174b4 (4,076 bytes). Two signed functions, 0x18193962 and 0x5e30efc6 (a decompile shows a token transfer in the second), check a deadline against TIMESTAMP and a nonce kept per account in storage, recover a 65-byte signature with precompile 1 (STATICCALL at offsets 0x566 and 0x7b0, all gas), and require the recovered address to equal ADDRESS (offsets 0x58d and 0x7d7), else revert with custom error 0x05312688; then they store the nonce (offsets 0x5bc, 0x806) and transfer. Three batch functions (0x09c9775b, 0x8f548e40, 0xa771d2f5) take no signature of their own and call accounts' signed functions. The code reads CALLER nowhere outside its metadata, and no stored key, owner or module can sign. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it and EIP-3607 would stop it sending, so what it holds would lock. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x049fef0c603b9b787f085c192f8e70e3537174b4)
- the delegate 0x049fef0c603b9b787f085c192f8e70e3537174b4 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xe44e816fb3d8cc9cb5a5c812d0d14890677eaeaa: not verified
- Sourcify/Blockscout/Routescan for 0x049fef0c603b9b787f085c192f8e70e3537174b4: not verified
- value at block 26,650,000: 0.01 ETH + 1 priced token = $14
- Ruled out: another key or owner: both recoveries compare with ADDRESS (offsets 0x58d, 0x7d7), and storage holds only per-account nonces.
- Ruled out: a fixed gas amount for the recovery: both STATICCALLs to precompile 1 forward GAS.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
- What 0x18193962 transfers (ETH or a token) and what the batch functions call were read from a decompile only, not traced.
