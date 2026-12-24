---
id: contract-81f29e8d-signed-shortcut-lost
format: 2
title: Smart account loses signed user operations if its owner takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x81f29e8d5a6f4f86755746c74393a1467b821d45'
  code: bytecode
  code_url: https://etherscan.io/address/0x81f29e8d5a6f4f86755746c74393a1467b821d45#code
  copies: 2
  family: db6bf23cbdbddf935486379ba0456ba1
  upgradeable: 'no'
  admin: '0x29de5bd4eed7eba3495a3ca6ed1be8a7b9770559'
value:
  usd: 36
  whose: users
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Call execute directly, or move the funds to a new account, before the owner's account takes real code.
evidence_level: bytecode
checks:
- id: owner
  call: '0x81f29e8d5a6f4f86755746c74393a1467b821d45'
  fn: owner()(address)
  is: '0x29de5bd4eed7eba3495a3ca6ed1be8a7b9770559'
  says: the account's one owner
  for:
  - action
  - justification
  - what
  - whose
- id: ownercode
  code: '0x29de5bd4eed7eba3495a3ca6ed1be8a7b9770559'
  is: empty
  says: the owner is a plain address with no code at the block
  for:
  - what
- id: validate
  bytecode: '0x81f29e8d5a6f4f86755746c74393a1467b821d45'
  has: 5f546001600160a01b039081169116146101dc57
  says: validateUserOp compares the recovered address with the stored owner in slot 0
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x81f29e8d5a6f4f86755746c74393a1467b821d45'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the recovery is a STATICCALL to address 1 (ecrecover) that forwards all gas
  for:
  - evidence-1
  - justification
  - what
- id: exec
  bytecode: '0x81f29e8d5a6f4f86755746c74393a1467b821d45'
  has: 5f546060906001600160a01b0316331480159061050f57506001546001600160a01b03163314155b1561052d57
  says: execute accepts a direct call from the owner (slot 0) or the EntryPoint (slot 1), with no signature
  for:
  - action
  - justification
  - what
- id: execbatch
  bytecode: '0x81f29e8d5a6f4f86755746c74393a1467b821d45'
  has: 5f546001600160a01b0316331480159061025a57506001546001600160a01b03163314155b15610278
  says: executeBatch accepts a direct call from the owner or the EntryPoint, with no signature
  for:
  - action
  - justification
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x81f29e8d5a6f4f86755746c74393a1467b821d45'
  is: '19844747211866099'
  says: the account holds about 0.0198 ETH
  for:
  - whose
- id: deposit
  logs: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  topic: '0x2da466a7b24304f47e87fa2e1e5a81b9831ce54fec19055ce277ca2f39ba42c4'
  from: 26402587
  to: 26402587
  topics:
  - '0x00000000000000000000000081f29e8d5a6f4f86755746c74393a1467b821d45'
  min: 1
  says: the EntryPoint logged a deposit from this account in that block
  for:
  - evidence-2
- id: validate-sel
  bytecode: '0x81f29e8d5a6f4f86755746c74393a1467b821d45'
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
  call: '0x81f29e8d5a6f4f86755746c74393a1467b821d45'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: "the account trusts EntryPoint v0.7"
  for: [what]
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-81f29e8d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: An unverified ERC-4337 account: validateUserOp stops passing if the owner''s account takes real
    code, but execute and executeBatch accept the owner or the EntryPoint with no signature, so a direct call does
    the same act: PQ-19 (signed-shortcut-lost), INFORMATIONAL, moved from the study''s fixed-signer and re-rated
    from LOW; a candidate. Nobody can rotate the owner (initialize is locked, no transferOwnership). The refuter
    agreed. A second address runs this code; the dossier does not name it.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show validateUserOp needs recovered signer == owner with no ERC-1271 branch, execute accepts the owner directly; cited tx has this account's UserOperationEvent."
  claims: "d2f666590ae6f441d1f0d34f292084fa4eb20df9c72263f82604003d1e1d94d2"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "e0ae9ddabe553d1946a12af850f19874e5c6c197a5fc252fd9cefbbe18b2d2e2"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "cbb97e24a84013e4936b2a86632ac34293b990fa58b83a23afef089322bd973c"
related: []
---

## What happens

This minimal ERC-4337 account passes a user operation only if ECDSA recovers its one stored owner, who can also call execute or executeBatch directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.7: its wallet runs first and vouches.

## Evidence

- [Account code](https://etherscan.io/address/0x81f29e8d5a6f4f86755746c74393a1467b821d45#code): the recovered signer must equal the stored owner, with no ERC-1271 branch.
- [This transaction](https://etherscan.io/tx/0x92c14363d5874b23b3eb8bab429a1fc1e211cae48692da85dd7d7730b763e503): the account paid the EntryPoint for a user operation.

## Reviewer notes

### Mechanism

The code has six selectors: validateUserOp, execute, executeBatch, initialize, owner, entryPoint. validateUserOp reverts unless the caller is the EntryPoint (slot 1), then recovers the signer with one STATICCALL to the ecrecover precompile that forwards all gas, and returns success only when the recovered address equals slot 0, the owner. There is no other signer or ERC-1271 branch. execute and executeBatch revert unless the caller is the owner or the EntryPoint, and make plain CALLs with value, so the owner can move funds directly whatever its account holds. initialize reverts because the initialized flag in slot 1 is set, so nothing replaces the owner. At the block the owner has no code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with real code: the only STATICCALL in the code is the ecrecover call, so none exists.
- Ruled out: a fixed gas amount for the recovery: the call forwards all gas (GAS before STATICCALL), so no PQ-14 card applies.
- Ruled out: a replay of this transaction under the change: the bundle can hold other operations, so it is not cited.
- Ruled out: another copy: the study counts one more address with this code; it is not named in the dossier and needs its own row.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.
