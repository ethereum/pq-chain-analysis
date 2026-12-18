---
id: contract-d97303b6-7702-own-key-only
format: 2
title: Batch-signing account can no longer act if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xd97303b627563aef52adf26878c57534f4079a47"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd97303b627563aef52adf26878c57534f4079a47#code
  proxy_of:
  copies: 1
  family:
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
  code: '0xd97303b627563aef52adf26878c57534f4079a47'
  is: delegation
  target: '0x13c61554d839c15554693878b6b34ef805cd74d9'
  says: the account's code is an EIP-7702 delegation to an unverified batch executor
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xd97303b627563aef52adf26878c57534f4079a47'
  is: 50
  says: 'the account''s transaction nonce is 50: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd97303b627563aef52adf26878c57534f4079a47'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: own
  bytecode: '0x13c61554d839c15554693878b6b34ef805cd74d9'
  has: '3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16146106f0576040517f08c379a0'
  says: 'the code compares ADDRESS (the account) with another address and otherwise prepares a revert with a reason'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  bytecode: '0x13c61554d839c15554693878b6b34ef805cd74d9'
  has: '3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461030857'
  says: 'the code compares ADDRESS with CALLER and branches on it'
  for:
  - action
  - evidence-2
  - what
- id: entry
  bytecode: '0x13c61554d839c15554693878b6b34ef805cd74d9'
  has: '63b0b49641'
  says: 'the code pushes the selector 0xb0b49641, the signed batch entry'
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
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This account runs an unverified batch executor through an EIP-7702 delegation, which keeps working. A batch runs only on a signature recovering the account itself, or when the account calls itself. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [delegate's unverified code](https://etherscan.io/address/0x13c61554d839c15554693878b6b34ef805cd74d9#code) runs a signed batch only when the recovered signer equals the account's own address.
- The [same code](https://etherscan.io/address/0x13c61554d839c15554693878b6b34ef805cd74d9#code) runs its unsigned batch only when the account calls itself.
- The [account](https://etherscan.io/address/0xd97303b627563aef52adf26878c57534f4079a47) delegates to this logic, has nonce 50 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x13c61554d839c15554693878b6b34ef805cd74d9 (bytecode only, 6,241 bytes). Read from a disassembly: the self batch 0x353e6aec requires CALLER == ADDRESS (pc 0x29b-0x2c9); the signed batch 0xb0b49641 recovers a signer (STATICCALL at pc 0xb8e) and requires it to EQ ADDRESS (pc 0x683-0x6b1), with a nonce in slot 1. changeOwner(address), gated by a slot-0 owner, changes only slot 0, which gates nothing else. The fallback and receive send the whole ETH balance to the immutable recipient 0x0afcf7828ea8ba77f8568d8616e708740f41f84c. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending, so it could no longer act through this logic. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x13c61554d839c15554693878b6b34ef805cd74d9)
- the delegate 0x13c61554d839c15554693878b6b34ef805cd74d9 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xd97303b627563aef52adf26878c57534f4079a47: not verified
- Sourcify/Blockscout/Routescan for 0x13c61554d839c15554693878b6b34ef805cd74d9: not verified
- value at block 26,650,000: 0.00 ETH + 1 priced token = $0
- The delegate's source is not verified on Etherscan either; judged from a disassembly of its runtime code.
- Ruled out: another key: the slot-0 owner gates only changeOwner; the signed path compares the recovered address with ADDRESS.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
- That the slot-0 owner gates nothing but changeOwner comes from the classification and was not traced again here.
