---
id: contract-57816cb9-7702-own-key-only
format: 2
title: Signed-execute account stops working if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x57816cb9a073d05a3b61b6401f3e273eb0b5a1ce"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x57816cb9a073d05a3b61b6401f3e273eb0b5a1ce#code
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
  code: '0x57816cb9a073d05a3b61b6401f3e273eb0b5a1ce'
  is: delegation
  target: '0xeff76feb4b6cf3fd6556baa659df553bd5d0d199'
  says: 'the account''s code is an EIP-7702 delegation to this logic'
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0x57816cb9a073d05a3b61b6401f3e273eb0b5a1ce'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x57816cb9a073d05a3b61b6401f3e273eb0b5a1ce'
  is: '0'
  says: 'the account holds no ETH'
  for:
  - evidence-3
- id: entry
  bytecode: '0xeff76feb4b6cf3fd6556baa659df553bd5d0d199'
  has: '637d1c2e78'
  says: 'the code dispatches selector 0x7d1c2e78'
  for:
  - what
- id: own
  bytecode: '0xeff76feb4b6cf3fd6556baa659df553bd5d0d199'
  has: '3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614'
  says: 'ADDRESS and a second value, both masked to 160 bits, are compared for equality'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271
  selector: '0xeff76feb4b6cf3fd6556baa659df553bd5d0d199'
  fn: isValidSignature(bytes32,bytes)
  says: 'the code dispatches isValidSignature'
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
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs a signature recovering ADDRESS (the account); checks ok at 26650000"
  claims: "8f1d4a2d5a008be79a4f0e4e1f0531e6b467893d994733a373880f3497116a97"
related: []
---

## What happens

This account runs unverified signed-execute logic through an EIP-7702 delegation, which keeps working. Its signed execute paths and ERC-1271 answer accept only a signature recovering the account itself. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [logic's code](https://etherscan.io/address/0xeff76feb4b6cf3fd6556baa659df553bd5d0d199#code) compares the recovered signer with the account's own address on each signed path.
- Its [ERC-1271 answer](https://etherscan.io/address/0xeff76feb4b6cf3fd6556baa659df553bd5d0d199#code) returns the magic value only for the same comparison.
- The [account](https://etherscan.io/address/0x57816cb9a073d05a3b61b6401f3e273eb0b5a1ce) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to logic 0xeff76feb4b6cf3fd6556baa659df553bd5d0d199 (unverified). The signed entries 0x7d1c2e78 and 0x80bb1d48 and isValidSignature recover a signer and compare it, masked, with ADDRESS (pc 0x1fa, 0x2fd, 0x4a7). isValidSignature returns 0x1626ba7e only when equal. The code has no SLOAD. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act through this logic. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xeff76feb4b6cf3fd6556baa659df553bd5d0d199)
- the delegate 0xeff76feb4b6cf3fd6556baa659df553bd5d0d199 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x57816cb9a073d05a3b61b6401f3e273eb0b5a1ce: not verified
- Sourcify/Blockscout/Routescan for 0xeff76feb4b6cf3fd6556baa659df553bd5d0d199: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Bytecode read: the ADDRESS comparison appears three times (pc 0x1fa, 0x2fd, 0x4a7); the first returns 0x1626ba7e when equal.
- Ruled out: another key: the code reads no storage.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs a signature recovering ADDRESS (the account). As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
