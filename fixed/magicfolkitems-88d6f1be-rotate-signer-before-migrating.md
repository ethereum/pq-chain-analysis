---
id: magicfolkitems-88d6f1be-rotate-signer-before-migrating
format: 2
title: Collab item sales stop if the signer key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the admin can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88d6f1be76b5a86cff11f76051f191f00dda116a'
  name: MagicFolkItems
  code: verified
  code_url: https://etherscan.io/address/0x88d6f1be76b5a86cff11f76051f191f00dda116a#code
  copies: 3
  family: 99888a800678daf7211619ca9b984d0d
  upgradeable: 'no'
  admin: '0x7e9788608c9d5aad9660ae362c6bdc11b15e6292'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer key with setSignerAddress before moving that key's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x88d6f1be76b5a86cff11f76051f191f00dda116a'
  file: magic-on-chain/contracts/utils/SigVer.sol
  line: 58
  has: return msgHash.toEthSignedMessageHash().recover(signature) == _signer;
  says: the signature is recovered with ECDSA and compared with the signer passed in
  for:
  - evidence-1
  - justification
  - what
- id: callsig
  source: '0x88d6f1be76b5a86cff11f76051f191f00dda116a'
  file: magic-on-chain/contracts/tokens/MagicFolkItems.sol
  line: 256
  has: _verifyMsg(to, tokenId, msgHash, signature, _signer)
  says: buyCollabItem checks the voucher against the stored _signer
  for:
  - evidence-1
  - what
- id: keyholder
  source: '0x88d6f1be76b5a86cff11f76051f191f00dda116a'
  file: magic-on-chain/contracts/tokens/MagicFolkItems.sol
  line: 232
  has: by our keypair on frontend
  says: the team's comment says the voucher is signed by its own keypair
  for:
  - action
  - what
