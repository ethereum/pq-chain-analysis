---
id: contract-68b3b003-7702-own-key-only
format: 2
title: Account's own-key-only sweep logic stops working if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x68b3b00338a41cc75849d62280032468565a05f2"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x68b3b00338a41cc75849d62280032468565a05f2#code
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
  code: '0x68b3b00338a41cc75849d62280032468565a05f2'
  is: delegation
  target: '0x28e9ba34c950939df33e354a5e4045495e2f9ea6'
  says: the account's code is an EIP-7702 delegation to unverified sweep logic
  for:
  - evidence-2
  - justification
  - what
- id: nonce
  nonce: '0x68b3b00338a41cc75849d62280032468565a05f2'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x68b3b00338a41cc75849d62280032468565a05f2'
  is: '100000000000000'
  says: the account holds 0.0001 ETH
  for:
  - evidence-2
- id: sel-sweep
  bytecode: '0x28e9ba34c950939df33e354a5e4045495e2f9ea6'
  has: 633fea3c6a14
  says: the dispatcher compares the call's selector with 0x3fea3c6a, the signed sweep
  for:
  - what
- id: own
  bytecode: '0x28e9ba34c950939df33e354a5e4045495e2f9ea6'
  has: 5b90506001600160a01b03811630146102cd57
  says: a recovered address, masked to 20 bytes, is compared (EQ) with ADDRESS; the code continues only when they match
  for:
  - action
  - evidence-1
  - justification
  - what
- id: msg
  bytecode: '0x28e9ba34c950939df33e354a5e4045495e2f9ea6'
  has: 447261696e4578656375746f723a20626164207369676e6174757265
  says: 'the code holds the revert text ''DrainExecutor: bad signature'''
  for:
  - evidence-1
- id: sweep
  bytecode: '0x28e9ba34c950939df33e354a5e4045495e2f9ea6'
  has: 447261696e4578656375746f723a206e6174697665207377656570206661696c
  says: 'the code holds the revert text ''DrainExecutor: native sweep fail'''
  for:
  - what
- id: no-1271
  selector: '0x28e9ba34c950939df33e354a5e4045495e2f9ea6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic offers no ERC-1271 path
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
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs a signature recovering ADDRESS (the account); checks ok at 26650000"
  claims: "35cc8a4c4a8211cde5da0bb91a0a4cbbab2601cc1fd0bb985968bfb00ae312fb"
related: []
---

## What happens

This account delegates to sweep logic that moves its tokens and ETH only on a signature recovering the account itself. A delegation keeps working. As real code its key would recover nothing and it could not send transactions; the account holds almost nothing.

## Evidence

- The [logic](https://etherscan.io/address/0x28e9ba34c950939df33e354a5e4045495e2f9ea6#code) (unverified) compares the recovered signer with the address the code runs at, and reverts with 'bad signature' otherwise.
- The [account](https://etherscan.io/address/0x68b3b00338a41cc75849d62280032468565a05f2) delegates to this logic, has nonce 1 and holds 0.0001 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x28e9ba34 (unverified, 3,297 bytes), whose NAME constant reads DrainOmnibusRescue. The signed sweep 0x3fea3c6a hashes ADDRESS and its arguments under an EIP-712 domain (routine at pc 0x0636), recovers the signer (65-byte signature, low-s check, ecrecover) and requires it to equal ADDRESS (EQ at pc 0x0281), else 'DrainExecutor: bad signature'; it then moves tokens and native ETH ('native sweep fail', 'reserve too large' are its other errors). A view at pc 0x01a2 returns the same comparison (EQ at 0x0208) after a deadline test. The code has no CALLER read and no SSTORE: no owner, stored key or nonce. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x28e9ba34c950939df33e354a5e4045495e2f9ea6)
- the delegate 0x28e9ba34c950939df33e354a5e4045495e2f9ea6 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x68b3b00338a41cc75849d62280032468565a05f2: not verified
- Sourcify/Blockscout/Routescan for 0x28e9ba34c950939df33e354a5e4045495e2f9ea6: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Read: the disassembly and the text constants of the delegate's runtime code at block 26,650,000; selectors: NAME(), domainSeparator(), VERSION(), 0xdcb3422e, 0x3bf65256, 0x3fea3c6a, 0x57bb624b.
- Ruled out: another caller path: the code reads CALLER nowhere and writes no storage.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs a signature recovering ADDRESS (the account). As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
