---
id: contract-c2cb7bce-signed-shortcut-lost
format: 2
title: Account's signed operations stop if its fixed owner takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc2cb7bce682af8ad9e1e1c1dec183a0902456482'
  code: decompiled
  code_url: code/0x4e3d20eda3dd734f24f27f4edc19de47c778b86e0789bf18f0ef3ce552f59d5f.sol
  copies: 6
  family: 4cef3f5ee3d0a86902054dbbf07fbe54
  upgradeable: 'no'
  admin: '0xb451d93eb2d08c08cf75fc7add154d2e4347d78d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: Before moving the owner to real code, make sure its new code can call execute here directly.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xc2cb7bce682af8ad9e1e1c1dec183a0902456482'
  has: 51602081039080840390855afa158015610280573d5f803e3d5ffd5b5050506020604051035190507f000000000000000000000000b451d93eb2d08c08cf75fc7add154d2e4347d78d73ffffffffffffffffffffffffffffffffffffffff168173ffffff
  says: the signature is recovered with the precompile and compared with the constant owner 0xb451...
  for:
  - evidence-1
  - justification
  - what
- id: exec
  bytecode: '0xc2cb7bce682af8ad9e1e1c1dec183a0902456482'
  has: 0000000000000000000000004337084d9e255ff0702461cf8895ce9e3b5ff10873ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16148061046157507f000000000000000000000000b451d93eb2d08c08cf75fc7add154d2e4347d78d73ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16145b6104a05760
  says: execute runs when the caller is EntryPoint v0.8 or the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: call
  bytecode: '0xc2cb7bce682af8ad9e1e1c1dec183a0902456482'
  has: 5f6040518083038185875af19250
  says: execute makes the call with value and data, forwarding all gas
  for:
  - what
- id: execsel
  selector: '0xc2cb7bce682af8ad9e1e1c1dec183a0902456482'
  fn: execute(address,uint256,bytes)
  says: execute is in the dispatcher
  for:
  - action
- id: owner
  call: '0xc2cb7bce682af8ad9e1e1c1dec183a0902456482'
  fn: owner()(address)
  is: '0xb451d93eb2d08c08cf75fc7add154d2e4347d78d'
  says: the owner is 0xb451...
  for:
  - action
  - justification
  - what
- id: ocode
  code: '0xb451d93eb2d08c08cf75fc7add154d2e4347d78d'
  is: empty
  says: the owner has no code at the block
  for:
  - justification
- id: deposit
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc2cb7bce682af8ad9e1e1c1dec183a0902456482'
  is: '1593131600000000'
  says: the account has 0.0016 ETH deposited at EntryPoint v0.8
  for:
  - what
- id: validate-sel
  bytecode: '0xc2cb7bce682af8ad9e1e1c1dec183a0902456482'
  has: '19822f7c'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  call: '0xc2cb7bce682af8ad9e1e1c1dec183a0902456482'
  fn: entryPoint()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: "the account trusts EntryPoint v0.8"
  for: [what]
- id: handleops-open
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.8 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-c2cb7bce, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified wallet: when the owner calls execute, the call runs directly with no signature check,
    so an owner with real code loses only its signed, relayed path; nothing locks. Moved to signed-shortcut-lost,
    PQ-19, INFORMATIONAL. Refuter agreed with no objection.'
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "34188370fe02fd6bf9f9084898078a46d0b9292c4d04933456f19d895a82ad87"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "cdbba5b2d96319229ba94728a92caa94a69d89b6e5cf4645ed6260bcada46865"
related: []
---

## What happens

This ERC-4337 account accepts a user operation only when ECDSA recovers the owner fixed in its code; the owner can also call execute directly and reach the 0.0016 ETH deposit. If the owner's account takes real code, it can send its own operation to EntryPoint v0.8: its wallet runs first and vouches.

## Evidence

- [The account's code](https://etherscan.io/address/0xc2cb7bce682af8ad9e1e1c1dec183a0902456482#code) lets execute run when the caller is the EntryPoint or the owner, and recovers the signature in validateUserOp.

## Reviewer notes

### Mechanism

Unverified code read from the runtime. validateUserOp (0x19822f7c) requires the EntryPoint v0.8 as caller, a 65-byte signature, recovers it with the precompile forwarding all gas, and returns success only when the result equals the constant 0xb451d93e...; it pays the prefund with all gas forwarded. execute (0xb61d27f6) checks caller == EntryPoint OR caller == the same constant owner (the OR branch at byte 0x461 is a JUMPDEST, 0x5b, and jumps to the call at 0x4a0), then makes a call with value and data, forwarding all gas. The runtime has no SSTORE and no DELEGATECALL, so the owner cannot be changed.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path: neither ERC-1271 selector appears in the runtime.
- Ruled out: a lock: execute accepts the owner as direct caller (bytes 0x3bd-0x466), so a direct call reaches the same act.
- Ruled out: a 2,300-gas payout: the execute call forwards all gas.
- Ruled out: the owner already having code: it is an empty account with nonce 30 at the block.
- Ruled out: the five copies of this code: this card covers this address only.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.8 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.
