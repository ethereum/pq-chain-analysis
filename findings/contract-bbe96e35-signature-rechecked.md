---
id: contract-bbe96e35-signature-rechecked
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
impact: funds-loss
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
- id: payout-lib-call
  bytecode: '0x3ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1'
  has: 631df5956560e11b
  says: the payout wrapper builds the library function id 0x3beb2aca for its delegatecall (0x1df59565 shifted left 225 bits)
  for: [what, notes]
- id: payout-dispatch
  bytecode: '0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1'
  has: 633beb2aca
  says: the library dispatches 0x3beb2aca to its payout function
  for: [what, notes]
- id: payout-transfer
  bytecode: '0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1'
  has: 63a9059cbb60e01b
  says: the payout function builds the ERC-20 transfer selector (shifted) and calls the token with it
  for: [what, evidence-2, notes]
- id: payout-slashed
  bytecode: '0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1'
  has: 136b25476a2466f0fb94a4b47efc10605e921d535c181164619201013cba3556
  says: the payout emits Slashed(address,address,bytes32,uint256,uint256,uint256), whose topic0 this constant is
  for: [notes]
- id: payout-needs-claim
  call: '0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b'
  data: '0xa4546053000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000000000008'
  reverts_with: 'Escrow: no such claim'
  says: a payout whose fields no recorded claim matches is refused, so a recorded claim opens every payout
  for: [what, notes]
- id: no-1271
  bytecode: '0x3ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 selector literal
  for: [what, notes]
- id: no-1271-shift
  bytecode: '0x3ddd2e1f5f3e96b651bb16ec0b55c7ec440e4af1'
  has: 630b135d3f60e11b
  absent: true
  says: nor is that selector built by a shift
  for: [notes]
- id: lib-no-1271
  bytecode: '0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1'
  has: 1626ba7e
  absent: true
  says: the claim library holds no ERC-1271 selector literal
  for: [what, notes]
- id: lib-no-1271-shift
  bytecode: '0x5a95da2d3e06a29c4d7c2d08f9b1211e61a212c1'
  has: 630b135d3f60e11b
  absent: true
  says: nor is that selector built by a shift there
  for: [notes]
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
- id: claim-passes
  call: '0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b'
  data: '0xc23ef28b000000000000000000000000b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b10000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000016345785d8a0000000000000000000000000000000000000000000000000000016345785d8a00000000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000006b280fab00000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002200000000000000000000000000000000000000000000000000000000000000041b29fea3fd19f0935cfea2f08e8a38da71c26a8ffd4117cd0f73c7bb45fabc8bc389e73ed577ad1e4e0dec8e2d0e2f61e08120412082174592ae2ec6af655122c1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1'
  override: &id001
    '0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b':
      stateDiff:
        '0x38b453a743f035d39c46c0dd080b326ea1bc631b1d4c3d63b16d738a1c6db07a': '0x000005006b18cd07000000056bc75e2d63100000000000000de0b6b3a7640000'
        '0x70d6377031856cc64111db81293b66e92d588ebdaa7d99f0d7fe303ed39e9339': '0x0000000000000000000000000000010000000000000000000de0b6b3a7640000'
  is: 0x
  says: with planted records, the buyer's claim passes on a test seller's receipt
  for:
  - what
  - justification
  - notes
- id: claim-refused
  call: '0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b'
  data: '0xc23ef28b000000000000000000000000b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b10000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000016345785d8a0000000000000000000000000000000000000000000000000000016345785d8a00000000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000006b280fab00000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000000410000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000105000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1'
  override: *id001
  reverts_with: 'Escrow: bad bill signature'
  says: 'the same claim is refused when the signature recovers to nobody, as for a seller with real code: "Escrow: bad bill signature"'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: payout
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x82ad56cb000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000002e0000000000000000000000000e1ee4f0b0f9bea64883cc496df2da568c7f88e5c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b100000000000000000000000000000000000000000000000000000000000000000000000000000000bbe96e353fa7c678c38b3f8586fa4a3de0b32c0b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000124a45460530000000000000000000000001fcd51eeec1d99e674658b49d5a7cb9f3a7f5a2c000000000000000000000000b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b10000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000016345785d8a00000000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000006b18c98300000000000000000000000000000000000000000000000000000000000000000000000000000000e1ee4f0b0f9bea64883cc496df2da568c7f88e5c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b100000000000000000000000000000000000000000000000000000000'
  from: '0xb1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1b1'
  override:
    '0xbbe96e353fa7c678c38b3f8586fa4a3de0b32c0b':
      stateDiff:
        '0x38b453a743f035d39c46c0dd080b326ea1bc631b1d4c3d63b16d738a1c6db07a': '0x000005006b18cd07000000056bc75e2d63100000000000000de0b6b3a7640000'
        '0xf3343a6749516a75443b91d16d6f8dd9adfa4b71215f460e23b4427da4e266d6': '0x76c62d53cf94b83ab4b4fdb7f815b40e2a3d3b90210f6e81e4b70ae32296a965'
        '0x70d6377031856cc64111db81293b66e92d588ebdaa7d99f0d7fe303ed39e9339': '0x0000000000000100000000000000010000000000000000000de0b6b3a7640000'
        '0x900d1e92dc086529bd0987b4181afba43b9524c5e807babb0514e0e777e3e140': '0x0000000000000000000000000de0b6b3a7640000000000000de0b6b3a7640000'
    '0xe1ee4f0b0f9bea64883cc496df2da568c7f88e5c':
      stateDiff:
        '0x8566b8f5cf5d7bbe4d03dfc8e96d651cb08b84741e46715a1907ff10b1cdaf19': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000002c68af0bb140000'
  says: once such a claim is recorded and its deadline has passed, a payout sends the buyer 0.2 tokens out of a planted seller deposit
  for:
  - what
  - evidence-2
  - justification
  - notes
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
  claims: "232d41986cf0d0eb7fc27f07f46f9620679b584f83cab78ef294330a48a43056"
