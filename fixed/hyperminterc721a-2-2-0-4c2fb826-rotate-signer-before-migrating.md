---
id: hyperminterc721a-2-2-0-4c2fb826-rotate-signer-before-migrating
format: 2
title: NFT sale's signing key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signing key's account moves to real code; the contract manager can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c2fb826d51ed66f903f339e4093c33f4bec7462'
  name: HyperMintERC721A_2_2_0
  code: verified
  code_url: https://etherscan.io/address/0x4c2fb826d51ed66f903f339e4093c33f4bec7462#code
  copies: 4
  family: 689189915b51e1aa56d2341cf7e0fa32
  upgradeable: 'no'
  admin: '0x0fead0775615f99f4dcba6661115d1412cdd2b13'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Set a new authorisation key with setAddresses before moving the current key's account to real code.
evidence_level: source
checks:
- id: ecdsa-buy
  source: '0x4c2fb826d51ed66f903f339e4093c33f4bec7462'
  file: src/contracts/HyperMintERC721A_2_2_0.sol
  line: 265
  has: ECDSA.recover(message, _signature) != addresses.authorisationAddress
  says: buyAuthorised recovers the signer with ECDSA and requires the stored authorisation address
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-transfer
  source: '0x4c2fb826d51ed66f903f339e4093c33f4bec7462'
  file: src/contracts/HyperMintERC721A_2_2_0.sol
  line: 390
  has: ECDSA.recover(message, _signature) != addresses.authorisationAddress
  says: transferAuthorised recovers the signer with ECDSA and requires the stored authorisation address
  for:
  - evidence-1
  - what
  - whose
- id: setter
  source: '0x4c2fb826d51ed66f903f339e4093c33f4bec7462'
  file: src/contracts/HyperMintERC721A_2_2_0.sol
  lines:
  - 179
  - 192
  has: addresses = _addresses;
  says: setAddresses, callable by the contract manager, replaces the stored addresses including the authorisation
    key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: manager
  call: '0x4c2fb826d51ed66f903f339e4093c33f4bec7462'
  fn: contractManager()(address)
  is: '0xcc306ed33aa0f88e869fa6b995c797bcd9b07e55'
  says: the contract manager at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: manager-live
  nonce: '0xcc306ed33aa0f88e869fa6b995c797bcd9b07e55'
  min: 110
  says: the manager has sent transactions, so it is a live key
  for:
  - evidence-2
- id: signer
  storage: '0x4c2fb826d51ed66f903f339e4093c33f4bec7462'
  slot: 24
  is: '0x0000000000000000000000008056f6907c2378fec4f2c00cdfe952e5f27e8ce9'
  says: the stored authorisation address is 0x8056f690...8ce9
  for:
  - action
  - evidence-1
  - what
- id: signer-code
  code: '0x8056f6907c2378fec4f2c00cdfe952e5f27e8ce9'
  is: empty
  says: the authorisation key's account has no code at the block
  for:
  - notes
- id: flags
  storage: '0x4c2fb826d51ed66f903f339e4093c33f4bec7462'
  slot: 14
  is: '0x0000000000000000000000000000000000000000000000000000000000010100'
  says: allowBuy is false, allowPublicTransfer and the operator filter are true
  for:
  - what
- id: close
  storage: '0x4c2fb826d51ed66f903f339e4093c33f4bec7462'
  slot: 16
  is: 1691758800
  says: the sale closed at 1,691,758,800 (2023-08-11), before the block
  for:
  - what
- id: supply
  call: '0x4c2fb826d51ed66f903f339e4093c33f4bec7462'
  fn: totalSupply()(uint256)
  is: 2745
  says: 2,745 tokens exist, held by users
  for:
  - whose
- id: buy-tx
  tx: '0x219005b402f73e23e8a70a80648eb32ab3f57e004a7c4b1ec459d5c8f145a6fb'
  to: '0x4c2fb826d51ed66f903f339e4093c33f4bec7462'
  ok: true
  says: a buyAuthorised call to this contract succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4c2fb826, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HyperMintERC721A 2.2.0: signed buys and transfers need the stored authorisation key (slot 24),
    checked by ECDSA with no ERC-1271 path; the live contract manager can replace it with setAddresses (line 192;
    the old note named the wrong setters). Sales closed in 2023 but can reopen; public transfers need no signature.
    A key-rotation notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-17). whose users backed. Refuter
    agreed.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "57c7a720067c2ace56e49f0d6b1d2cc3f919e818a64193cda3d746c0df3aeb9e"
related: []
---

## What happens

This NFT collection accepts signed purchases and transfers only when one stored authorisation key signed them with ECDSA. If that key's account moves to real code, both stop until the manager sets a new key; an EIP-7702 delegation keeps working. Sales are closed; holders can transfer directly.

## Evidence

- The [verified source](https://etherscan.io/address/0x4c2fb826d51ed66f903f339e4093c33f4bec7462#code) compares each recovered signer with the stored authorisation address.
- The [contract manager](https://etherscan.io/address/0xcc306ed33aa0f88e869fa6b995c797bcd9b07e55) can replace that address with setAddresses.
- A [signed purchase](https://etherscan.io/tx/0x219005b402f73e23e8a70a80648eb32ab3f57e004a7c4b1ec459d5c8f145a6fb) succeeded in July 2023.

## Reviewer notes

### Mechanism

buyAuthorised (lines 242-274) and transferAuthorised (lines 367-394) hash the call's parameters, recover the signer with OpenZeppelin ECDSA.recover and revert NotAuthorised unless it equals addresses.authorisationAddress (storage slot 24, 0x8056f690...8ce9, no code, nonce 0: an off-chain signing key). setAddresses (lines 179-193, onlyContractManager) overwrites the whole Addresses struct, so the manager can install a new key; the recovery address can also take the manager role through recoverContract. At the block allowBuy is false and saleCloseDate (1,691,758,800, August 2023) has passed, so both buy paths revert; the manager could reopen them with setAllowBuy and setDates. allowPublicTransfer is true, so holders transfer through the normal ERC-721 functions; transferAuthorised still needs the caller to own or be approved for the token.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the two signed functions call ECDSA.recover only (lines 265 and 390).
- Ruled out: the old note's setters setEnableOpenSeaOperatorFilterRegistry and setTokenConfig: they do not touch the key; setAddresses does (line 192).
- Ruled out: a path closed for good: the manager 0xcc306ed3...7e55 is an account without code that has sent 110 transactions, so sales can be reopened.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas through the library, and the dossier lists no replay.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
