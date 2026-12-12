---
id: contract-c05fe83f-signature-rechecked
format: 2
title: Escrow recovers a signed receipt only when the buyer claims, with ECDSA
status: candidate
severity: LOW
justification: A buyer's claim recovers the seller's receipt later by ECDSA; one live key upgrades the escrow after 12 hours, so LOW.
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xc05fe83f14b319931e36135ec0e79b64c2c1ba96'
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xf44f4dfdaaf683507e38065322a7752674f764c0af655f1aa01181ea2b73dacb.sol
  proxy_of: '0xc999be490f5993a39e443865686951aab172c45a'
  copies: 1
  family:
  upgradeable: 'yes'
  admin: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action: Announce a Repair set that checks a seller with real code through ERC-1271, and apply it before sellers migrate.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xc05fe83f14b319931e36135ec0e79b64c2c1ba96'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xc999be490f5993a39e443865686951aab172c45a'
  says: the EIP-1967 implementation slot points at the decompiled code
  for:
  - what
- id: admin-slot
  storage: '0xc05fe83f14b319931e36135ec0e79b64c2c1ba96'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  says: the EIP-1967 admin slot holds the account that can upgrade the proxy
  for:
  - notes
- id: claim
  bytecode: '0xc999be490f5993a39e443865686951aab172c45a'
  has: 457363726f773a206f6e6c792074686520627579657220636c61696d73
  says: 'the code holds the text "Escrow: only the buyer claims"'
  for:
  - what
  - evidence-1
- id: recover
  bytecode: '0xc999be490f5993a39e443865686951aab172c45a'
  has: a2a8918ca85bafe22016d0b997e4df60
  says: the escrow recovers signatures with ECDSA
  for:
  - what
  - evidence-1
- id: settle
  selector: '0xc999be490f5993a39e443865686951aab172c45a'
  fn: settle(address,uint256,uint256,uint256,bytes)
  says: sellers settle with a signed voucher
  for:
  - what
- id: admin-code
  code: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  is: contract
  says: the proxy's admin is a contract, not an end-of-life address
  for:
  - notes
- id: admin-live
  nonce: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  min: 1
  says: the admin keeps sending transactions, so it can act
  for:
  - notes
- id: admin-gated
  call: '0xc05fe83f14b319931e36135ec0e79b64c2c1ba96'
  fn: implementation()(address)
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: the proxy answers implementation() only to its admin, as a transparent proxy does
  for:
  - notes
- id: claim-looks-up-signer
  bytecode: '0xc999be490f5993a39e443865686951aab172c45a'
  has: 614438565b6159ec565b5090936001600160a01b038516915081156110725785926001600160a01b03610e8a613dd0565b168452600360205260408420835f5260205260405f20
  says: after recovering the receipt, claim reads the record kept under the buyer and the recovered signer (slot 3)
  for: [what, evidence-1, notes]
- id: settle-records-caller
  bytecode: '0xc999be490f5993a39e443865686951aab172c45a'
  has: 3389614d91565b905b82855260036020526040852060018060a01b0333165f52
  says: a seller's voucher function (0x38969482) checks the voucher with the caller and records it under the buyer and the caller
  for: [what, notes]
- id: admin-repair
  bytecode: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  has: 5265706169723a20616c726561647920616e6e6f756e636564
  says: 'the admin is a Repair contract that announces a new implementation before it applies it ("Repair: already announced")'
  for: [notes]
- id: repair-key
  call: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  fn: key()(address)
  is: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  says: one key, 0x594aa03b, announces the Repair contract's upgrade sets
  for: [notes]
- id: repair-not-ended
  call: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  fn: ended()(bool)
  is: false
  says: that key has not given up its power to announce repairs
  for: [notes]
- id: repair-key-eoa
  code: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  is: empty
  says: the repair key is an account without code
  for: [notes]
- id: repair-delay
  call: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  fn: DELAY()(uint256)
  is: 43200
  says: an announced Repair set can be applied 43,200 seconds (12 hours) later
  for: [justification, action, notes]
- id: repair-latest
  call: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  fn: LATEST()(uint256)
  is: 1830297600
  says: the key can announce sets until 1,830,297,600 (2028-01-01 UTC), after which ended() turns true
  for: [notes]
- id: repair-upgrades
  bytecode: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  has: 63278f794360e11b
  says: the Repair code builds the upgradeToAndCall call (0x278f7943 shifted left one bit is 0x4f1ef286)
  for: [justification, action, notes]
