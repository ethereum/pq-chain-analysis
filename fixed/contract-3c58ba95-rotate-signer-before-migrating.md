---
id: contract-3c58ba95-rotate-signer-before-migrating
format: 2
title: Staking contract's signing key must rotate before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signing key's account takes real code; the owner can install a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c58ba95f586f83120939d954bd170becc83d50b'
  code: bytecode
  code_url: https://etherscan.io/address/0x3c58ba95f586f83120939d954bd170becc83d50b#code
  proxy_of: '0xe4a9c99ba21b5aede6df70a6f59a173d8f4edcd9'
  copies: 3
  family: 38c614b255033a8b8de7cc5b7d0693c8
  upgradeable: 'yes'
  admin: '0xdc127603839a92368dea767e18b2beb8c7a3998c'
value:
  usd: 122
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Install a new signing key with setSignAccount before the current key's account moves to real code.
evidence_level: bytecode
checks:
- id: fail-msg
  bytecode: '0xe4a9c99ba21b5aede6df70a6f59a173d8f4edcd9'
  has: 5374616b654d616e616765723a207369676e61747572652076657269666963
  says: 'the implementation reverts with ''StakeManager: signature verification failed'' when the recovered signer
    is not the stored key'
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x3c58ba95f586f83120939d954bd170becc83d50b'
  data: '0x601a992d'
  is: '0x0000000000000000000000003f4ac0be972ea8a7e6080c2a9e8c509107f2852e'
  says: the stored signing key is 0x3f4ac0be at the block
  for:
  - justification
  - what
- id: signer-code
  code: '0x3f4ac0be972ea8a7e6080c2a9e8c509107f2852e'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - notes
- id: setter
  selector: '0xe4a9c99ba21b5aede6df70a6f59a173d8f4edcd9'
  fn: setSignAccount(address)
  says: the implementation has setSignAccount, which the owner calls to replace the key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x3c58ba95f586f83120939d954bd170becc83d50b'
  fn: owner()(address)
  is: '0x95aa27f77699970791f893beb5ac0d649cf7c236'
  says: the owner is 0x95aa27f7
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0x95aa27f77699970791f893beb5ac0d649cf7c236'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: no1271
  selector: '0xe4a9c99ba21b5aede6df70a6f59a173d8f4edcd9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 entry
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3c58ba95-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy runs implementation 0xe4a9c99b (unverified; decompiled). Two signed functions (selectors
    0x10341277 and 0xf09fb07e) require a bound caller, an unused signature and order serial, a signature time within
    300 seconds, then recover the signer with ECDSA and revert with ''StakeManager: signature verification failed''
    unless it equals the stored key (getter 0x601a992d, at the block 0x3f4ac0be, an account with no code). setSignAccount
    (0x73d2dc4b) is owner-only and replaces the key; the owner (0x95aa27f7) is an account with no code that has
    sent transactions. INFORMATIONAL PQ-17 (was LOW); a candidate on bytecode evidence, as the author found and
    the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes on the node, and the claims match them: a single stored ECDSA signing key with no code, and a live owner who can replace it with setSignAccount. As a candidate it is correctly an INFORMATIONAL PQ-17 migration notice with liveness impact."
  claims: "529a5271335318d6b34640962839a497130951ff408ae49b8d62c242efbb3ea1"
related: []
---

## What happens

This staking contract accepts some user actions only with a signature from one stored signing key, recovered with ECDSA. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can replace the key.

## Evidence

- [Implementation bytecode](https://etherscan.io/address/0xe4a9c99ba21b5aede6df70a6f59a173d8f4edcd9#code) rejects a signature not from the stored key and lets the owner set a new one.

## Reviewer notes

### Mechanism

Proxy runs implementation 0xe4a9c99b (unverified; decompiled). Two signed functions (selectors 0x10341277 and 0xf09fb07e) require a bound caller, an unused signature and order serial, a signature time within 300 seconds, then recover the signer with ECDSA and revert with 'StakeManager: signature verification failed' unless it equals the stored key (getter 0x601a992d, at the block 0x3f4ac0be, an account with no code). setSignAccount (0x73d2dc4b) is owner-only and replaces the key; the owner (0x95aa27f7) is an account with no code that has sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: selector 0x1626ba7e is absent from the implementation code.
- Ruled out: a fixed gas for the recovery: the study's scan reads no constant gas for it.
- Ruled out: an unset key: the stored key is non-zero at the block.
- Ruled out: usage: no call to this address in the 90 days to the block; recoveries of the stored key are recorded up to block 24,675,895.

### Questions

- Which user actions the two signed functions perform (the code is unverified; the decompiled reading suggests staking credits and orders).
- Who holds the signing key (likely the operator's backend; not shown by a check).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
