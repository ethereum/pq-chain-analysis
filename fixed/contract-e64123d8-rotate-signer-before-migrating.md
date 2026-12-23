---
id: contract-e64123d8-rotate-signer-before-migrating
format: 2
title: NFT mint signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Mints stop if the signer moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe64123d8c3776213ae46013d024e0e993b8e0670'
  code: bytecode
  code_url: https://etherscan.io/address/0xe64123d8c3776213ae46013d024e0e993b8e0670#code
  copies: 1
  upgradeable: 'no'
  admin: '0x29c310b6f4f54f3134d9839f62059db212001b55'
value:
  usd: 920
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Set a new signer with changeAdmin before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: mint
  selector: '0xe64123d8c3776213ae46013d024e0e993b8e0670'
  fn: mint(address,uint256,string,bytes)
  says: the code has the signed mint function
  for:
  - evidence-1
  - what
- id: verify-sel
  selector: '0xe64123d8c3776213ae46013d024e0e993b8e0670'
  fn: verifySignature(address,uint256,string,bytes)
  says: the code has the signature check function
  for:
  - evidence-1
- id: setadmin
  selector: '0xe64123d8c3776213ae46013d024e0e993b8e0670'
  fn: changeAdmin(address)
  says: the code has changeAdmin, which the decompiled code shows is owner-only and writes slot 8
  for:
  - action
  - evidence-1
  - justification
  - what
- id: admin-slot
  storage: '0xe64123d8c3776213ae46013d024e0e993b8e0670'
  slot: '0x8'
  is: '0x00000000000000000000000006bfd082aae40bc0ca938702aed4d3354c6fc545'
  says: the stored admin (signer) at the block
  for:
  - what
- id: owner
  call: '0xe64123d8c3776213ae46013d024e0e993b8e0670'
  fn: owner()(address)
  is: '0x29c310b6f4f54f3134d9839f62059db212001b55'
  says: the owner, who can call changeAdmin
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0x29c310b6f4f54f3134d9839f62059db212001b55'
  min: 66
  says: the owner key has sent transactions
  for:
  - action
  - justification
- id: verify-then
  call: '0xe64123d8c3776213ae46013d024e0e993b8e0670'
  data: '0xe58b7bc200000000000000000000000029c310b6f4f54f3134d9839f62059db212001b550000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000006312e6a736f6e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004129545367289ef2b0c472445a6f810e0c65051f28bb2d577a259153e19cc4b0d534371fd871451a7e27c379869405de9d05a36b8f43d2dd1e6c1789ef94d1d4e61b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  at: 15049526
  says: a mint signature by the owner verifies when slot 8 held the owner
  for:
  - evidence-1
  - justification
  - what
- id: verify-now
  call: '0xe64123d8c3776213ae46013d024e0e993b8e0670'
  data: '0xe58b7bc200000000000000000000000029c310b6f4f54f3134d9839f62059db212001b550000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000006312e6a736f6e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004129545367289ef2b0c472445a6f810e0c65051f28bb2d577a259153e19cc4b0d534371fd871451a7e27c379869405de9d05a36b8f43d2dd1e6c1789ef94d1d4e61b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the same signature fails once slot 8 holds another address, so the check compares with the stored admin
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e64123d8, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified NFT contract: mint needs an ECDSA signature from the signer in slot 8 (no ERC-1271,
    no other mint path; a key that has never sent a transaction); only the owner 0x29c3 can replace it with changeAdmin.
    Minting is open. Re-rated from LOW to INFORMATIONAL PQ-17; holds 0.51 ETH (whose open). Stays a candidate (bytecode
    only). The refuter agreed.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks pass: verifySignature accepts the owner's signature when slot 8 held the owner and rejects it now, so it compares with the stored signer, and the live owner can replace it with changeAdmin. PQ-17 migration-notice INFORMATIONAL with liveness impact follows the rules, since the owner can redirect withdraw's transfer by setting a new admin."
  claims: "9ec60c639a6586ba8722926b68fc764af7ee9e1fa8c334cd9917cc3ebbca93b8"
related: []
---

## What happens

This NFT contract mints a token only with an ECDSA signature from a signer address kept in its storage. If that signer's account takes real code, minting stops; an EIP-7702 delegation keeps working. The owner can replace the signer.

## Evidence

- [Bytecode](https://etherscan.io/address/0xe64123d8c3776213ae46013d024e0e993b8e0670#code) has mint and verifySignature, which accepts a signature only from the address stored as admin; changeAdmin replaces it.

## Reviewer notes

### Mechanism

Unverified code. mint(address,uint256,string,bytes) and verifySignature(address,uint256,string,bytes) recover a signature over the mint arguments and compare it with the address in storage slot 8 (the admin). An early mint signature by the owner verifies at block 15,049,526, when slot 8 held the owner, and fails at block 26,438,999, when slot 8 holds 0x06bf...c545. changeAdmin(address) (selector 0x8f283970) is owner-only and writes slot 8. The owner (slot 7) is an account that has sent 66 transactions. withdraw (0x3ccfd60b) is owner-only and sends the balance to the admin with transfer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the decompiled code shows none, and no isValidSignature call is in the code.
- Ruled out: a mint without a signature: the code has no other mint selector in the decompiled ABI.
- Ruled out: a fixed-gas recovery: the scanner recorded no constant gas for the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
