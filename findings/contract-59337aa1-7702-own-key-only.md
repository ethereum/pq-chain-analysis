---
id: contract-59337aa1-7702-own-key-only
format: 2
title: Smart account's funds lock if it moves to real code instead of a delegation
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x59337aa160538d7770757062775a93697a9290d6'
  code: decompiled
  code_url: code/0x59ec6fdcf61981eea6567e2fa898625e9a29c52b8dc4f5bf74ad6c4fec5aa1e3.sol
  copies: 1
value:
  usd: 23
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x59337aa160538d7770757062775a93697a9290d6'
  is: delegation
  target: '0xe702f9fb288bb97d359da5ecb42532eac6078871'
  says: the account's code is an EIP-7702 delegation to 0xe702f9fb
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x59337aa160538d7770757062775a93697a9290d6'
  is: 3
  says: the account's nonce is 3
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x59337aa160538d7770757062775a93697a9290d6'
  is: '12873261824087024'
  says: the account holds 0.0129 ETH
  for:
  - evidence-3
  - what
  - whose
- id: own
  bytecode: '0xe702f9fb288bb97d359da5ecb42532eac6078871'
  has: 5b5f805f61053286868661088e565b509092509050306001600160a01b03831614801561056057505f81600381111561055e5761055e611143565b14
  says: the signature routine is true only when the recovered address equals ADDRESS, the account itself, with no
    recovery error
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0xe702f9fb288bb97d359da5ecb42532eac6078871'
  has: 60019060a0016020604051602081039080840390855afa158015
  says: the recovery is a staticcall to precompile 1 forwarding all gas
  for:
  - evidence-1
  - what
- id: e1271
  bytecode: '0xe702f9fb288bb97d359da5ecb42532eac6078871'
  has: 610329565b630b135d3f60e11b5b
  says: isValidSignature returns the ERC-1271 magic value 0x1626ba7e on the routine's result
  for:
  - evidence-1
- id: uo
  bytecode: '0xe702f9fb288bb97d359da5ecb42532eac6078871'
  has: 5b5f6105b9848484610524565b6105c45760016104a5565b5f
  says: validateUserOp returns 0 when the routine matches and 1 (failed) otherwise
  for:
  - evidence-1
  - what
- id: gate-ep
  bytecode: '0xe702f9fb288bb97d359da5ecb42532eac6078871'
  has: 5b3373433709009b8330fda32311df1c2afa402ed8d00981146105aa57
  says: validateUserOp requires the caller to be the EntryPoint 0x4337...d009
  for:
  - evidence-2
  - what
- id: gate-self
  bytecode: '0xe702f9fb288bb97d359da5ecb42532eac6078871'
  has: 5b3330811480159061061f57506001600160a01b03811673433709009b8330fda32311df1c2afa402ed8d00914155b156105aa57
  says: the module call goes through only when the caller is the account itself or the EntryPoint
  for:
  - action
  - evidence-2
  - what
- id: ep
  call: '0xe702f9fb288bb97d359da5ecb42532eac6078871'
  fn: entryPoint()(address)
  is: '0x433709009b8330fda32311df1c2afa402ed8d009'
  says: the logic's entry point is 0x4337...d009
  for:
  - evidence-2
- id: exec-gate
  call: '0x59337aa160538d7770757062775a93697a9290d6'
  data: '0xe9ae5c53010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x7cf8632b000000000000000000000000000000000000000000000000000000000000dead'
  says: execute called by another address reverts
  for:
  - evidence-2
  - what