- id: setter
  source: '0x88d6f1be76b5a86cff11f76051f191f00dda116a'
  file: magic-on-chain/contracts/tokens/MagicFolkItems.sol
  lines:
  - 69
  - 74
  has: _signer = newSigner;
  says: setSignerAddress, for DEFAULT_ADMIN_ROLE, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: whennotpaused
  source: '0x88d6f1be76b5a86cff11f76051f191f00dda116a'
  file: magic-on-chain/contracts/tokens/MagicFolkItems.sol
  line: 435
  has: internal override(ERC1155, ERC1155Supply) whenNotPaused {
  says: every token transfer, the sale's included, needs the store unpaused
  for:
  - what
- id: unpause-src
  source: '0x88d6f1be76b5a86cff11f76051f191f00dda116a'
  file: magic-on-chain/contracts/tokens/MagicFolkItems.sol
  line: 95
  has: function unpause() public onlyRole(DEFAULT_ADMIN_ROLE) {
  says: a holder of DEFAULT_ADMIN_ROLE can unpause the store
  for:
  - what
- id: paused
  call: '0x88d6f1be76b5a86cff11f76051f191f00dda116a'
  fn: paused()(bool)
  is: true
  says: the store is paused at the block
  for:
  - what
- id: admin
  call: '0x88d6f1be76b5a86cff11f76051f191f00dda116a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x7e9788608c9d5aad9660ae362c6bdc11b15e6292'
  is: true
  says: account 0x7e97…6292 holds DEFAULT_ADMIN_ROLE
  for:
  - evidence-2
  - justification
  - what
- id: unpause-try
  call: '0x88d6f1be76b5a86cff11f76051f191f00dda116a'
  data: '0x3f4ba83a'
  from: '0x7e9788608c9d5aad9660ae362c6bdc11b15e6292'
  is: 0x
  says: a simulated unpause() from the admin account succeeds
  for:
  - evidence-2
  - what
- id: setter-try
  call: '0x88d6f1be76b5a86cff11f76051f191f00dda116a'
  data: '0x046dc166000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0x7e9788608c9d5aad9660ae362c6bdc11b15e6292'
  is: 0x
  says: a simulated setSignerAddress from the admin account succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0x88d6f1be76b5a86cff11f76051f191f00dda116a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: sim-paused
  call: '0x88d6f1be76b5a86cff11f76051f191f00dda116a'
  data: '0x3174eced00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000103187cf886d4441b81106fa5b365afc8e071288cd23e151bade49aa932476b7300000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041641d949330637bd1c29db2329370234ee03e4de699a70abc174c543d4a796a2b3be1314b5ee32ec1d9526bd1f03b0e7358e8312d14c13b5c9d6d48e66a25667d1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xa342d9e35afe0b9b580ac441c6e03c0a1558f118'
  override:
    '0x88d6f1be76b5a86cff11f76051f191f00dda116a':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: 'Pausable: paused'
  says: a validly signed collab purchase (test key as signer) reverts because the store is paused
  for:
  - what
- id: sim-open
  call: '0x88d6f1be76b5a86cff11f76051f191f00dda116a'
  data: '0x3174eced00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000103187cf886d4441b81106fa5b365afc8e071288cd23e151bade49aa932476b7300000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041641d949330637bd1c29db2329370234ee03e4de699a70abc174c543d4a796a2b3be1314b5ee32ec1d9526bd1f03b0e7358e8312d14c13b5c9d6d48e66a25667d1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xa342d9e35afe0b9b580ac441c6e03c0a1558f118'
  override:
    '0x88d6f1be76b5a86cff11f76051f191f00dda116a':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: with slot 10 set to a test key and the pause cleared, a purchase signed by that key succeeds
  for:
  - what
- id: sim-realkey
  call: '0x88d6f1be76b5a86cff11f76051f191f00dda116a'
  data: '0x3174eced00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000103187cf886d4441b81106fa5b365afc8e071288cd23e151bade49aa932476b7300000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041641d949330637bd1c29db2329370234ee03e4de699a70abc174c543d4a796a2b3be1314b5ee32ec1d9526bd1f03b0e7358e8312d14c13b5c9d6d48e66a25667d1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xa342d9e35afe0b9b580ac441c6e03c0a1558f118'
  override:
    '0x88d6f1be76b5a86cff11f76051f191f00dda116a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: INVALID_SIG
  says: with the real stored signer and the pause cleared, the test key's voucher fails with INVALID_SIG
  for:
  - what
- id: buyitem-collab
  call: '0x88d6f1be76b5a86cff11f76051f191f00dda116a'
  data: '0xf6b45c46000000000000000000000000a342d9e35afe0b9b580ac441c6e03c0a1558f11800000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa342d9e35afe0b9b580ac441c6e03c0a1558f118'
  override:
    '0x88d6f1be76b5a86cff11f76051f191f00dda116a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: COLLAB_ITEM
  says: buyItem refuses collab item 6 even with the pause cleared
  for:
  - notes
- id: signer-slot
  storage: '0x88d6f1be76b5a86cff11f76051f191f00dda116a'
  slot: 10
  is: '0xc80f2f0598db841f48afa998fb70122e37361f4a'
  says: slot 10, the stored signer, holds key 0xc80f…1f4a
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-88d6f1be, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only voucher check against a replaceable stored signer, dormant while paused
    and the admin can unpause; PQ-17 INFORMATIONAL.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyCollabItem checks an ECDSA voucher against stored _signer (SigVer.sol:58, MagicFolkItems.sol:256); paused at block, dormant; admin unpause and setSignerAddress simulated ok"
  claims: "3938e2ff24b9e98dfa7f33062cc6e32391760db2dd254078efe636aa60a44608"
related: []
---

## What happens

This store sells collab items against an ECDSA signature from one stored key that the team holds. It is paused, so these sales are dormant until the admin unpauses it. If the key's account moves to real code, signed sales fail until the admin replaces the key; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x88d6f1be76b5a86cff11f76051f191f00dda116a#code) recovers the buyer's voucher with ECDSA and compares it with the stored signer; it never asks ERC-1271.
- The [admin account](https://etherscan.io/address/0x7e9788608c9d5aad9660ae362c6bdc11b15e6292) can unpause the store and replace the signer with setSignerAddress.

## Reviewer notes

### Mechanism

buyCollabItem (MagicFolkItems.sol line 256) requires _verifyMsg, which recovers the signature with ECDSA over the EIP-191 hash and compares it with the stored _signer (SigVer.sol line 58); the signer sits in storage slot 10. The token transfer runs _beforeTokenTransfer, which is whenNotPaused (line 435), and paused() is true at the block. A simulated purchase with a test key put in slot 10 reverts with Pausable: paused, and succeeds once slot 5 (paused) is also cleared; with the real stored key the same voucher fails with INVALID_SIG. The account holding DEFAULT_ADMIN_ROLE can call unpause() and setSignerAddress (lines 69-74, 95-97); both simulated calls from it succeed.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the runtime code has no isValidSignature(bytes32,bytes) selector.
- Ruled out: buyItem as another way to get a collab item: a simulated call for collab item 6 on the unpaused store reverts with COLLAB_ITEM.
- Ruled out: a closed path: the pause has a setter, and a simulated unpause() from the admin account succeeds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
