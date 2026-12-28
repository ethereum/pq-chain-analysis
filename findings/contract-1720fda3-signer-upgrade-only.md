---
id: contract-1720fda3-signer-upgrade-only
format: 2
title: Workspace factory refuses all creations once its signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, creators lose the new workspace and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1720fda33dc7bb5158189a33e7de606ac8745045'
  code: bytecode
  code_url: https://etherscan.io/address/0x1720fda33dc7bb5158189a33e7de606ac8745045#code
  proxy_of: '0x24d2eb5a4aff03715dae837ca14f049fc01a9721'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1dd13a8e4a133d66e6545d59dd5d0592e5b4d766'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Upgrade the factory to a new signing key through its proxy admin before key 0xf0d8...5041 moves its account
  to real code.
evidence_level: bytecode
checks:
- id: signer-const
  bytecode: '0x24d2eb5a4aff03715dae837ca14f049fc01a9721'
  has: 5b6001600160a01b037f000000000000000000000000f0d8c6284a1305fe5359cf26c194ce6fc6a050418116911614
  says: the verify routine compares the recovered address with the constant 0xf0d8...5041 compiled into the implementation
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-revert
  bytecode: '0x24d2eb5a4aff03715dae837ca14f049fc01a9721'
  has: 653a20494e56414c49445f5349474e4154555245
  says: the create function reverts with INVALID_SIGNATURE when the check fails
  for:
  - evidence-1
  - what
- id: create
  bytecode: '0x24d2eb5a4aff03715dae837ca14f049fc01a9721'
  has: 604051809103906000f080158015
  says: after the signature check the create function deploys a new contract with CREATE and requires it to succeed
  for:
  - what
- id: push
  bytecode: '0x24d2eb5a4aff03715dae837ca14f049fc01a9721'
  has: '60998054600181018255'
  says: each new workspace contract is appended to the list kept at slot 0x99
  for:
  - what
- id: name
  bytecode: '0x24d2eb5a4aff03715dae837ca14f049fc01a9721'
  has: 576f726b7370616365416363657373466163746f7279
  says: the implementation's revert messages name it WorkspaceAccessFactory
  for:
  - what
- id: signer-call
  call: '0x1720fda33dc7bb5158189a33e7de606ac8745045'
  data: '0x4ce74859'
  is: '0x000000000000000000000000f0d8c6284a1305fe5359cf26c194ce6fc6a05041'
  says: the factory reports 0xf0d8...5041 as its signing key
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x24d2eb5a4aff03715dae837ca14f049fc01a9721'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: no-workspaces
  storage: '0x1720fda33dc7bb5158189a33e7de606ac8745045'
  slot: '0x99'
  is: 0
  says: the list of created workspace contracts is empty
  for:
  - what
- id: proxy-nonce
  nonce: '0x1720fda33dc7bb5158189a33e7de606ac8745045'
  is: 1
  says: the factory has never deployed a contract
  for:
  - what
- id: admin-slot
  storage: '0x1720fda33dc7bb5158189a33e7de606ac8745045'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000001dd13a8e4a133d66e6545d59dd5d0592e5b4d766'
  says: the proxy's admin is 0x1dd1...d766
  for:
  - action
  - evidence-2
  - justification
- id: pa-owner
  call: '0x1dd13a8e4a133d66e6545d59dd5d0592e5b4d766'
  fn: owner()(address)
  is: '0xe74cc8ed97cf963297c303a899b94feac265f213'
  says: the proxy admin's owner is 0xe74c...f213
  for:
  - action
  - evidence-2
  - justification
- id: pa-upgrade
  selector: '0x1dd13a8e4a133d66e6545d59dd5d0592e5b4d766'
  fn: upgrade(address,address)
  says: the proxy admin has an upgrade function
  for:
  - action
  - evidence-2
  - justification
- id: owner-live
  nonce: '0xe74cc8ed97cf963297c303a899b94feac265f213'
  is: 42
  says: the proxy admin's owner is an account that has sent transactions
  for:
  - action
  - evidence-2
- id: signer-key
  nonce: '0xf0d8c6284a1305fe5359cf26c194ce6fc6a05041'
  is: 0
  says: the signing key has never sent a transaction
  for:
  - justification
