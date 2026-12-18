---
id: contract-8e95a6c5-7702-own-key-only
format: 2
title: Signed-USDT-transfer account stops working if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x8e95a6c5b3afd822560b4e3f2d8287a39d3e7f93"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8e95a6c5b3afd822560b4e3f2d8287a39d3e7f93#code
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
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x8e95a6c5b3afd822560b4e3f2d8287a39d3e7f93'
  is: delegation
  target: '0x2ae123e6a8974d9d946574f50c7f19cc3097a310'
  says: the account's code is an EIP-7702 delegation to the logic at 0x2ae123e6
  for:
  - evidence-2
  - justification
  - what
- id: nonce
  nonce: '0x8e95a6c5b3afd822560b4e3f2d8287a39d3e7f93'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8e95a6c5b3afd822560b4e3f2d8287a39d3e7f93'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-2
- id: entry
  bytecode: '0x2ae123e6a8974d9d946574f50c7f19cc3097a310'
  has: 80630a4e7d691461004e57
  says: the dispatch of the logic's signed transfer entry 0x0a4e7d69
  for:
  - evidence-1
  - what
- id: own
  bytecode: '0x2ae123e6a8974d9d946574f50c7f19cc3097a310'
  has: 5b5f610262878787876104fa565b90503073ffffffffffffffffffffffffffffffffffffffff16610286828585610659565b73ffffffffffffffffffffffffffffffffffffffff16146102dc57
  says: ADDRESS compared by EQ with the result of routine 0x0659 on the digest of routine 0x04fa, then a branch on equal
  for:
  - action
  - evidence-1
  - justification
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

This account runs unverified USDT-transfer logic through an EIP-7702 delegation, which keeps working. Anyone may submit a transfer, but it runs only when the signature recovers the account itself. As real code its key would recover nothing and it could not send, so the account could no longer act.

## Evidence

- The [logic's code](https://etherscan.io/address/0x2ae123e6a8974d9d946574f50c7f19cc3097a310#code) sends USDT only when the signature recovers the account itself.
- The [account](https://etherscan.io/address/0x8e95a6c5b3afd822560b4e3f2d8287a39d3e7f93) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0x2ae123e6a8974d9d946574f50c7f19cc3097a310. Its only state-changing entry, 0x0a4e7d69, has no caller check: it builds a digest (routine 0x04fa, also exposed by the view 0x94b7de6d), recovers the signer (routine 0x0659, ecrecover STATICCALL pc 0x7a4) and requires it to equal ADDRESS (pc 0x255-0x2a1), bumps the nonce (SSTORE pc 0x306) and calls USDT to transfer (CALL pc 0x3dc). The other entries are views (nonce, USDT). The code has no CALLER opcode. There is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x2ae123e6a8974d9d946574f50c7f19cc3097a310)
- the delegate 0x2ae123e6a8974d9d946574f50c7f19cc3097a310 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x8e95a6c5b3afd822560b4e3f2d8287a39d3e7f93: not verified
- Sourcify/Blockscout/Routescan for 0x2ae123e6a8974d9d946574f50c7f19cc3097a310: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Etherscan's getsourcecode for the delegate returned no source at 2026-12-18.
- Bytecode read (disassembly of the runtime code at the block): four dispatched selectors (0x0a4e7d69, 0x94b7de6d, nonce, USDT). Each checked byte sequence occurs once in the code.
- Ruled out: another key, owner or module: the only storage is the nonce.
- Ruled out: a fixed gas amount: the ecrecover call forwards GAS.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
