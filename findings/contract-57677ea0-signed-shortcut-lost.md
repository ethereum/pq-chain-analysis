---
id: contract-57677ea0-signed-shortcut-lost
format: 2
title: SafetyToken holders whose accounts take real code lose delegation by signature
status: candidate
severity: INFORMATIONAL
justification: 'A notice: only the signed delegation is lost; the holder''s own delegate call still works.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x57677ea04ba58529fbf4ca8e5e860b37d33e88b4'
  code: bytecode
  code_url: https://etherscan.io/address/0x57677ea04ba58529fbf4ca8e5e860b37d33e88b4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0e58619510a9fb77b45e317f2298939832cfd235'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Tell holders to delegate with their own delegate call before moving their accounts to real code; signing
  will stop working.
evidence_level: bytecode
checks:
- id: name
  call: '0x57677ea04ba58529fbf4ca8e5e860b37d33e88b4'
  fn: name()(string)
  is: SafetyToken
  says: the token's own name() answers SafetyToken
  for:
  - what
- id: supply
  call: '0x57677ea04ba58529fbf4ca8e5e860b37d33e88b4'
  fn: totalSupply()(uint256)
  is: 11919874999999999999999987
  says: the supply is not zero, so there are votes to delegate
  for:
  - what
  - whose
- id: sigsel
  selector: '0x57677ea04ba58529fbf4ca8e5e860b37d33e88b4'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the delegation-by-signature entry
  for:
  - evidence-1
  - what
- id: directsel
  selector: '0x57677ea04ba58529fbf4ca8e5e860b37d33e88b4'
  fn: delegate(address)
  says: the code has the direct delegate entry
  for:
  - what
- id: no1271
  selector: '0x57677ea04ba58529fbf4ca8e5e860b37d33e88b4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature entry or call
  for:
  - evidence-1
  - what
- id: nopause
  selector: '0x57677ea04ba58529fbf4ca8e5e860b37d33e88b4'
  fn: paused()
  absent: true
  says: the code has no paused() function
  for:
  - what
- id: recover
  bytecode: '0x57677ea04ba58529fbf4ca8e5e860b37d33e88b4'
  has: 5afa158015
  says: the code makes one STATICCALL with all remaining gas whose result is read from memory, the shape of an ecrecover
    call
  for:
  - evidence-1
- id: validsig
  call: '0x57677ea04ba58529fbf4ca8e5e860b37d33e88b4'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000d1e'
  - 0
  - 4102444800
  - 28
  - '0x4e8b0d7bde543869f75723931770cd2f724d65bbff789145aab0a64f19457b61'
  - '0x3465113a88eed72dc5493ea890d4b08631edac01e56ada8af665d807d47d62e0'
  is: ''
  says: a fresh valid signature from a throwaway key is accepted from any caller today
  for:
  - what
- id: bound
  call: '0x57677ea04ba58529fbf4ca8e5e860b37d33e88b4'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000d1e'
  - 0
  - 4102444800
  - 28
  - '0x4e8b0d7bde543869f75723931770cd2f724d65bbff789145aab0a64f19457b61'
  - '0x3465113a88eed72dc5493ea890d4b08631edac01e56ada8af665d807d47d62e0'
  override:
    '0x57677ea04ba58529fbf4ca8e5e860b37d33e88b4':
      stateDiff:
        '0x8302eae2ea098b3a34fa3aaa8b88d167dd4edf14394250435ad1c64b472ae95d': '0x0000000000000000000000000000000000000000000000000000000000000005'
  reverts_with: 'Safety::delegateBySig: invalid nonce'
  says: with that key's stored nonce set to 5, the same signature reverts on its nonce, so the contract uses the
    key the signature recovers
  for:
  - what
- id: badrec
  call: '0x57677ea04ba58529fbf4ca8e5e860b37d33e88b4'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000d1e'
  - 0
  - 4102444800
  - 29
  - '0x4e8b0d7bde543869f75723931770cd2f724d65bbff789145aab0a64f19457b61'
  - '0x3465113a88eed72dc5493ea890d4b08631edac01e56ada8af665d807d47d62e0'
  reverts_with: 'Safety::delegateBySig: invalid signature'
  says: when the recovery returns nothing the signed path reverts
  for:
  - action
  - justification
- id: expiry
  call: '0x57677ea04ba58529fbf4ca8e5e860b37d33e88b4'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000d1e'
  - 0
  - 1
  - 28
  - '0x4e8b0d7bde543869f75723931770cd2f724d65bbff789145aab0a64f19457b61'
  - '0x3465113a88eed72dc5493ea890d4b08631edac01e56ada8af665d807d47d62e0'
  reverts_with: 'Safety::delegateBySig: signature expired'
  says: an expiry in the past reverts, so the path has an expiry check that a future one passes
  for:
  - what
- id: holder
  call: '0x57677ea04ba58529fbf4ca8e5e860b37d33e88b4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0E58619510a9FB77b45e317F2298939832CFd235'
  is: 8922850610190708112768090
  says: this account holds tokens
  for:
  - whose
- id: direct
  call: '0x57677ea04ba58529fbf4ca8e5e860b37d33e88b4'
  fn: delegate(address)()
  args:
  - '0x0000000000000000000000000000000000000d1e'
  from: '0x0E58619510a9FB77b45e317F2298939832CFd235'
  is: ''
  says: that holder delegates by its own call, with no signature, and it succeeds
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-57677ea0, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-86, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19, INFORMATIONAL (was LOW): unverified token whose delegateBySig recovers the signer with
    ECDSA (the bound check ties the recovered key to the account whose nonce is read; no isValidSignature entry
    in the code); a holder''s own delegate call still works; the signed path is live (a fresh signature passes nonce
    and expiry; no paused() function). Evidence: bytecode (unverified code), a candidate. Reader correction after
    the reviewer''s rejection (unproven): the sentence ''asks no ERC-1271 contract'' was narrowed to the absent
    selector and the bound check, and the stub check (which reverts on the nonce first) was dropped; the refuter
    agreed on the draft before that edit, with no objections.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Narrowed claims hold: sigsel/directsel present, no1271 selector absent, validsig/bound/expiry show a live ECDSA path keyed to the recovered signer, direct delegate works from a holder; PQ-19 fits."
  claims: "96f1d353ea2893fce254cb9d14e1b568f5f10f200b74ef62304b4368282a18ac"
related: []
---

## What happens

SafetyToken accepts a vote delegation by an ECDSA signature or by the holder's own call. Its code has no ERC-1271 isValidSignature entry, so a holder whose account takes real code can no longer use it. The path is live today: a fresh signature passes its nonce and expiry checks.

## Evidence

- [Bytecode](https://etherscan.io/address/0x57677ea04ba58529fbf4ca8e5e860b37d33e88b4#code) has the delegation-by-signature entry and no ERC-1271 call.

## Reviewer notes

### Mechanism

bound shows the signature's recovered key is the account whose nonce is read; no1271 shows no isValidSignature entry; badrec shows a failed recovery reverts; validsig and expiry show the live guards.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 branch: no1271 shows no isValidSignature entry.
- Ruled out: pause: nopause shows no paused() function.
- Ruled out: direct path: direct shows delegate works from a holder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