- id: repair-announce-key-only
  call: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  data: '0xecec5a55000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c05fe83f14b319931e36135ec0e79b64c2c1ba960000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c999be490f5993a39e443865686951aab172c45a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x1e629b72'
  says: an account other than the key cannot announce a set for this proxy
  for: [justification, notes]
- id: repair-key-no-tx
  nonce: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  is: 0
  says: the key has never sent a transaction, so it is presumed live
  for: [justification, notes]
- id: wired
  call: '0xc05fe83f14b319931e36135ec0e79b64c2c1ba96'
  fn: wired()(bool)
  is: true
  says: the escrow reads as wired to its marketplace at the block
  for: [what, notes]
- id: holds-no-token
  call: '0x7277e20423d62b5bc0511c2546b168a80c0b4633'
  fn: balanceOf(address)(uint256)
  args: ['0xc05fe83f14b319931e36135ec0e79b64c2c1ba96']
  is: 0
  says: the escrow holds none of its token (the token address is in the implementation's code) at the block
  for: [notes]
- id: lib-transfers
  bytecode: '0x41a61a884d4364559dd146bcad13eee4accbbce5'
  has: a9059cbb
  says: the library the escrow delegate-calls for claims holds the token transfer selector, so payouts happen there, not in the decompiled code
  for: [notes]
sources:
- who: parithosh:01a25a43-beea
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This escrow locks a buyer's deposit for a seller's work. A seller who redeems the buyer's voucher gets a record under the buyer and the seller. A buyer's claim carries the seller's signed receipt, recovered with ECDSA to find that record; if the seller's account has real code, the claim fails.

## Evidence

- The [decompiled claim](code/0xf44f4dfdaaf683507e38065322a7752674f764c0af655f1aa01181ea2b73dacb.sol) requires the buyer as caller, recovers a 65-byte signature and keys the payment by the recovered signer.

## Reviewer notes

### Mechanism

One tryRecover (0x59ec), called at pc 3679 in c23ef28b after require(buyer == CALLER) ("Escrow: only the buyer claims"); the recovered signer indexes mapping slot 3 [buyer][signer]. Other paths with vouchers and fund signatures (settle, 6eab61db "bad fund signature") reach the same recovery code. No ERC-1271. Transparent proxy, admin 0x4841eb2b (live, about 60 transactions). Same code as 0xbbe96e35 apart from immutables (token, library, court addresses). Holds nothing on Blockscout. The Repair admin 0x4841eb2b has one key, 0x594aa03b; only it announces a set (0xecec5a55: proxies, implementations, call data), and 43,200 s later anyone applies it (0x71c69668), which calls upgradeToAndCall on each proxy. Announcing closes when the key calls giveUp, at LATEST (2028-01-01), or seven days after its contest reports a takeover.

### Checks

- Header facts at block 26,590,000: a 794-byte proxy of 0xc999be49, admin 0x4841eb2b; neither address verified; value $0.
- Code compared byte by byte with its twin: differences only at immutable addresses and the metadata.

### History

- 2026-12-12: #2128: claim library (0x4c3b35a0) is 0x41a61a88, not 0x5a95da2d. Payout runs 0xa4546053 -> library 0x3beb2aca (same path as 0xbbe96e35); whom it pays is unread, no decompile. Escrow holds 0 token at the block.
- 2026-12-10: answered for #1122 by skylenet: the Repair wait is DELAY = 43,200 s (12 hours), not seven days; on a fork at block 26,590,000 the key announced a set, applying it before the wait reverted ("Repair: still waiting"), and after 43,201 s a stranger applied it and the proxy's implementation slot changed. A live key with a 12-hour wait is a simple update: LOW (table: protocol-change categories).
- 2026-12-10: read again for #1040 by skylenet: the Repair admin 0x4841eb2b has one key, 0x594aa03b; ended() is false.
- 2026-12-10: read for #1040 by skylenet: the receipt is the seller's. The implementation recovers ECDSA in one place, the claim (0x0e5f), which then reads slot 3 [buyer][recovered][id]; settle (0xc7b8f490) and 0x38969482 pass CALLER into the voucher check 0x4d91, and 0x38969482 records under [buyer][CALLER] (0x2d29, 0x2da0), so the recovered signer must be the seller who settled. PQ-15 stands. The proxy admin is a Repair contract (announce, wait, make); who drives it is the one question left, and it decides the rating.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment written from decompiled code, disassembly and Blockscout reads for issue #562.
### Questions

- What does library 0x3beb2aca (called from 0xa4546053) pay, and to whom? Not read: no decompile or verified source. It decides `impact` and `value.whose`.
- 2026-12-12: checked by casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1 (task #2006): the wide log check of the wiring replaced by wired(); the question stays open.
