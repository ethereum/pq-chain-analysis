---
id: contract-8dc745d9-rotate-signer-before-migrating
format: 2
title: Hashflow pool's operations key must rotate its signer before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the quote signer's account takes real code; the pool's operations key can replace
  that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8dc745d9acab28ce2b0ee232ac818fb7ed9937b7'
  project: hashflow
  code: bytecode
  code_url: https://etherscan.io/address/0x8dc745d9acab28ce2b0ee232ac818fb7ed9937b7#code
  proxy_of: '0x99cd145fc96897726bd71cb6b053925b2c19e2ec'
  copies: 2
  family: 0db54d997768596f81c4db6e3856f896
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the operations key call updateSigner with a new quote key before the current signer's account takes
  real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x99cd145fc96897726bd71cb6b053925b2c19e2ec'
  has: 6020604051602081039080840390855afa
  says: the code holds a STATICCALL that forwards GAS to the address on the stack, the shape of a call to precompile
    1
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x99cd145fc96897726bd71cb6b053925b2c19e2ec'
  has: 6034546001600160a01b031661112c838363ffffffff61172116565b6001600160a01b031614
  says: the code loads slot 0x34 and compares it (EQ) with the address a subroutine returns
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0x8dc745d9acab28ce2b0ee232ac818fb7ed9937b7'
  slot: '0x34'
  is: '0x244abe1c84a8bf759a27e2a51fd3ee084eba69f7'
  says: slot 0x34 holds 0x244abe1c84a8bf759a27e2a51fd3ee084eba69f7
  for:
  - evidence-1
  - what
- id: getsigner
  call: '0x8dc745d9acab28ce2b0ee232ac818fb7ed9937b7'
  fn: getSigner()(address)
  is: '0x244abe1c84a8bf759a27e2a51fd3ee084eba69f7'
  says: getSigner returns 0x244abe1c84a8bf759a27e2a51fd3ee084eba69f7
  for:
  - notes
- id: signer-code
  code: '0x244abe1c84a8bf759a27e2a51fd3ee084eba69f7'
  is: empty
  says: 0x244abe1c84a8bf759a27e2a51fd3ee084eba69f7 has no code
  for:
  - notes
- id: no1271
  bytecode: '0x99cd145fc96897726bd71cb6b053925b2c19e2ec'
  has: 1626ba7e
  absent: true
  says: the bytes 1626ba7e (isValidSignature) are absent from the code
  for:
  - what
- id: operations
  call: '0x8dc745d9acab28ce2b0ee232ac818fb7ed9937b7'
  fn: getOperations()(address)
  is: '0x6a04941de896e4215eeb8e6eb1b72ad2904d2402'
  says: getOperations returns 0x6a04941de896e4215eeb8e6eb1b72ad2904d2402
  for:
  - action
  - evidence-2
- id: ops-code
  code: '0x6a04941de896e4215eeb8e6eb1b72ad2904d2402'
  is: empty
  says: 0x6a04941de896e4215eeb8e6eb1b72ad2904d2402 has no code
  for:
  - evidence-2
- id: ops-nonce
  nonce: '0x6a04941de896e4215eeb8e6eb1b72ad2904d2402'
  min: 3039
  says: 0x6a04941de896e4215eeb8e6eb1b72ad2904d2402 has sent at least 3,039 transactions
  for:
  - notes
- id: ops-guard
  call: '0x8dc745d9acab28ce2b0ee232ac818fb7ed9937b7'
  data: '0xa7ecd37e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x244abe1c84a8bf759a27e2a51fd3ee084eba69f7'
  reverts_with: 'HashflowPool: Account not authorized to perform this operation'
  says: updateSigner called by 0x244abe1c84a8bf759a27e2a51fd3ee084eba69f7 reverts with 'Account not authorized'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-ok
  call: '0x8dc745d9acab28ce2b0ee232ac818fb7ed9937b7'
  data: '0xa7ecd37e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x6a04941de896e4215eeb8e6eb1b72ad2904d2402'
  is: 0x
  says: updateSigner called by 0x6a04941de896e4215eeb8e6eb1b72ad2904d2402 does not revert
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-sel
  selector: '0x99cd145fc96897726bd71cb6b053925b2c19e2ec'
  fn: updateSigner(address)
  says: the code dispatches updateSigner(address)
  for:
  - notes
- id: init-locked
  call: '0x8dc745d9acab28ce2b0ee232ac818fb7ed9937b7'
  fn: initialize(string,address,address,address,address)()
  args:
  - x
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000dEaD'
  reverts_with: Contract instance has already been initialized
  says: initialize reverts with 'already been initialized'
  for:
  - notes
