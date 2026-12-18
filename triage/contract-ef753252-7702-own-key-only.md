---
id: contract-ef753252-7702-own-key-only
format: 2
title: Batch-transfer account can no longer act if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xef7532523ad21d827f434c6cdd09f43faf5cb2a0"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xef7532523ad21d827f434c6cdd09f43faf5cb2a0#code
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
  code: '0xef7532523ad21d827f434c6cdd09f43faf5cb2a0'
  is: delegation
  target: '0xe2595eca4b4aafe226e24505e9755338f82698bc'
  says: the account's code is an EIP-7702 delegation to an unverified batch transfer helper
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xef7532523ad21d827f434c6cdd09f43faf5cb2a0'
  is: 4
  says: 'the account''s transaction nonce is 4: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xef7532523ad21d827f434c6cdd09f43faf5cb2a0'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: own
  bytecode: '0xe2595eca4b4aafe226e24505e9755338f82698bc'
  has: '8073ffffffffffffffffffffffffffffffffffffffff163073ffffffffffffffffffffffffffffffffffffffff16146103ff576040517f08c379a0'
  says: 'the code compares an address with ADDRESS (the account) and otherwise prepares a revert with a reason'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel
  selector: '0xe2595eca4b4aafe226e24505e9755338f82698bc'
  fn: batchTransfer(address[],address[],uint256[],bytes)
  says: 'the code has the selector of batchTransfer'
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
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This account runs an unverified batch transfer helper through an EIP-7702 delegation, which keeps working. A signed batch of transfers runs only when the signature recovers the account itself. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [delegate's unverified code](https://etherscan.io/address/0xe2595eca4b4aafe226e24505e9755338f82698bc#code) reverts a signed batchTransfer unless the recovered signer equals the account's own address.
- The [same code](https://etherscan.io/address/0xe2595eca4b4aafe226e24505e9755338f82698bc#code) has batchTransfer as its only entry that moves funds; the others read balances.
- The [account](https://etherscan.io/address/0xef7532523ad21d827f434c6cdd09f43faf5cb2a0) delegates to this logic, has nonce 4 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0xe2595eca4b4aafe226e24505e9755338f82698bc (bytecode only, 17,433 bytes). Read from a disassembly: batchTransfer(address[],address[],uint256[],bytes) (0x119a66ed) recovers a signer (STATICCALL at pc 0x376) and requires it to EQ ADDRESS (pc 0x3a9-0x3c4), else reverts with a reason; then it makes the token transfers. The other entries read balances and pool data. The code has a single ADDRESS comparison on the signed path and no stored key, owner or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending, so it could no longer act through this logic. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xe2595eca4b4aafe226e24505e9755338f82698bc)
- the delegate 0xe2595eca4b4aafe226e24505e9755338f82698bc is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xef7532523ad21d827f434c6cdd09f43faf5cb2a0: not verified
- Sourcify/Blockscout/Routescan for 0xe2595eca4b4aafe226e24505e9755338f82698bc: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- The delegate's source is not verified on Etherscan either; judged from a disassembly of its runtime code.
- Ruled out: another key, owner or module: the only recovered address is compared with ADDRESS.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
- The read-only entries were not each traced; the classification lists batchTransfer as the only entry that moves funds.
