---
id: contract-45dca71a-entry-by-own-signature-only
format: 2
title: Users with real code lose this identity factory's signature path
status: candidate
severity: INFORMATIONAL
justification: The user's own ECDSA signature is the only key; it recovers nothing once the account takes real code.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x45dca71aeb0ade9ebdd2f868f06f7d13d8e88b27'
  code: bytecode
  code_url: https://etherscan.io/address/0x45dca71aeb0ade9ebdd2f868f06f7d13d8e88b27#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x45dca71aeb0ade9ebdd2f868f06f7d13d8e88b27'
  has: 60019360a08084019493601f19830193908390039091019190865af1
  says: the code calls the recovery precompile at address 1 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: usercmp
  bytecode: '0x45dca71aeb0ade9ebdd2f868f06f7d13d8e88b27'
  has: 55736572207369676e6174757265206d757374206265207468652073616d6520
  says: the recovered address must equal the user named in the call ('User signature must be the same ...')
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: nomatch
  bytecode: '0x45dca71aeb0ade9ebdd2f868f06f7d13d8e88b27'
  has: 55736572205369676e6174757265206e6f74206d617463686564
  says: a call whose signature does not match reverts ('User Signature not matched')
  for:
  - evidence-1
  - justification
  - what
- id: sel-create
  bytecode: '0x45dca71aeb0ade9ebdd2f868f06f7d13d8e88b27'
  has: 63db4ad99f146104c757
  says: the dispatcher routes constructUserIdentity
  for:
  - what
- id: sel-add
  bytecode: '0x45dca71aeb0ade9ebdd2f868f06f7d13d8e88b27'
  has: 631bf38b2814610181
  says: the dispatcher routes addAccessor
  for:
  - what
- id: sel-remove
  bytecode: '0x45dca71aeb0ade9ebdd2f868f06f7d13d8e88b27'
  has: 6315f2226e8114610063
  says: the dispatcher routes removeAccessor
  for:
  - what
- id: create
  bytecode: '0x45dca71aeb0ade9ebdd2f868f06f7d13d8e88b27'
  has: 604051809103906000f080158015
  says: the code deploys a contract with CREATE
  for:
  - what
- id: opnonce
  call: '0x45dca71aeb0ade9ebdd2f868f06f7d13d8e88b27'
  fn: nonce()(uint256)
  is: '0'
  says: no signed accessor operation has run here
  for:
  - what
- id: created
  nonce: '0x45dca71aeb0ade9ebdd2f868f06f7d13d8e88b27'
  is: 1
  says: the contract has deployed no identity contract
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x45dca71aeb0ade9ebdd2f868f06f7d13d8e88b27'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
  pattern: PQ-15
reviews:
- who: r-45dca71a-2, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-10, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified identity factory: constructUserIdentity, addAccessor and removeAccessor act only when
    the recovered signer equals the user named in the call, once, behind a one-time nonce: not a signature checked
    again later (not PQ-15), but the user''s own ECDSA signature is the only way in, with no owner and no caller
    check. The first author proposed a removal because the contract is unused (no identity created, nonce 0, no
    ETH); the first refuter showed that use decides nothing, so I sent it back (redo) for a migration notice. The
    second author filed PQ-21 entry-by-own-signature-only, INFORMATIONAL, a candidate on bytecode evidence with
    one question left (whether a created identity would give its user a direct path; none exists at the block).
    The second refuter agreed with every part.'
- who: "reader-10"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds at block 26438999: ecrecover call, user-equality and mismatch reverts, the three selectors, CREATE, nonce 0, no ETH; no other card for this address"
  claims: "de6e78b9a2024ef62199242d72b5c5abdf33f3d3710fdada1518624ad9b0d0c3"
related: []
---

## What happens

This factory creates a user's identity contract, and adds or removes its accessors, when the user's ECDSA signature matches. A user whose account takes real code recovers nothing and is refused. At the block it has created no identity, run no signed operation and holds no ETH.

## Evidence

- [Bytecode](https://etherscan.io/address/0x45dca71aeb0ade9ebdd2f868f06f7d13d8e88b27#code) recovers the signer and reverts unless it equals the user named in the call.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and a decompiler. constructUserIdentity (0xdb4ad99f), addAccessor (0x1bf38b28) and removeAccessor (0x15f2226e) each call an internal routine that calls the ecrecover precompile with all remaining gas and requires the recovered address to equal the user passed in the call ('User signature must be the same as signed message', 'User Signature not matched'), with a one-time nonce ('Wrong nonce'). constructUserIdentity then deploys the embedded identity contract with CREATE. The decompiled reading shows no check of the caller and no owner on these paths, so the user's signature is the only way in; under EIP-8151 a user whose account holds real code recovers no address and cannot act here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a signature checked again after another party relied on it: each recovery is acted on in the same call behind a one-time nonce, so this is not a rechecked signature.
- Ruled out: an unused implementation: the address is not a proxy target in the dossier and runs its own code.

### Questions

- Whether the child identity contracts give a user a direct call that does not need a signature (would make the accessor paths a lost shortcut rather than the only way in); the contract has created none at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
