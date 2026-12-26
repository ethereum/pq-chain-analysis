---
id: contract-592655ca-7702-own-key-only
format: 2
title: Batch-call account stops working if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x592655ca2a0fcd8e107151f787766636a638cf81"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x592655ca2a0fcd8e107151f787766636a638cf81#code
  proxy_of:
  copies: 3
  family: '0x2b8a749fa4ef6c7a83a29a5f7a25551bbb9d8f66b78a0902359531085536cf6a'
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
  code: '0x592655ca2a0fcd8e107151f787766636a638cf81'
  is: delegation
  target: '0x0c51db40b16691319e027ae7e1fb71a8d4f2b8ba'
  says: 'the account''s code is an EIP-7702 delegation to this logic'
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0x592655ca2a0fcd8e107151f787766636a638cf81'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x592655ca2a0fcd8e107151f787766636a638cf81'
  is: '0'
  says: 'the account holds no ETH'
  for:
  - evidence-3
- id: entry
  selector: '0x0c51db40b16691319e027ae7e1fb71a8d4f2b8ba'
  fn: execute((address,uint256,bytes)[],uint256,uint256,bytes)
  says: 'the code dispatches the signed execute'
  for:
  - what
- id: own
  bytecode: '0x0c51db40b16691319e027ae7e1fb71a8d4f2b8ba'
  has: '6001600160a01b038116301461026257'
  says: 'a masked address is compared with ADDRESS and the code goes on at 0x0262 only if equal'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: selfsel
  selector: '0x0c51db40b16691319e027ae7e1fb71a8d4f2b8ba'
  fn: executeSelf((address,uint256,bytes)[])
  says: 'the code dispatches executeSelf'
  for:
  - evidence-2
- id: self
  bytecode: '0x0c51db40b16691319e027ae7e1fb71a8d4f2b8ba'
  has: '5b33301461016657'
  says: 'CALLER is compared with ADDRESS and the code goes on at 0x0166 only if equal'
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
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs a signature recovering ADDRESS (the account) or CALLER == ADDRESS; checks ok at 26650000"
  claims: "e8458dca2c13b0a77ed8df018ccc0a85404fb71c0d63f5ad8f74d2f653cb3fbf"
related: []
---

## What happens

This account runs unverified batch logic through an EIP-7702 delegation, which keeps working. A signed batch needs a signature recovering the account itself; an unsigned batch needs its own call. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [logic's code](https://etherscan.io/address/0x0c51db40b16691319e027ae7e1fb71a8d4f2b8ba#code) compares the recovered signer of a batch with the account's own address.
- Its [unsigned batch](https://etherscan.io/address/0x0c51db40b16691319e027ae7e1fb71a8d4f2b8ba#code) runs only when the account calls itself.
- The [account](https://etherscan.io/address/0x592655ca2a0fcd8e107151f787766636a638cf81) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to logic 0x0c51db40b16691319e027ae7e1fb71a8d4f2b8ba (unverified). execute(calls, nonce, deadline, signature) (0x74b506ec) recovers the signer and requires address(this) == signer (pc 0x237-0x23e, else revert 0x13a5cdbf); executeSelf (0x114cbac9) requires CALLER == ADDRESS (pc 0x147-0x14d). implementation() (0x5c60da1b) is a view of a constant. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act through this logic. 3 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x0c51db40b16691319e027ae7e1fb71a8d4f2b8ba)
- the delegate 0x0c51db40b16691319e027ae7e1fb71a8d4f2b8ba is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x592655ca2a0fcd8e107151f787766636a638cf81: not verified
- Sourcify/Blockscout/Routescan for 0x0c51db40b16691319e027ae7e1fb71a8d4f2b8ba: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Bytecode read: signer check at pc 0x22f-0x23e; self gate at 0x146-0x14d.
- Ruled out: another key: implementation() is a constant view and no signer is stored.
- Copies: 3 accounts delegate to 0x0c51db40b16691319e027ae7e1fb71a8d4f2b8ba at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs a signature recovering ADDRESS (the account) or CALLER == ADDRESS. The nonce is written before the check and reverted with it. As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
- 2026-12-24: copies stay 3, every account on the delegate at block 26,650,000 (#3670).
