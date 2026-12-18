---
id: contract-ccdc45f3-7702-own-key-only
format: 2
title: Sweep-signing account can no longer act if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xccdc45f3f83da87b6aa43a27414e56bbb77f8430"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xccdc45f3f83da87b6aa43a27414e56bbb77f8430#code
  proxy_of:
  copies: 3
  family: '0xa269e72864698406faa623a1840ada5c922347d5936584c40024da46f157e51a'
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
  code: '0xccdc45f3f83da87b6aa43a27414e56bbb77f8430'
  is: delegation
  target: '0x2d7c4472ce9b00093d6ead19bde6b56deb799309'
  says: the account's code is an EIP-7702 delegation to an unverified batch executor with a signed sweep
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xccdc45f3f83da87b6aa43a27414e56bbb77f8430'
  is: 5
  says: 'the account''s transaction nonce is 5: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xccdc45f3f83da87b6aa43a27414e56bbb77f8430'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: own
  bytecode: '0x2d7c4472ce9b00093d6ead19bde6b56deb799309'
  has: '6001600160a01b038116301461031f5760405162461bcd'
  says: 'the code compares an address with ADDRESS (the account) and otherwise reverts with a reason'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sweep
  selector: '0x2d7c4472ce9b00093d6ead19bde6b56deb799309'
  fn: sweep(address,bytes)
  says: 'the code has the selector of sweep(address,bytes)'
  for:
  - evidence-1
  - what
- id: self
  bytecode: '0x2d7c4472ce9b00093d6ead19bde6b56deb799309'
  has: '3330146100d25760405162461bcd'
  says: 'the code compares CALLER with ADDRESS and otherwise reverts with a reason'
  for:
  - action
  - evidence-2
  - what
- id: exec
  selector: '0x2d7c4472ce9b00093d6ead19bde6b56deb799309'
  fn: execute((address,uint256,bytes)[])
  says: 'the code has the selector of execute(calls)'
  for:
  - evidence-2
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
  claims: "c6106a3b3345126fe703a67257c14c4f86566b87c0a4bbf6425a5821f7b5a1a7"
related: []
---

## What happens

This account runs an unverified batch executor through an EIP-7702 delegation, which keeps working. A batch runs only when the account calls itself, and a sweep only on a signature recovering the account. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [delegate's unverified code](https://etherscan.io/address/0x2d7c4472ce9b00093d6ead19bde6b56deb799309#code) runs a signed sweep only when the recovered signer equals the account's own address.
- The [same code](https://etherscan.io/address/0x2d7c4472ce9b00093d6ead19bde6b56deb799309#code) runs execute(calls) only when the account calls itself.
- The [account](https://etherscan.io/address/0xccdc45f3f83da87b6aa43a27414e56bbb77f8430) delegates to this logic, has nonce 5 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x2d7c4472ce9b00093d6ead19bde6b56deb799309 (bytecode only, 2,097 bytes). Read from a disassembly: execute((address,uint256,bytes)[]) requires msg.sender == address(this) (pc 0x8e). sweep(address,bytes) recovers an EIP-191 signer (STATICCALL at pc 0x5c6), requires it to EQ ADDRESS (pc 0x2de), else reverts with "Invalid signature", then bumps the nonce in slot 0 and sends the balance. No stored key, owner or ERC-1271 path was found. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending, so it could no longer act through this logic. 3 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x2d7c4472ce9b00093d6ead19bde6b56deb799309)
- the delegate 0x2d7c4472ce9b00093d6ead19bde6b56deb799309 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xccdc45f3f83da87b6aa43a27414e56bbb77f8430: not verified
- Sourcify/Blockscout/Routescan for 0x2d7c4472ce9b00093d6ead19bde6b56deb799309: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- The delegate's source is not verified on Etherscan either; judged from a disassembly of its runtime code.
- Ruled out: another key, owner or module: the only recovered address is compared with ADDRESS.
- Copies: 3 accounts delegate to 0x2d7c4472ce9b00093d6ead19bde6b56deb799309 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs a signature recovering ADDRESS (the account) or CALLER == ADDRESS. As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
