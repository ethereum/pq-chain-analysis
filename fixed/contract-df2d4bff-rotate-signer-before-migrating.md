---
id: contract-df2d4bff-rotate-signer-before-migrating
format: 2
title: Seaport zone signer must be replaced before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the zone's controller owner can replace
  it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf2d4bffec010debd302674c9fb9cda99bb5e852'
  code: decompiled
  code_url: code/0xf9726f499a2b64601491973bf78a4e163e5bf7dc270071d8a3c0d0b0a4581631.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 570
impact: liveness
action: Add a new signer with the controller's updateSigner and retire 0xbe51166c before that account takes real
  code.
evidence_level: bytecode
checks:
- id: sel-validate
  bytecode: '0xdf2d4bffec010debd302674c9fb9cda99bb5e852'
  has: 6317b1f942
  says: validateOrder is in the dispatcher
  for:
  - what
- id: ecrec
  bytecode: '0xdf2d4bffec010debd302674c9fb9cda99bb5e852'
  has: 60015afa
  says: the zone calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: ctl
  bytecode: '0xdf2d4bffec010debd302674c9fb9cda99bb5e852'
  has: 7f00000000000000000000000052ab955817116ac51ccb2179d92ada4d672717a233
  says: the zone compares the caller with controller 0x52ab9558
  for:
  - evidence-1
- id: zone-gate
  call: '0xdf2d4bffec010debd302674c9fb9cda99bb5e852'
  fn: updateSigner(address,bool)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - true
  from: '0x0000000000000000000000000000000000001234'
  reverts: true
  says: the zone refuses updateSigner from another caller
  for:
  - evidence-1
- id: signer
  call: '0x52ab955817116ac51ccb2179d92ada4d672717a2'
  fn: getActiveSigners(address)(address[])
  args:
  - '0xdf2d4bffec010debd302674c9fb9cda99bb5e852'
  is:
  - '0xbe51166ce403686d165675c1fd9c465b2948d1ed'
  says: one active signer at the block
  for:
  - action
  - justification
  - what
- id: signer-eoa
  code: '0xbe51166ce403686d165675c1fd9c465b2948d1ed'
  is: empty
  says: the signer has no code
  for:
  - what
- id: owner
  call: '0x52ab955817116ac51ccb2179d92ada4d672717a2'
  fn: ownerOf(address)(address)
  args:
  - '0xdf2d4bffec010debd302674c9fb9cda99bb5e852'
  is: '0xece4a9d905eabfb3962fd4447da93559224911ee'
  says: the zone's owner on the controller
  for:
  - action
  - evidence-2
- id: owner-eoa
  code: '0xece4a9d905eabfb3962fd4447da93559224911ee'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: rotate-owner
  call: '0x52ab955817116ac51ccb2179d92ada4d672717a2'
  fn: updateSigner(address,address,bool)()
  args:
  - '0xdf2d4bffec010debd302674c9fb9cda99bb5e852'
  - '0x000000000000000000000000000000000000dead'
  - true
  from: '0xece4a9d905eabfb3962fd4447da93559224911ee'
  is: []
  says: the owner can add a signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-other
  call: '0x52ab955817116ac51ccb2179d92ada4d672717a2'
  fn: updateSigner(address,address,bool)()
  args:
  - '0xdf2d4bffec010debd302674c9fb9cda99bb5e852'
  - '0x000000000000000000000000000000000000dead'
  - true
  from: '0x0000000000000000000000000000000000001234'
  reverts: true
  says: another caller cannot
  for:
  - action
  - evidence-2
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
- who: r-df2d4bff, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified zone: its signer is replaceable by the controller 0x52ab9558, whose owner 0xece4a9d9
    (a plain account) can add a replacement signer; the zone refuses updateSigner from anyone else. Moved to rotate-signer-before-migrating
    (PQ-17 family), INFORMATIONAL. Refuter agreed.'
related: []
---

## What happens

This Seaport zone approves an order only with an ECDSA signature from an active signer in its list; one signer is active at the block. Once that signer takes real code, orders using the zone fail until the controller owner adds another signer. An EIP-7702 delegation keeps working.

## Evidence

- The [runtime code](https://etherscan.io/address/0xdf2d4bffec010debd302674c9fb9cda99bb5e852#code) recovers the signer with ecrecover and takes updateSigner only from controller 0x52ab9558.
- On the [controller](https://etherscan.io/address/0x52ab955817116ac51ccb2179d92ada4d672717a2#code), the zone's owner can call updateSigner; another caller reverts.

## Reviewer notes

### Mechanism

Unverified. validateOrder/authorizeOrder (0x17b1f942, 0x01e4d72a) parse the zone extra data (SIP-7 format, substandard checks, expiry), recover the signer with a STATICCALL to 0x01 and require it active in a mapping. The fallback decodes updateSigner(address,bool) (0xf460590b, matched by adding 0x0b9fa6f5) and jumps to 0x0245, where CALLER must equal the controller constant 0x52ab9558 or it reverts with 0x6d5769be. The controller's updateSigner(zone,signer,active) succeeds from the zone owner 0xece4a9d9 (an account without code, nonce 51) and reverts for another caller. getActiveSigners lists one signer, 0xbe51166c, without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old claim that no function writes the signers: the controller's updateSigner does, gated by the zone owner.
- Ruled out: an ERC-1271 path for a signer with code: the zone compares the recovered address with its signer list only.
- Ruled out: locked funds: the zone holds no ETH; makers can still cancel orders on Seaport.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
