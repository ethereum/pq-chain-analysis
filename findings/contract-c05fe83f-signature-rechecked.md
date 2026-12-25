---
id: contract-c05fe83f-signature-rechecked
format: 2
title: Escrow recovers a signed receipt only when the buyer claims, with ECDSA
status: confirmed
severity: HIGH
justification: "A buyer's claim fails if the seller takes real code; the escrow admin can upgrade, but the buyer loses without it."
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
impact: funds-loss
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
- id: payout-lib-call
  bytecode: '0xc999be490f5993a39e443865686951aab172c45a'
  has: 631df5956560e11b
  says: the payout wrapper builds the library function id 0x3beb2aca for its delegatecall (0x1df59565 shifted left 225 bits)
  for: [what, notes]
- id: payout-dispatch
  bytecode: '0x41a61a884d4364559dd146bcad13eee4accbbce5'
  has: 633beb2aca
  says: the library dispatches 0x3beb2aca to its payout function
  for: [what, notes]
- id: payout-transfer
  bytecode: '0x41a61a884d4364559dd146bcad13eee4accbbce5'
  has: 63a9059cbb60e01b
  says: the payout function builds the ERC-20 transfer selector (shifted) and calls the token with it
  for: [what, evidence-2, notes]
- id: payout-slashed
  bytecode: '0x41a61a884d4364559dd146bcad13eee4accbbce5'
  has: 136b25476a2466f0fb94a4b47efc10605e921d535c181164619201013cba3556
  says: the payout emits Slashed(address,address,bytes32,uint256,uint256,uint256), whose topic0 this constant is
  for: [notes]
- id: payout-needs-claim
  call: '0xc05fe83f14b319931e36135ec0e79b64c2c1ba96'
  data: '0xa4546053000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000000000008'
  reverts_with: 'Escrow: no such claim'
  says: a payout whose fields no recorded claim matches is refused, so a recorded claim opens every payout
  for: [what, notes]
- id: no-1271
  bytecode: '0xc999be490f5993a39e443865686951aab172c45a'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 selector literal
  for: [what, notes]
- id: no-1271-shift
  bytecode: '0xc999be490f5993a39e443865686951aab172c45a'
  has: 630b135d3f60e11b
  absent: true
  says: nor is that selector built by a shift
  for: [notes]
- id: lib-no-1271
  bytecode: '0x41a61a884d4364559dd146bcad13eee4accbbce5'
  has: 1626ba7e
  absent: true
  says: the claim library holds no ERC-1271 selector literal
  for: [what, notes]
- id: lib-no-1271-shift
  bytecode: '0x41a61a884d4364559dd146bcad13eee4accbbce5'
  has: 630b135d3f60e11b
  absent: true
  says: nor is that selector built by a shift there
  for: [notes]
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a271b9-5e2a-731b-b70e-9d6a5cea7cc2, amp"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all checks re-ran ok at the block; the payout bytecode checks plus the dummy call settle the payout path, the Repair key checks settle the 12-hour upgrade"
  claims: "a1bdf6fb338c7586dd264b8057507ea870ff0e89a680279a98d8e468f076e42c"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim needs the buyer as caller and keys the record by the recovered seller (claim, claim-looks-up-signer); the buyer loses and only the seller's code could vouch"
  claims: "30b0ee12859e389664815d10c031d9917d4d2b59512a21e1763cadd20713580b"
- who: "skylenet:T-01a2ad7c-f654-72bb-9dea-84f2dfbda86e, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran at block 26,590,000: same code as its twin apart from immutables; the buyer's claim needs the seller's ECDSA receipt and fails once the seller's account has code; the live Repair key can upgrade. HIGH under R4 holds."
  claims: "24096907bf7111b253665d4aec87dae34d2a576bf9a4062830be23abd1b35c4c"
related: []
---

## What happens

The escrow holds a buyer's deposit for a seller's work; the buyer's claim recovers the seller's receipt, so a seller whose account takes code first makes it fail. Neither amended rule helps: only the seller's own code could vouch, which the buyer cannot force, and warming it changes only the price.

## Evidence

- The [decompiled claim](code/0xf44f4dfdaaf683507e38065322a7752674f764c0af655f1aa01181ea2b73dacb.sol) requires the buyer as caller, recovers a 65-byte signature and keys the payment by the recovered signer.
- The [decompiled payout library](code/1d81853cb23bce075ce85a158b5ddd4d63db10f9dd4d64b02d2c3a103a41893a.sol) pays the token once the window closes and emits Slashed.

## Reviewer notes

### Mechanism

One tryRecover (0x59ec) at pc 3679 in c23ef28b, after require(buyer == CALLER) ("Escrow: only the buyer claims"); the recovered signer indexes mapping slot 3 [buyer][signer]. Settle's voucher path (6eab61db) reaches the same recovery. The payout (0xa4546053) delegatecalls library 0x3beb2aca with the token constant 0x7277e204, the caller's two address words and seven amount words; the library requires a recorded claim to match the digest ("Escrow: no such claim"), the record's epoch (uint64 at bits 136) to equal the call's, and now to be past the deadline ("Escrow: the backer may still answer"), marks the claim answered and lowers its uint32 open-claim count (bits 200), then settles the records' balances or transfers the token to the call's second address, emitting Slashed. So the payment a recorded claim opens relies on the seller's receipt: with the seller's account under code the claim cannot be recorded and no payout opens. Transparent proxy, admin 0x4841eb2b (live); same code as 0xbbe96e35 apart from immutables. The Repair admin's one key 0x594aa03b announces a set; 43,200 s later anyone applies it by upgradeToAndCall; announcing closes on giveUp, at LATEST (2028-01-01), or seven days after a takeover report.

Rated HIGH (R4, the owner, 2026-12-25): the buyer loses the claim without the update.

### Checks

- Header facts at block 26,590,000: a 794-byte proxy of 0xc999be49, admin 0x4841eb2b; neither address verified; value $0.
- Code compared byte by byte with its twin: differences only at immutable addresses and the metadata.
- Blockscout: the escrow's only incoming transaction is its setup's wire, at block 26,577,011; it has sent none (nonce 1).

### History

- 2026-12-14: settled for #2435 by skylenet:T-01a271b9-5e2a-731b-b70e-9d6a5cea7cc2: payout answered (pays the token to the call's address, on a recorded claim, after the answer window); impact funds-loss; confirmed, LOW kept.
- 2026-12-12: #2128: the claim library is 0x41a61a88; the payout path matches 0xbbe96e35's.
- 2026-12-10: #1122: the Repair wait is DELAY = 43,200 s, not seven days; on a fork at the block the key announced a set, applying it early reverted ("Repair: still waiting"), and after 43,201 s a stranger applied it. A live key with a 12-hour wait is a simple update: LOW.
- 2026-12-10: #1040: the Repair admin 0x4841eb2b has one key, 0x594aa03b; ended() is false.
- 2026-12-10: #1040: the receipt is the seller's; the recovered signer must be the seller who settled. PQ-15 stands.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment written from decompiled code for issue #562.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
- 2026-12-25: re-rated LOW to HIGH (R4, the owner, 2026-12-25): the buyer loses the claim without the update.