- id: deleg-gate
  call: '0x59337aa160538d7770757062775a93697a9290d6'
  data: '0x79bb0b6f00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x7cf8632b000000000000000000000000000000000000000000000000000000000000dead'
  says: the module call from another address reverts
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
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-59337aa1, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account delegated to unverified logic 0xe702f9fb that accepts only its own key and runs
    calls only for itself or the ERC-4337 entry point; as real code it would lock 0.0129 ETH. LOW to INFORMATIONAL
    notice (PQ-20), candidate (decompiled). Refuter agrees; verify_card accepted.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the logic accepts only signatures recovering to the account itself and gates execute to self or entry point (own, ecrec, gate-ep, gate-self); the account is delegated (deleg)"
  claims: "43cb46fcf73cbd3492c60b44401f1074e03440a7a1171fe8b1db2bc78fc51d50"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The account logic accepts a signature only when it recovers the account's own address; it has no stored key. All 14 checks re-ran ok on the node at block 26,438,999."
  claims: "0cdeedb05744de6248df2a350cb4fe158d3c05aaaaaae2fba5f270ed0ba3a0e8"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "4c2966dc43733b6d03ba81ae43ee87b0e29d7a61aaf7abf3bcbf56ca1e3de48f"
related: []
---

## What happens

This account runs unverified account logic through an EIP-7702 delegation, which keeps working. It accepts signatures only from its own key, and runs calls only for itself or the ERC-4337 entry point. As real code its key would recover nothing and it could not send transactions: what it holds locks.

## Evidence

- The [account logic](https://etherscan.io/address/0xe702f9fb288bb97d359da5ecb42532eac6078871#code) accepts a signature only when it recovers the account's own address; it has no stored key.
- Its [execute functions](https://etherscan.io/address/0xe702f9fb288bb97d359da5ecb42532eac6078871#code) refuse any caller other than the account itself or the ERC-4337 entry point.
- The [account](https://etherscan.io/address/0x59337aa160538d7770757062775a93697a9290d6) delegates to this logic, has a nonce of 3 and holds 0.0129 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0xe702f9fb (4,735 bytes, unverified on Etherscan, Sourcify and Blockscout). The runtime has no SLOAD or SSTORE: no stored owner or key. The signature routine at 0x524 runs an ECDSA tryRecover (staticcall to precompile 1 with all gas, at 0xb9e) and returns true only when the recovered address equals ADDRESS and the error code is 0 (0x539-0x55f). isValidSignature (0x1626ba7e) returns the magic value on that result. validateUserOp (0x19822f7c) first requires CALLER == EntryPoint v0.8 0x4337...d009 (0x56a), then returns 0 on a match and 1 otherwise (0x5ad). execute (0xe9ae5c53) runs only for the entry point or the account itself (0x726), and 0x79bb0b6f delegatecalls a fixed module 0x7f6b058a only for the account itself or the entry point (0x5f1). So every path needs the account's own key: directly by its own transaction, or through a user operation it signs. Under EIP-8151 a delegation still recovers; as real code ecrecover returns nothing for it and EIP-3607 stops its transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: an ERC-1271 or stored-key path: the runtime has no SLOAD and calls no signer contract; the only comparison is with ADDRESS (0x539-0x55f).
- Ruled out: a direct path that survives migration: the only direct path is the account calling itself, which EIP-3607 stops once it has real code; the entry point path needs its own ECDSA signature.
- Ruled out: a fixed gas amount for the recovery: the staticcall to the precompile forwards GAS (0xb9d-0xb9e).
- Ruled out: the delegatecalled module 0x7f6b058a as an independent path: it is reached only after the self-or-entry-point gate (0x3eb jumps to 0x5f1); a call from another address reverts with 0x7cf8632b.
- Ruled out: the library: the recovery returns an error enum (3 = bad s value) like OpenZeppelin's ECDSA.tryRecover (5.x), and the delegatecall follows OpenZeppelin's Address.functionDelegateCall; this is read from bytecode and is a lead, not verified source. No SignatureChecker or ERC-1271 call is present, so there is no ECDSA-before-ERC-1271 question.
- Ruled out: a rated issue: no replay is listed for this code, and nothing here fails under EIP-8151 with nobody migrating; the PQ-19 branch of step 3 does not apply because the direct self-call is lost with the key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 2 -> 1, every account on the delegate at block 26,438,999 (#3670).
