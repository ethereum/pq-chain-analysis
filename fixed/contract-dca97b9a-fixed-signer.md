---
id: contract-dca97b9a-fixed-signer
format: 2
title: Trading account locks if its fixed signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer's account takes real code; it can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdca97b9a4b89f97543ffc1ecade03a3f8555ed56'
  code: decompiled
  code_url: code/0xba46787405b59860e91d770e27209999eae32ebcc9e8173d66d16fc557c9ea78.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 6
impact: funds-locked
action: Withdraw the EntryPoint deposit and any assets with a signed operation before the signer key's account takes
  real code.
evidence_level: executed
checks:
- id: signer
  bytecode: '0xdca97b9a4b89f97543ffc1ecade03a3f8555ed56'
  has: 7f000000000000000000000000b4d04866026baf1965529dad3460528a464b1492
  says: the signer address is a constant in the runtime code
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: getter
  call: '0xdca97b9a4b89f97543ffc1ecade03a3f8555ed56'
  data: '0x582abd12'
  is: '0x000000000000000000000000b4d04866026baf1965529dad3460528a464b1492'
  says: the account reports this constant as its signer
  for:
  - what
- id: ep
  bytecode: '0xdca97b9a4b89f97543ffc1ecade03a3f8555ed56'
  has: 734337084d9e255ff0702461cf8895ce9e3b5ff108
  says: the account's functions compare the caller with EntryPoint v0.8 and revert otherwise
  for:
  - evidence-2
  - what
- id: deposit
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdca97b9a4b89f97543ffc1ecade03a3f8555ed56'
  is: '175067529688035'
  says: the account has a deposit at EntryPoint v0.8
  for:
  - action
  - what
  - whose
- id: signer-eoa
  code: '0xb4d04866026baf1965529dad3460528a464b1492'
  is: empty
  says: the signer is a plain key account at the block
  for:
  - notes
- id: tx
  tx: '0x180099f05238080219960b3225e62f8f6e4d37ba289a815662094cc81cd7cc7c'
  to: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  ok: true
  says: a real operation of this account went through EntryPoint
  for:
  - evidence-1
  - what
- id: r-code
  replay: '0x180099f05238080219960b3225e62f8f6e4d37ba289a815662094cc81cd7cc7c'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signer the operation reverts under EIP-8151
  for:
  - evidence-1
  - justification
  - what
- id: r-del
  replay: '0x180099f05238080219960b3225e62f8f6e4d37ba289a815662094cc81cd7cc7c'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the signer it still goes through
  for:
  - what
- id: validate-sel
  bytecode: '0xdca97b9a4b89f97543ffc1ecade03a3f8555ed56'
  has: '19822f7c'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: entrypoint-used
  bytecode: '0xdca97b9a4b89f97543ffc1ecade03a3f8555ed56'
  has: '4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: "the code names EntryPoint v0.8"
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
- who: r-dca97b9a, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Same mechanism as 0xa2b6f21d (constant signer, EntryPoint-only fund paths), its own constant
    and deposit. Re-rated HIGH to INFORMATIONAL, PQ-17. Refuter agreed with no objection.'
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovery runs with the EntryPoint as caller and the signer is not the sender; the signer's code cannot run first, so unfixed no-vouch holds."
  claims: "aaa8e5b85e7648263c9ee45aee5ba8cf44b6744d8c937421916498c163397d57"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signer of the operation sends it to EntryPoint v0.8 itself; its own wallet runs first in that transaction and vouches for its signature."
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "2063d1cc4ddf46f58608bab8a14c16e534bd4453e42b5f604bd301d872dcab95"
related: []
---

## What happens

This ERC-4337 account runs only operations that a key fixed in its code signs; only the EntryPoint can move its funds. If the signer's account takes real code, it can send its own operation to EntryPoint v0.8, so its wallet runs first and vouches; a wallet that can't vouch leaves the funds locked.

## Evidence

- [Operation](https://etherscan.io/tx/0x180099f05238080219960b3225e62f8f6e4d37ba289a815662094cc81cd7cc7c) of this account through EntryPoint; replayed with real code at the signer, it reverts.
- [Bytecode](https://etherscan.io/address/0xdca97b9a4b89f97543ffc1ecade03a3f8555ed56#code) holds the signer as a constant and checks the caller against EntryPoint.

## Reviewer notes

### Mechanism

Unverified code. validateUserOp (0x19822f7c) is callable only by EntryPoint v0.8; it recovers the signature with the ecrecover precompile (all gas forwarded) and compares the result with a constant pushed from code (the signer); a mismatch returns the failure value. Every other function (execute 0x0565bb67, sweep, withdraw and V4 helpers) compares CALLER with EntryPoint (or the V4 PoolManager for unlockCallback) and jumps to a revert otherwise; no CALLER comparison with the signer exists. No SSTORE of a signer, no proxy, no DELEGATECALL: the signer cannot be replaced. 0x582abd12 returns the signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path for the signer: every CALLER comparison in the bytecode is against EntryPoint or the V4 PoolManager, none against the signer.
- Ruled out: a fixed gas amount to the precompile: the STATICCALL to 0x01 forwards GAS, and the eip8151 replay succeeds.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.8 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
