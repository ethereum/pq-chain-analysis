---
id: contract-e44e816f-7702-own-key-only
format: 2
title: 'Signed-transfer account''s funds lock if it takes its logic as real code'
status: confirmed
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
- id: bal-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe44e816fb3d8cc9cb5a5c812d0d14890677eaeaa'
  is: '1000'
  says: the account holds 0.001 USDT
  for:
  - evidence-3
- id: tok
  bytecode: '0x049fef0c603b9b787f085c192f8e70e3537174b4'
  has: '63a9059cbb60e01b90'
  says: 0x18193962 builds a transfer(address,uint256) call (selector 0xa9059cbb)
  for:
  - evidence-1
  - what
  - notes
- id: ethcall
  bytecode: '0x049fef0c603b9b787f085c192f8e70e3537174b4'
  has: '5b305f908152602081905260408082208b9055516001600160a01b038d16908c908381818185875af1'
  says: 0x5e30efc6 sends ETH in a CALL with value to its target (pc 0x7f4-0x81c)
  for:
  - evidence-2
  - what
  - notes
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28ba2-ef70-759a-9b5e-e504d578ee1a, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the bytecode requires the recovered signer to equal ADDRESS at both signed entries (offsets 0x58d, 0x7d7); 0x18193962 transfers a token and 0x5e30efc6 sends ETH; balances match"
  claims: "95a759a478f5856c52db7956ba89be3c56807a13c6bfd541e4d2b12a45beef52"
related: []
---

## What happens

This account runs unverified transfer logic through an EIP-7702 delegation, which keeps working. Anyone may submit a transfer, but it runs only with a signature from the account's own key. As real code its key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [account's logic](https://etherscan.io/address/0x049fef0c603b9b787f085c192f8e70e3537174b4#code) runs a signed transfer only when the signature recovers the account itself.
- Both of its [signed functions](https://etherscan.io/address/0x049fef0c603b9b787f085c192f8e70e3537174b4#code) compare the recovered signer with the account's own address and revert otherwise.
- The [account](https://etherscan.io/address/0xe44e816fb3d8cc9cb5a5c812d0d14890677eaeaa) delegates to this logic, has nonce 80 and holds 0.00973 ETH and 0.001 USDT.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic at 0x049fef0c603b9b787f085c192f8e70e3537174b4 (4,076 bytes). Two signed functions, 0x18193962 (which transfers a token with transfer(address,uint256), selector 0xa9059cbb) and 0x5e30efc6 (which sends ETH to a target), check a deadline against TIMESTAMP and a nonce kept per account in storage, recover a 65-byte signature with precompile 1 (STATICCALL at offsets 0x566 and 0x7b0, all gas), and require the recovered address to equal ADDRESS (offsets 0x58d and 0x7d7), else revert with custom error 0x05312688; then they store the nonce (offsets 0x5bc, 0x806) and make the transfer call (CALL at pc 0x630 with selector 0xa9059cbb; CALL with value at pc 0x81c). Three batch functions (0x09c9775b, 0x8f548e40, 0xa771d2f5) take no signature of their own and call accounts' signed functions. The code reads CALLER nowhere outside its metadata, and no stored key, owner or module can sign. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it and EIP-3607 would stop it sending, so what it holds would lock. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x049fef0c603b9b787f085c192f8e70e3537174b4)
- the delegate 0x049fef0c603b9b787f085c192f8e70e3537174b4 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xe44e816fb3d8cc9cb5a5c812d0d14890677eaeaa: not verified
- Sourcify/Blockscout/Routescan for 0x049fef0c603b9b787f085c192f8e70e3537174b4: not verified
- value at block 26,650,000: 0.01 ETH + 1 priced token = $14
- Ruled out: another key or owner: both recoveries compare with ADDRESS (offsets 0x58d, 0x7d7), and storage holds only per-account nonces.
- Read: the bytecode at 0x18193962 builds a transfer(address,uint256) call (selector 0xa9059cbb at pc 0x5db, CALL at pc 0x630); 0x5e30efc6 makes a CALL with value at pc 0x81c.
- Ruled out: a fixed gas amount for the recovery: both STATICCALLs to precompile 1 forward GAS.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-19: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; corrections: 0x18193962 transfers a token (transfer, selector 0xa9059cbb) and 0x5e30efc6 sends ETH to a target, both read from the bytecode; balance check now names the priced token it holds.
