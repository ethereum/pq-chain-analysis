---
id: contract-f837e11a-7702-own-key-only
format: 2
title: Batch-call account stops working if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xf837e11ad1834a606f526074b5e0d6bca38c165a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf837e11ad1834a606f526074b5e0d6bca38c165a#code
  proxy_of:
  copies: 2
  family: '0xb6b6c5f4e846d0db045da3869e0d7d41217b130c1a5753b2208898001cb85646'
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
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xf837e11ad1834a606f526074b5e0d6bca38c165a'
  is: delegation
  target: '0x2287bebc41fd56b30ea0cfc278b91de503015148'
  says: 'the account''s code is an EIP-7702 delegation to this logic'
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xf837e11ad1834a606f526074b5e0d6bca38c165a'
  is: 119
  says: 'the account''s transaction nonce is 119: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf837e11ad1834a606f526074b5e0d6bca38c165a'
  is: '0'
  says: 'the account holds no ETH'
  for:
  - evidence-3
- id: entry
  bytecode: '0x2287bebc41fd56b30ea0cfc278b91de503015148'
  has: '63b0b49641'
  says: 'the code dispatches selector 0xb0b49641'
  for:
  - what
- id: own
  bytecode: '0x2287bebc41fd56b30ea0cfc278b91de503015148'
  has: '3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614'
  says: 'ADDRESS and a second value, both masked to 160 bits, are compared for equality'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  bytecode: '0x2287bebc41fd56b30ea0cfc278b91de503015148'
  has: '3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614'
  says: 'ADDRESS and CALLER, both masked, are compared for equality'
  for:
  - action
  - evidence-2
  - what
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md'
  says: 'ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers'
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: 'https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md'
  says: 'an account with real code cannot send transactions'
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

This account runs unverified batch logic through an EIP-7702 delegation, which keeps working. A signed batch needs a signature recovering the account itself; an unsigned batch needs its own call. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [logic's code](https://etherscan.io/address/0x2287bebc41fd56b30ea0cfc278b91de503015148#code) compares the recovered signer of a batch with the account's own address.
- Its [unsigned batch](https://etherscan.io/address/0x2287bebc41fd56b30ea0cfc278b91de503015148#code) runs only when the account calls itself.
- The [account](https://etherscan.io/address/0xf837e11ad1834a606f526074b5e0d6bca38c165a) delegates to this logic, has nonce 119 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to logic 0x2287bebc41fd56b30ea0cfc278b91de503015148 (unverified). The signed batch (0xb0b49641) compares the recovered signer with ADDRESS (pc 0x683, else "Invalid signature"); 0x353e6aec requires CALLER == ADDRESS (pc 0x29b, "Invalid authority"). A stored owner (changeOwner 0xa6f9dae1, getOwner 0x893d20e8) gates only changeOwner. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act through this logic. 2 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x2287bebc41fd56b30ea0cfc278b91de503015148)
- the delegate 0x2287bebc41fd56b30ea0cfc278b91de503015148 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xf837e11ad1834a606f526074b5e0d6bca38c165a: not verified
- Sourcify/Blockscout/Routescan for 0x2287bebc41fd56b30ea0cfc278b91de503015148: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Bytecode read: signer check at pc 0x683-0x6b1; self gate at 0x29b-0x2c9.
- Ruled out: the stored owner as a signer: per the bytecode reading it gates only changeOwner.
- Copies: 2 accounts delegate to 0x2287bebc41fd56b30ea0cfc278b91de503015148 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
- The delegate's code is unverified; the reading rests on its bytecode, not on source.
- The stored owner and the recipient (0x66d003ac) were traced only by the classification reading; no check backs that the owner gates nothing else.