- id: signer-nocode
  code: '0xf0d8c6284a1305fe5359cf26c194ce6fc6a05041'
  is: empty
  says: the signing key's account holds no code today
  for:
  - justification
- id: "who-sends"
  bytecode: "0x24d2eb5a4aff03715dae837ca14f049fc01a9721"
  has: "33620007fc60a08501608086016200127256"
  says: "the create function takes its sender and the request apart for its sender test"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-1720fda3, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Workspace-access factory proxy (implementation 0x24d2eb5a, unverified): workspace creation accepts
    only a signature from 0xf0d8...5041, compiled into the implementation, with no ERC-1271; only an upgrade by
    the ProxyAdmin (owner 0xe74c...f213, live) replaces it. Moved from fixed-signer to signer-upgrade-only, PQ-17,
    re-rated MEDIUM to INFORMATIONAL. Unused (no workspace created, nonce 1) but not closed. Row added in review
    from 0x24d2eb5a''s removal. Refuter agreed; no correction by the reader. Candidate (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Workspace-access factory proxy (implementation 0x24d2eb5a, unverified): workspace creation accepts only a signature from 0xf0d8...5041, compiled into the implementation, with no ERC-1271; only an u..."
  claims: "3eeb5491e25a53f3e52c5c338ed755d565defeb6f9583f5e0e5d81a79aee900b"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Refused creation of a workspace only; the factory has created none and holds no funds; the key is an immutable of the implementation, replaced only by a proxy-admin upgrade; 16 checks ok."
  claims: "7dc810ca718f3a4df02ab829312b80ef41ae9e85e87fd347c7b4a133f552095a"
related: []
---

## What happens

This factory creates a workspace access contract for a caller who shows a signature of one key fixed in its code. It has created none so far. If that key's account takes real code, creations are refused until an upgrade sets a new key, and callers can't make it vouch; a 7702 delegation still works.

## Evidence

- The [factory's code](https://etherscan.io/address/0x24d2eb5a4aff03715dae837ca14f049fc01a9721#code) compares the recovered signer with the constant 0xf0d8...5041 and reverts with INVALID_SIGNATURE otherwise.
- The [proxy admin](https://etherscan.io/address/0x1dd13a8e4a133d66e6545d59dd5d0592e5b4d766#code) can upgrade the factory; its owner is the account 0xe74c...f213.

## Reviewer notes

### Mechanism

Implementation 0x24d2...9721 (unverified; disassembled). The create function (selector 0xe49d0045, args id, x, fee, nonce, sender, signature) checks the id is new (mapping 0x9a) and the nonce unused (0x9c), then the verify routine at 0x446 hashes (typehash 0x1bec..., id, x, fee, nonce, sender), applies the eth-signed prefix, recovers with OpenZeppelin ECDSA and compares the result with the immutable PUSH32 0xf0d8...5041 (bytes at 0x4ee-0x51c); on mismatch it reverts INVALID_SIGNATURE. It then requires msg.sender == sender and msg.value >= fee, CREATEs a beacon proxy (0x96b), stores it in 0x9a, pushes it to the array at slot 0x99, and forwards the fee to the fee collector. The signer is an immutable of the implementation, so only an upgrade through ProxyAdmin 0x1dd1...d766 (owner 0xe74c...f213, an account with 42 transactions) can change it. The signer 0xf0d8...5041 has sent no transaction and holds no code at the block; a key that never sent is presumed live. The caller brings the signature, which names it. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). 

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the implementation has no isValidSignature selector and compares the recovered address with the constant directly.
- Ruled out: a setter for the signer: the only state-changing functions besides creation are initialize, transferOwnership and renounceOwnership; the signer is a PUSH32 immutable, not storage.
- Ruled out: a direct path without a signature: the owner has no function to create a workspace; creation happens only through the signed function.
- Ruled out: the path closed for good: it is dormant (array length 0, proxy nonce 1, so no CREATE ever ran), but the signer key is presumed live and the function is open to any caller holding its signature, so it is not closed.
- Ruled out: an unused implementation: this row is the initialized proxy (initialized slot 0 is 1, owner and beacon set), not the implementation, which is not used alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate: someone other than the signer loses and can't make it vouch (#6011).