- who: "skylenet:T-01a2a09b-c6b9-71da-8c34-48cb3c5895c7, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim needs the buyer as caller and keys the record by the recovered seller; the buyer loses, only the seller's code could vouch, and warming only changes the price"
  claims: "b3e9ba0e6f86acb49a130aa5fe9421b870de57c54df7ba7474dd78dd4ff9cf8c"
- who: "skylenet:T-01a2ad7c-f654-72bb-9dea-84f2dfbda86e, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran at block 26,590,000: the buyer's claim needs the seller's ECDSA receipt and fails once the seller's account has code; the live Repair key's upgrade is the update. HIGH under R4 holds."
  claims: "7af0b25a08c8128c8b60a8ab482f4728393ee9546362bf985ff84409293b49be"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: buyer-only claim (c23ef28b) recovers the seller's ECDSA signature, no ERC-1271 selector in code or library, fork runs show refusal on zero recovery and the payout; no $ figure."
  claims: "0d4e9a74cd33ffd2b43dda6caf2122e41d83dcd72dea8e31ee181aaf3faa921c"
related: []
---

## What happens

This escrow holds sellers' deposits. A buyer claims against one with the receipt the seller signed. If the seller's account takes real code first, the claim is refused and the buyer gets nothing. Only the seller's own code could vouch, which the buyer can't force.

## Evidence

- The [decompiled claim](code/0xf64df5bd8c9bfe67c6a057bd165c4e653d968c48de0e80d885d7446aa23ee6a3.sol) requires the buyer as caller, recovers a 65-byte signature and keys the payment by the recovered signer.
- The [decompiled payout library](code/febce480659a11fc23f7fbe2f0647a54dacfce43476545857dcf040fa90b54f1.sol) pays the buyer from the seller's deposit once the answer window closes, and emits Slashed.

## Reviewer notes

### Mechanism

One tryRecover (0x59ec) at pc 3679 in c23ef28b, after require(buyer == CALLER) ("Escrow: only the buyer claims"); the recovered signer indexes mapping slot 3 [buyer][signer]. Settle's voucher path (6eab61db) reaches the same recovery. The payout (0xa4546053) delegatecalls library 0x3beb2aca with the token constant 0xe1ee4f0b, the caller's two address words and seven amount words; the library requires a recorded claim to match the digest ("Escrow: no such claim"), the record's epoch (uint64 at bits 136) to equal the call's, and now to be past the deadline ("Escrow: the backer may still answer"), marks the claim answered and lowers its uint32 open-claim count (bits 200), then settles the records' balances or transfers the token to the call's second address, emitting Slashed. With the seller's account under code the claim can't be recorded, so no payout opens. Transparent proxy, admin 0x42166ee1 (live); same code as 0xc05fe83f apart from immutables; its only incoming call at the block was its setup's wire. The Repair admin's one key 0x594aa03b announces a set; 43,200 s later anyone applies it by upgradeToAndCall; announcing closes on giveUp, at LATEST (2028-01-01), or seven days after a takeover report.

Rated HIGH (R4, the owner, 2026-12-25): the buyer loses the claim without the update.

### Checks

- Header facts at block 26,590,000: a 794-byte proxy of 0x3ddd2e1f, admin 0x42166ee1; neither address verified; value $0.
- Code compared byte by byte with its twin: differences only at immutable addresses and the metadata.
- Blockscout: the escrow's only incoming transaction is its setup's wire, at block 26,581,928; it has sent none (nonce 1).

### History

- 2026-12-14: settled for #2435 by skylenet:T-01a271b9-5e2a-731b-b70e-9d6a5cea7cc2: payout answered (pays the token to the call's address, on a recorded claim, after the answer window); impact funds-loss; confirmed, LOW kept.
- 2026-12-12: #2128: the claim only records; the escrow holds 0 token at the block; the payout stays unread, question sharpened.
- 2026-12-10: #1122: the Repair wait is DELAY = 43,200 s, not seven days; on a fork at the block the key announced a set, applying it early reverted ("Repair: still waiting"), and after 43,201 s a stranger applied it. A live key with a 12-hour wait is a simple update: LOW.
- 2026-12-10: #1040: the Repair admin 0x42166ee1 has one key, 0x594aa03b; ended() is false.
- 2026-12-10: #1040: the receipt is the seller's; the recovered signer must be the seller who settled. PQ-15 stands.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-23: #4703: says why the amended EIP-8151 does not help; sources re-checked (Sourcify, Routescan, Blockscout), unverified. Rating kept.
- 2026-12-25: re-rated LOW to HIGH (R4, the owner, 2026-12-25): the buyer loses the claim without the update.
- 2026-12-26: #5330: claim, refusal and payout run with planted records; the seller's deposit pays. HIGH kept.
