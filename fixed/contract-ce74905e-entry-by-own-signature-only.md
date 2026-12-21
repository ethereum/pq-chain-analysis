---
id: contract-ce74905e-entry-by-own-signature-only
format: 2
title: Validators must announce before their account takes real code
status: candidate
severity: INFORMATIONAL
justification: Announcing needs the validator's ECDSA signature; a validator whose account takes real code can no
  longer announce.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce74905e51497b4add3639366708b821dcbcff96'
  label: 'Hyperlane: Validator Announce'
  code: decompiled
  code_url: code/0x3f9929b8730ae3885fdb2445ffd174c2fc8cac1d186c9bbe80fb0d25dc5439fd.sol
  copies: 1
  upgradeable: 'no'
  admin: '0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: Announce or re-announce validator storage locations before moving a validator's account to real code.
evidence_level: bytecode
checks:
- id: announce
  selector: '0xce74905e51497b4add3639366708b821dcbcff96'
  fn: announce(address,string,bytes)
  says: the code has the announce(address,string,bytes) function
  for:
  - action
  - justification
  - what
  - whose
- id: recover
  bytecode: '0xce74905e51497b4add3639366708b821dcbcff96'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the code calls precompile 0x01 with the gas left and reverts when the call fails
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tx
  tx: '0x627c1cc93ec4c5f188c43849bfbbef8d59bb38d287834ac12848af77c2eac086'
  to: '0xce74905e51497b4add3639366708b821dcbcff96'
  ok: true
  says: a validator's own announce call succeeded
  for:
  - evidence-1
  - justification
  - what
- id: own-sig
  call: '0xce74905e51497b4add3639366708b821dcbcff96'
  fn: announce(address,string,bytes)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - https://x
  - '0x93e8f7026d72866d8b0dc829bfe307bc6ef368f5f7b9f9dbd63d3fc5585a43b30a2639e47ed1852e3bb6dbec37987eb8b2f9b933d6beb373d8486429ead315e01c'
  is: true
  says: an announcement signed by the validator's own key succeeds (a throwaway key, the contract's digest)
  for:
  - what
- id: other-validator
  call: '0xce74905e51497b4add3639366708b821dcbcff96'
  fn: announce(address,string,bytes)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - https://x
  - '0x93e8f7026d72866d8b0dc829bfe307bc6ef368f5f7b9f9dbd63d3fc5585a43b30a2639e47ed1852e3bb6dbec37987eb8b2f9b933d6beb373d8486429ead315e01c'
  reverts_with: '!signature'
  says: the same signature naming another validator reverts with !signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ce74905e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-79, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Hyperlane-style ValidatorAnnounce (unverified; bytecode candidate): announce recovers the signer
    with ECDSA and requires it to be the named validator: PQ-21 (entry only by one''s own signature) INFORMATIONAL,
    was LOW. Corrected after the reviewer''s first rejection: the recovered-signer-must-equal-validator claim now
    rests on two simulated calls (a throwaway key''s own announcement succeeds, the same signature naming another
    validator reverts with !signature), and the unread ''Hyperlane'' word was removed from the title. Refuter agreed.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: announce recovers the signer and requires it to be the named validator: own-sig succeeds, other-validator reverts with !signature; fits PQ-21"
  claims: "2b511a4bcc77b441cc04bfdd8dab1ed915863f47f16d22a96dc7f1fbb8c124ce"
related: []
---

## What happens

Validators publish where their signatures are stored by calling announce with a signature over it. The code recovers the signer with the ECDSA precompile and requires it to be the named validator; a validator whose account takes real code can no longer announce.

## Evidence

- [A validator's own announce call](https://etherscan.io/tx/0x627c1cc93ec4c5f188c43849bfbbef8d59bb38d287834ac12848af77c2eac086) succeeded and recovered its address.

## Reviewer notes

### Mechanism

Selector 0x21f71781 (announce(address,string,bytes)) is in the runtime code, and its code calls precompile 0x01 (ecrecover) once. Earlier announcements already stored are kept; only new announcements need a signature. Read from unverified bytecode and a decompiler's output, so a lead rather than source.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A direct registration function: the decompiled code lists no function that registers the caller; unverified, so not proven.
- Ruled out: A fixed gas amount: the recovery call forwards gas with the GAS opcode, so no PQ-14 card.
- Ruled out: An ERC-1271 path: none seen in the decompiled code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
