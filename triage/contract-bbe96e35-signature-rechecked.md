---
id: contract-bbe96e35-signature-rechecked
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
  address: '0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b'
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xf64df5bd8c9bfe67c6a057bd165c4e653d968c48de0e80d885d7446aa23ee6a3.sol
  proxy_of: '0x3ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1'
  copies: 1
  family:
  upgradeable: 'yes'
  admin: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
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
  storage: '0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x3ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1'
  says: the EIP-1967 implementation slot points at the decompiled code
  for:
  - what
- id: admin-slot
  storage: '0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  says: the EIP-1967 admin slot holds the account that can upgrade the proxy
  for:
  - notes
- id: claim
  bytecode: '0x3ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1'
  has: 457363726f773a206f6e6c792074686520627579657220636c61696d73
  says: 'the code holds the text "Escrow: only the buyer claims"'
  for:
  - what
  - evidence-1
- id: recover
  bytecode: '0x3ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1'
  has: a2a8918ca85bafe22016d0b997e4df60
  says: the escrow recovers signatures with ECDSA
  for:
  - what
  - evidence-1
- id: settle
  selector: '0x3ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1'
  fn: settle(address,uint256,uint256,uint256,bytes)
  says: sellers settle with a signed voucher
  for:
  - what
- id: admin-code
  code: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  is: contract
  says: the proxy's admin is a contract, not an end-of-life address
  for:
  - notes
- id: admin-live
  nonce: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  min: 1
  says: the admin keeps sending transactions, so it can act
  for:
  - notes
- id: admin-gated
  call: '0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b'
  fn: implementation()(address)
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: the proxy answers implementation() only to its admin, as a transparent proxy does
  for:
  - notes
- id: claim-looks-up-signer
  bytecode: '0x3ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1'
  has: 614438565b6159ec565b5090936001600160a01b038516915081156110725785926001600160a01b03610e8a613dd0565b168452600360205260408420835f5260205260405f20
  says: after recovering the receipt, claim reads the record kept under the buyer and the recovered signer (slot 3)
  for: [what, evidence-1, notes]
- id: settle-records-caller
  bytecode: '0x3ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1'
  has: 3389614d91565b905b82855260036020526040852060018060a01b0333165f52
  says: a seller's voucher function (0x38969482) checks the voucher with the caller and records it under the buyer and the caller
  for: [what, notes]
- id: admin-repair
  bytecode: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  has: 5265706169723a20616c726561647920616e6e6f756e636564
  says: 'the admin is a Repair contract that announces a new implementation before it applies it ("Repair: already announced")'
  for: [notes]
- id: repair-key
  call: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  fn: key()(address)
  is: '0x594aa03b18762051377f78cdb173b3fc3f95caac'
  says: one key, 0x594aa03b, announces the Repair contract's upgrade sets
  for: [notes]
- id: repair-not-ended
  call: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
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
  call: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  fn: DELAY()(uint256)
  is: 43200
  says: an announced Repair set can be applied 43,200 seconds (12 hours) later
  for: [justification, action, notes]
- id: repair-latest
  call: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  fn: LATEST()(uint256)
  is: 1830297600
  says: the key can announce sets until 1,830,297,600 (2028-01-01 UTC), after which ended() turns true
  for: [notes]
- id: repair-upgrades
  bytecode: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  has: 63278f794360e11b
  says: the Repair code builds the upgradeToAndCall call (0x278f7943 shifted left one bit is 0x4f1ef286)
  for: [justification, action, notes]
- id: repair-announce-key-only
  call: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  data: '0xecec5a55000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000bbe96e353fa7c678c38b3f8586fa4a3de0b32c0b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000003ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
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
  call: '0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b'
  fn: wired()(bool)
  is: true
  says: the escrow reads as wired to its marketplace at the block
  for: [what, notes]
- id: token-held
  call: '0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c'
  fn: balanceOf(address)(uint256)
  args: ['0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b']
  is: 0
  says: the escrow holds none of the token its code pays and collects in (0xe1ee4f0b)
  for: [notes]
- id: token-in-code
  bytecode: '0x3ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1'
  has: e1ee4f0b0f9bea64883cc496df2da568c7f88e5c
  says: that token address is the one the implementation's transfers name
  for: [notes]
- id: claim-library
  bytecode: '0x3ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1'
  has: 5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1
  says: the implementation delegates its claim bookkeeping (0x4c3b35a0) to library 0x5a95da2d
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

- The [decompiled claim](code/0xf64df5bd8c9bfe67c6a057bd165c4e653d968c48de0e80d885d7446aa23ee6a3.sol) requires the buyer as caller, recovers a 65-byte signature and keys the payment by the recovered signer.

## Reviewer notes

### Mechanism

One tryRecover (0x59ec), called at pc 3679 in c23ef28b after require(buyer == CALLER) ("Escrow: only the buyer claims"); the recovered signer indexes mapping slot 3 [buyer][signer]. Other paths with vouchers and fund signatures (settle, 6eab61db "bad fund signature") reach the same recovery code. No ERC-1271. Transparent proxy, admin 0x42166ee1 (live, about 60 transactions). Same code as 0xc05fe83f apart from immutables (token, library, court addresses). Holds nothing on Blockscout. The Repair admin 0x42166ee1 has one key, 0x594aa03b; only it announces a set (0xecec5a55: proxies, implementations, call data), and 43,200 s later anyone applies it (0x71c69668), which calls upgradeToAndCall on each proxy. Announcing closes when the key calls giveUp, at LATEST (2028-01-01), or seven days after its contest reports a takeover.

### Checks

- Header facts at block 26,590,000: a 794-byte proxy of 0x3ddd2e1f, admin 0x42166ee1; neither address verified; value $0.
- Code compared byte by byte with its twin: differences only at immutable addresses and the metadata.

### History

- 2026-12-12: #2128: read the library: the claim only records; escrow holds 0 token at the block; the payout function and its recipient stay unread, question sharpened.
- 2026-12-10: answered for #1122 by skylenet: the Repair wait is DELAY = 43,200 s (12 hours), not seven days; on a fork at block 26,590,000 the key announced a set, applying it before the wait reverted ("Repair: still waiting"), and after 43,201 s a stranger applied it and the proxy's implementation slot changed. A live key with a 12-hour wait is a simple update: LOW (table: protocol-change categories).
- 2026-12-10: read again for #1040 by skylenet: the Repair admin 0x42166ee1 has one key, 0x594aa03b; ended() is false.
- 2026-12-10: read for #1040 by skylenet: the receipt is the seller's. The implementation recovers ECDSA in one place, the claim (0x0e5f), which then reads slot 3 [buyer][recovered][id]; settle (0xc7b8f490) and 0x38969482 pass CALLER into the voucher check 0x4d91, and 0x38969482 records under [buyer][CALLER] (0x2d29, 0x2da0), so the recovered signer must be the seller who settled. PQ-15 stands. The proxy admin is a Repair contract (announce, wait, make); who drives it is the one question left, and it decides the rating.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
### Questions

- A buyer's claim (library 0x5a95da2d, function 0x4c3b35a0) records a claim on a backer's deposit and emits one event; the library region of that function holds no transfer. Another library function (0x3beb2aca, the escrow's 0xa4546053) checks a record, marks it answered, lowers the open-claim count and, when the deposit's epoch matches, moves balances between accounts or sends token; who gains and loses, and whether the buyer relies on it, is not read. It decides `impact` and `value.whose`. The escrow held 0 of its token at the block, so no balance is at stake there.
