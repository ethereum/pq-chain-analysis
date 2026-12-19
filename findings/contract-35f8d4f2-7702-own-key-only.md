---
id: contract-35f8d4f2-7702-own-key-only
format: 2
title: Batch-signing account can no longer act if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x35f8d4f28ba4bdcfc5d5ff47135f35315fcd5dad"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x35f8d4f28ba4bdcfc5d5ff47135f35315fcd5dad#code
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
  code: '0x35f8d4f28ba4bdcfc5d5ff47135f35315fcd5dad'
  is: delegation
  target: '0x87797a5f6dccc5fe87ea3f0da2f7c83c3e881024'
  says: the account's code is an EIP-7702 delegation to an unverified batch executor
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0x35f8d4f28ba4bdcfc5d5ff47135f35315fcd5dad'
  is: 2
  says: 'the account''s transaction nonce is 2: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x35f8d4f28ba4bdcfc5d5ff47135f35315fcd5dad'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: own
  bytecode: '0x87797a5f6dccc5fe87ea3f0da2f7c83c3e881024'
  has: '6001600160a01b038116301461037757604051638baa579f60e01b'
  says: 'the code compares an address with ADDRESS (the account) and otherwise prepares the error 0x8baa579f'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  bytecode: '0x87797a5f6dccc5fe87ea3f0da2f7c83c3e881024'
  has: '3330146102205760405162461bcd'
  says: 'the code compares CALLER with ADDRESS and otherwise reverts with a reason'
  for:
  - action
  - evidence-2
  - what
- id: sel
  selector: '0x87797a5f6dccc5fe87ea3f0da2f7c83c3e881024'
  fn: execute((address,uint256,bytes)[],uint256,uint256,bytes)
  says: 'the code has the selector of the signed execute'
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
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs a signature recovering ADDRESS (the account) or CALLER == ADDRESS; checks ok at 26650000"
  claims: "7c01d20c53d328cc47c32dbf9b06baaeac900501abae2ff4d591bac29fdde56f"
related: []
---

## What happens

This account runs an unverified batch executor through an EIP-7702 delegation, which keeps working. A signed batch runs only when the signature recovers the account itself. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [delegate's unverified code](https://etherscan.io/address/0x87797a5f6dccc5fe87ea3f0da2f7c83c3e881024#code) compares the recovered signer with the account's own address, else reverts with 0x8baa579f.
- The [same code](https://etherscan.io/address/0x87797a5f6dccc5fe87ea3f0da2f7c83c3e881024#code) lets its unsigned entry run only when the account calls itself.
- The [account](https://etherscan.io/address/0x35f8d4f28ba4bdcfc5d5ff47135f35315fcd5dad) delegates to this logic, has nonce 2 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x87797a5f6dccc5fe87ea3f0da2f7c83c3e881024 (bytecode only, 4,232 bytes). Read from a disassembly: the signed entries execute((address,uint256,bytes)[],uint256,uint256,bytes) (0x74b506ec) and 0x1611d14c recover a signer (STATICCALL at pc 0x75d) and require it to EQ ADDRESS (pc 0x359), else error 0x8baa579f; the nonce is bumped by SSTORE. 0x6d92c2ca requires msg.sender == address(this) (pc 0x1e6). No stored key, owner or ERC-1271 path was found. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending, so it could no longer act through this logic. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x87797a5f6dccc5fe87ea3f0da2f7c83c3e881024)
- the delegate 0x87797a5f6dccc5fe87ea3f0da2f7c83c3e881024 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x35f8d4f28ba4bdcfc5d5ff47135f35315fcd5dad: not verified
- Sourcify/Blockscout/Routescan for 0x87797a5f6dccc5fe87ea3f0da2f7c83c3e881024: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- The delegate's source is not verified on Etherscan either; judged from a disassembly of its runtime code.
- Ruled out: another key, owner or module: the only recovered address is compared with ADDRESS.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs a signature recovering ADDRESS (the account) or CALLER == ADDRESS. As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