- id: project
  call: '0x8dc745d9acab28ce2b0ee232ac818fb7ed9937b7'
  data: '0xa7ecd37e000000000000000000000000000000000000000000000000000000000000dead'
  reverts_with: 'HashflowPool:'
  says: the revert reason names HashflowPool
  for:
  - project
  - what
- id: trade-tx
  tx: '0x3831905c257c446767784192dee5fcec2b151f891c4ca52640b6029bcbe0cdd7'
  to: '0x7e277614644409a69ea70df5cfcb114e4a51676d'
  ok: true
  says: the transaction went to 0x7e277614644409a69ea70df5cfcb114e4a51676d and succeeded
  for:
  - evidence-3
- id: router
  call: '0x8dc745d9acab28ce2b0ee232ac818fb7ed9937b7'
  fn: getRouterPermissions(address)(bool)
  args:
  - '0x7e277614644409a69ea70df5cfcb114e4a51676d'
  is: true
  says: getRouterPermissions returns true for 0x7e277614644409a69ea70df5cfcb114e4a51676d
  for:
  - evidence-3
- id: trade-log
  logs: '0x8dc745d9acab28ce2b0ee232ac818fb7ed9937b7'
  topic: '0x8cf3dec1929508e5677d7db003124e74802bfba7250a572205a9986d86ca9f1e'
  from: 14219769
  to: 14219769
  min: 1
  says: this address emitted at least one log of topic 0x8cf3dec1…9f1e in block 14,219,769
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8dc745d9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3: the checks (tx to the router, router permission) do not show the trade touched this
    pool; add a logs check: 0x8dc745d9acab28ce2b0ee232ac818fb7ed9937b7 emitted topic 0x8cf3dec1929508e5677d7db003124e74802bfba7250a572205a9986d86ca9f1e
    at block 14219769 (the card was edited after this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17) candidate on bytecode: Hashflow pool clone quotes need one stored signer;
    the operations account can replace it with updateSigner. Refuter''s one objection (trade log check) was fixed
    by the author.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "d79c3b27c679bb2e41683451bb531435a68912612b0e75911cbd8cbb857974e9"
related: []
---

## What happens

This Hashflow pool fills trades only on quotes one stored signer key signs, checked with ECDSA; a signer with real code is not asked. The path is open: the signer is set and the operations key can replace it today. If the signer's account takes real code, quotes fail; an EIP-7702 delegation works.

## Evidence

- The [pool's code](https://etherscan.io/address/0x99cd145fc96897726bd71cb6b053925b2c19e2ec#code) recovers the quote signer with ECDSA and compares it with the stored signer 0x244abe1c84a8bf759a27e2a51fd3ee084eba69f7.
- updateSigner accepts only the [operations key](https://etherscan.io/address/0x6a04941de896e4215eeb8e6eb1b72ad2904d2402), an account without code, and a call from it succeeds at the block.
- A [trade](https://etherscan.io/tx/0x3831905c257c446767784192dee5fcec2b151f891c4ca52640b6029bcbe0cdd7) through the Hashflow router 0x7e277614644409a69ea70df5cfcb114e4a51676d filled a signed quote on this pool.

## Reviewer notes

### Mechanism

The address is a minimal clone of 0x99cd145fc96897726bd71cb6b053925b2c19e2ec (unverified). The quote check (code offset 0x10fc) hashes the quote, recovers it with a STATICCALL to precompile 1 that forwards all gas, and requires a non-zero result equal to the signer in slot 0x34. Quotes of the txid-bitmap kind compare instead with the signer recorded in that bitmap word (mapping at slot 0x3c), stamped from slot 0x34 when the word is created. updateSigner (0xa7ecd37e) requires CALLER to equal slot 0x35 (operations, 0x6a04941de896e4215eeb8e6eb1b72ad2904d2402) and writes slot 0x34. Slot 0x35 is written only in initialize, which reverts as already initialized. One key gates every signed path: the signer 0x244abe1c84a8bf759a27e2a51fd3ee084eba69f7, an account without code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the code holds neither the isValidSignature selector 0x1626ba7e nor a call to it, so no other contract can rely on an isValidSignature answer from here; the dossier lists no dependents.
- Ruled out: a fixed gas amount: the recovery forwards GAS to precompile 1, so the higher price breaks nothing by itself.
- Ruled out: reinitialization to replace the operations key: initialize reverts with 'Contract instance has already been initialized'.
- Ruled out: an unset key: slot 0x34 holds 0x244abe1c84a8bf759a27e2a51fd3ee084eba69f7.
- Ruled out: the copy of this code (one more address in the family) is not judged here.

### Questions

- Who holds the quote signer key 0x244abe1c84a8bf759a27e2a51fd3ee084eba69f7 (Hashflow or the market maker of this pool)? The chain does not say.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
