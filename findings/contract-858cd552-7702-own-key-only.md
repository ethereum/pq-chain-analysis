---
id: contract-858cd552-7702-own-key-only
format: 2
title: Self-executing account stops working if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x858cd5523bc14ea3a40466cb722cd3e922cb2508"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x858cd5523bc14ea3a40466cb722cd3e922cb2508#code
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
  code: '0x858cd5523bc14ea3a40466cb722cd3e922cb2508'
  is: delegation
  target: '0xf579d5551f4ca50c467035e56f8de3cf1f23a2cd'
  says: the account's code is an EIP-7702 delegation to the logic at 0xf579d555
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0x858cd5523bc14ea3a40466cb722cd3e922cb2508'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x858cd5523bc14ea3a40466cb722cd3e922cb2508'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: entry
  bytecode: '0xf579d5551f4ca50c467035e56f8de3cf1f23a2cd'
  has: 8063d570ea2f1461011c57
  says: the dispatch of the logic's signed batch entry 0xd570ea2f
  for:
  - evidence-1
  - what
- id: own
  bytecode: '0xf579d5551f4ca50c467035e56f8de3cf1f23a2cd'
  has: 5f6102f18286866105d7565b90503073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610358576040517f8baa579f00000000000000000000000000000000000000000000000000000000
  says: the result of routine 0x05d7 compared by EQ with ADDRESS, else revert with error 0x8baa579f
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec
  selector: '0xf579d5551f4ca50c467035e56f8de3cf1f23a2cd'
  fn: execute(address,uint256,bytes)
  says: the logic has execute(target, value, data)
  for:
  - evidence-2
- id: self1
  bytecode: '0xf579d5551f4ca50c467035e56f8de3cf1f23a2cd'
  has: 3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461019d576040517f82b42900
  says: ADDRESS compared by EQ with CALLER, else revert with error 0x82b42900, the gate of one unsigned entry
  for:
  - action
  - evidence-2
  - what
- id: self2
  bytecode: '0xf579d5551f4ca50c467035e56f8de3cf1f23a2cd'
  has: 3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461023b576040517f82b42900
  says: ADDRESS compared by EQ with CALLER, else revert with error 0x82b42900, the gate of the other unsigned entry
  for:
  - action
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
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs a signature recovering ADDRESS (the account) or CALLER == ADDRESS; checks ok at 26650000"
  claims: "631c19f85d41d6c19baa727dbd34887474737fcba4db2538f6bb7d519b3a0d1c"
related: []
---

## What happens

This account runs unverified executor logic through an EIP-7702 delegation, which keeps working. A signed batch needs a signature recovering the account itself; plain calls need its own call. As real code its key would recover nothing and it could not send, so the account could no longer act.

## Evidence

- The [logic's code](https://etherscan.io/address/0xf579d5551f4ca50c467035e56f8de3cf1f23a2cd#code) runs a signed batch only when the signature recovers the account itself.
- Its [execute and executeBatch](https://etherscan.io/address/0xf579d5551f4ca50c467035e56f8de3cf1f23a2cd#code) run only on the account's own call.
- The [account](https://etherscan.io/address/0x858cd5523bc14ea3a40466cb722cd3e922cb2508) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0xf579d5551f4ca50c467035e56f8de3cf1f23a2cd. Its entries are execute (0xb61d27f6) and executeBatch (0x34fcd5be), which revert unless CALLER equals ADDRESS (pc 0x139-0x16b and 0x1d7-0x209), the signed batch 0xd570ea2f, nonces (0x7ecebe00) and digestFor (0x9943fb6d). The signed batch checks the nonce (pc 0x28f-0x295), recovers the signer of the digest (routine 0x05d7, ecrecover STATICCALL pc 0x6bc) and requires it to equal ADDRESS (pc 0x2f4-0x326, error 0x8baa579f), then bumps the nonce (SSTORE pc 0x3a4) and calls. There is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xf579d5551f4ca50c467035e56f8de3cf1f23a2cd)
- the delegate 0xf579d5551f4ca50c467035e56f8de3cf1f23a2cd is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x858cd5523bc14ea3a40466cb722cd3e922cb2508: not verified
- Sourcify/Blockscout/Routescan for 0xf579d5551f4ca50c467035e56f8de3cf1f23a2cd: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Etherscan's getsourcecode for the delegate returned no source at 2026-12-18.
- Bytecode read (disassembly of the runtime code at the block): five dispatched selectors; the CALLER byte at pc 0x129a is past the code's end in the metadata. Each checked byte sequence occurs once in the code.
- Ruled out: another key, owner or module: the only storage is the nonce mapping.
- Ruled out: a fixed gas amount: the ecrecover call forwards GAS.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs a signature recovering ADDRESS (the account) or CALLER == ADDRESS. As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
