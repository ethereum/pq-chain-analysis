---
id: contract-635c7e2d-fixed-signer
format: 2
title: 'Custody vault''s three fixed signers: two losing real-code accounts locks unlocks'
status: candidate
severity: INFORMATIONAL
justification: Two of three fixed signers taking real code stops every unlock; a third key keeps working.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x635c7e2de558a04a33525a9489045a7245281db7'
  code: decompiled
  code_url: code/0x1c3e9d6e5a7b00ae0729530d0198a5afb379ba7d871743db6015e49e76838a2c.sol
  copies: 3
  family: 42cce71fab3deffda1c9446981d7a261
  upgradeable: 'no'
value:
  usd: 3609
  basis: held
activity:
  txs_90d: 1233
impact: liveness
action: Keep two of the three signer keys without real code, or deploy a new vault and move custody before a second
  key migrates.
evidence_level: executed
checks:
- id: sig1
  bytecode: '0x635c7e2de558a04a33525a9489045a7245281db7'
  has: 696e76616c69642073696731
  says: the first signature must recover a listed signer ('invalid sig1')
  for:
  - evidence-2
  - justification
  - what
- id: sig2
  bytecode: '0x635c7e2de558a04a33525a9489045a7245281db7'
  has: 696e76616c69642073696732
  says: the second signature must recover a listed signer ('invalid sig2')
  for:
  - evidence-2
  - justification
  - what
- id: dup
  bytecode: '0x635c7e2de558a04a33525a9489045a7245281db7'
  has: 6475706c696361746520736967
  says: the two signers must differ ('duplicate sig')
  for:
  - evidence-2
  - justification
  - what
- id: s1
  call: '0x635c7e2de558a04a33525a9489045a7245281db7'
  fn: signerSet(address)(bool)
  args:
  - '0x7f669bfc0e8e58d7725428974e5d96d1aee59969'
  is: true
  says: 0x7f669bfc… is a signer
  for:
  - action
  - justification
  - what
- id: s2
  call: '0x635c7e2de558a04a33525a9489045a7245281db7'
  fn: signerSet(address)(bool)
  args:
  - '0xcf81afebda49f2be906efe9fb79da324ec8bf713'
  is: true
  says: 0xcf81afeb… is a signer
  for:
  - action
  - justification
  - what
- id: s3
  call: '0x635c7e2de558a04a33525a9489045a7245281db7'
  fn: signerSet(address)(bool)
  args:
  - '0x2bdb56ed15daa309036865f9972013ebe76c6c57'
  is: true
  says: 0x2bdb56ed… is a signer
  for:
  - action
  - justification
  - what
- id: c1
  code: '0x7f669bfc0e8e58d7725428974e5d96d1aee59969'
  is: empty
  says: signer 1 has no code
  for:
  - action
- id: c2
  code: '0xcf81afebda49f2be906efe9fb79da324ec8bf713'
  is: empty
  says: signer 2 has no code
  for:
  - action
- id: c3
  code: '0x2bdb56ed15daa309036865f9972013ebe76c6c57'
  is: empty
  says: signer 3 has no code
  for:
  - action
- id: tx
  tx: '0x295bb0957df885632fb9796c98ef28bc968f154bb3a6d6867674964713ec832a'
  to: '0x635c7e2de558a04a33525a9489045a7245281db7'
  ok: true
  says: the replayed unlock calls this vault directly and succeeded
  for:
  - evidence-1
- id: replay-8151
  replay: '0x295bb0957df885632fb9796c98ef28bc968f154bb3a6d6867674964713ec832a'
  run: eip8151
  ok: true
  says: the unlock passes under EIP-8151 when nobody migrates
  for:
  - evidence-1
  - what
- id: replay-code
  replay: '0x295bb0957df885632fb9796c98ef28bc968f154bb3a6d6867674964713ec832a'
  run: eip8151_signer_code
  ok: false
  says: it reverts once signer 0xcf81afeb… has real code
  for:
  - evidence-1
  - justification
  - what
- id: replay-deleg
  replay: '0x295bb0957df885632fb9796c98ef28bc968f154bb3a6d6867674964713ec832a'
  run: eip8151_signer_delegated
  ok: true
  says: it passes when that signer has only an EIP-7702 delegation
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-635c7e2d, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 2-of-3 wallet: three fixed signers, no function replaces them; a real unlock passes
    under EIP-8151 today and reverts once one signer has real code (passes with an EIP-7702 delegation). The fixed
    admin is not a signer (it only sweeps stake ETH and extends time locks). Re-rated HIGH to INFORMATIONAL, PQ-17.
    Candidate (bytecode; the registry dependency the old card named is a question). Refuter agreed with no objection.'
related: []
---

## What happens

This vault completes an unlock request only with two different signatures from its three signer keys, which no function replaces. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. If two of three move, no unlock completes.

## Evidence

- [An unlock](https://etherscan.io/tx/0x295bb0957df885632fb9796c98ef28bc968f154bb3a6d6867674964713ec832a) passes under EIP-8151 and reverts when one of its signers has real code.
- [Bytecode](https://etherscan.io/address/0x635c7e2de558a04a33525a9489045a7245281db7#code): completion reverts with 'invalid sig1', 'invalid sig2' or 'duplicate sig'.

## Reviewer notes

### Mechanism

Runtime (5,715 bytes, unverified). 0x3b3d5b88(bytes32 id, v1, r1, s1, v2, r2, s2), sent by the constant primary 0x4c2f150f…5346, completes a pending request: it recovers two signatures through STATICCALLs to 0x01 that forward all gas, requires each recovered address to be in the signerSet mapping (slot 1; reverts 'invalid sig1' / 'invalid sig2') and the two to differ ('duplicate sig'), then pays out with a CALL. aa19ab62 opens requests (1 ETH stake unless the primary calls), a5ee79d3 lets the primary extend a time lock, and 1a9df46b lets the primary sweep this contract's ETH. Every single-byte write to storage in the runtime is to a request's flag in the slot-2 mapping; none writes signerSet, so the three signers set at deployment stay. The runtime has no DELEGATECALL and no proxy slot.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a signature another party relied on: the signers sign at completion, and the same call checks it.
- Ruled out: a direct-call alternative for signers: completion checks only signatures; the primary relays them, and no caller check replaces them.
- Ruled out: a fixed gas amount: both recoveries forward all remaining gas, and the unlock passes under EIP-8151 with nobody migrated.
- Ruled out: copies: 3 addresses run this code; this card covers this address, which received 1,233 calls in the 90 days to the block.

### Questions

- Which wallets or registry trust this vault as custodian, and how much do they hold? The earlier note named a registry 0xd934…b023 and a clone wallet 0xb859…698c, but their full addresses are not in this dossier, so no check here backs them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
