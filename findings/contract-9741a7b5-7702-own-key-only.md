---
id: contract-9741a7b5-7702-own-key-only
format: 2
title: Batch-call account stops working if it moves to real code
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
  address: "0x9741a7b5cc24be22c01e0a0682c0a6142e0f7838"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9741a7b5cc24be22c01e0a0682c0a6142e0f7838#code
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
  code: '0x9741a7b5cc24be22c01e0a0682c0a6142e0f7838'
  is: delegation
  target: '0x35535fdb3d86e7a2fc99e3ae9b83b951548ccf1f'
  says: the account's code is an EIP-7702 delegation to the logic at 0x35535fdb
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0x9741a7b5cc24be22c01e0a0682c0a6142e0f7838'
  is: 2
  says: 'the account''s transaction nonce is 2: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9741a7b5cc24be22c01e0a0682c0a6142e0f7838'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: signed
  selector: '0x35535fdb3d86e7a2fc99e3ae9b83b951548ccf1f'
  fn: execute((address,uint256,bytes)[],bytes)
  says: the logic has execute(calls, signature)
  for:
  - evidence-1
  - what
- id: own
  bytecode: '0x35535fdb3d86e7a2fc99e3ae9b83b951548ccf1f'
  has: 5b90503073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610261576040517f08c379a0
  says: a recovered address compared by EQ with ADDRESS, else a revert with a reason string
  for:
  - action
  - evidence-1
  - justification
  - what
- id: unsigned
  selector: '0x35535fdb3d86e7a2fc99e3ae9b83b951548ccf1f'
  fn: execute((address,uint256,bytes)[])
  says: the logic has execute(calls)
  for:
  - evidence-2
- id: self
  bytecode: '0x35535fdb3d86e7a2fc99e3ae9b83b951548ccf1f'
  has: 5b3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614610112
  says: ADDRESS compared by EQ with CALLER, then a branch on equal, at the start of the unsigned entry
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
  claims: "904b91e9bbdffe490df28184e61a7770fb53821a7b76d7a84dc22d554d0b531c"
related: []
---

## What happens

This account runs unverified batch logic through an EIP-7702 delegation, which keeps working. A sponsor runs a batch only with a signature recovering the account itself, or the account calls itself. As real code its key would recover nothing and it could not send, so the account could no longer act.

## Evidence

- The [logic's code](https://etherscan.io/address/0x35535fdb3d86e7a2fc99e3ae9b83b951548ccf1f#code) runs a signed batch only when the signature recovers the account itself.
- Its [unsigned batch](https://etherscan.io/address/0x35535fdb3d86e7a2fc99e3ae9b83b951548ccf1f#code) runs only on the account's own call.
- The [account](https://etherscan.io/address/0x9741a7b5cc24be22c01e0a0682c0a6142e0f7838) delegates to this logic, has nonce 2 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0x35535fdb3d86e7a2fc99e3ae9b83b951548ccf1f, the same design as the BatchCallAndSponsor example. execute(calls, signature) (0x6171d1c9) hashes the batch with the stored nonce, recovers the signer (routine 0x0469, ecrecover STATICCALL pc 0x6ba) and requires it to equal ADDRESS (pc 0x1f4-0x226). execute(calls) (0x3f707e6b) runs only when CALLER equals ADDRESS (pc 0xa4-0xd4). Both bump the nonce (SSTORE pc 0x293) and run the calls (CALL pc 0x324); nonce (0xaffed0e0) is a view. There is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x35535fdb3d86e7a2fc99e3ae9b83b951548ccf1f)
- the delegate 0x35535fdb3d86e7a2fc99e3ae9b83b951548ccf1f is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x9741a7b5cc24be22c01e0a0682c0a6142e0f7838: not verified
- Sourcify/Blockscout/Routescan for 0x35535fdb3d86e7a2fc99e3ae9b83b951548ccf1f: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Etherscan's getsourcecode for the delegate returned no source at 2026-12-18.
- Bytecode read (disassembly of the runtime code at the block): three dispatched selectors; the CALLER at pc 0x422 feeds an event, and the one past pc 0x1138 is metadata. Each checked byte sequence occurs once in the code.
- Ruled out: another key, owner or module: the only storage is the nonce.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs a signature recovering ADDRESS (the account) or CALLER == ADDRESS. As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
