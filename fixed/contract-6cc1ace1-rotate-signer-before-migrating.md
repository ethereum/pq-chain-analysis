---
id: contract-6cc1ace1-rotate-signer-before-migrating
format: 2
title: A bag's assets lock if its key's account takes real code before rotating
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a bag key's account takes real code; the key can be rotated first by its own signature.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6cc1ace12eaafbbedb41560cc48856f3f4fcd6b9'
  code: bytecode
  code_url: https://etherscan.io/address/0x6cc1ace12eaafbbedb41560cc48856f3f4fcd6b9#code
  copies: 2
  family: 0351cb0c3ca774ad9c2ab3aa2e589dcd
  upgradeable: 'no'
  admin: '0x3e498834fe543eca2f1c793b24b4080571a15a53'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Rotate a bag's key with rotateBvgsKey to an account without real code before that key's account moves to
  real code.
evidence_level: bytecode
checks:
- id: codehash
  code: '0x6cc1ace12eaafbbedb41560cc48856f3f4fcd6b9'
  is: contract
  bytes: 20013
  says: the address holds 20,013 bytes of contract code
  for:
  - evidence-3
- id: no1271
  selector: '0x6cc1ace12eaafbbedb41560cc48856f3f4fcd6b9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 isValidSignature(bytes32,bytes) selector is absent from the runtime code
  for:
  - evidence-3
  - justification
  - what
- id: supply
  call: '0x6cc1ace12eaafbbedb41560cc48856f3f4fcd6b9'
  fn: totalSupply()(uint256)
  is: 22
  says: totalSupply returns 22 bags
  for:
  - what
- id: key4
  storage: '0x6cc1ace12eaafbbedb41560cc48856f3f4fcd6b9'
  slot: '0x367ccd2d0ac16bf7110a5dffe0801fdc9452a95a1adb7e1a12fe97dd3e9a4ede'
  is: '0x000000000000000000000000993bde7214f7428adce225b18709873f1b82a19f'
  says: the storage slot of bag 4's key holds 0x993bde7214f7428adce225b18709873f1b82a19f
  for:
  - action
  - evidence-1
  - what
- id: owner4
  call: '0x6cc1ace12eaafbbedb41560cc48856f3f4fcd6b9'
  fn: ownerOf(uint256)(address)
  args:
  - 4
  is: '0x4dbd742d04bedf0ed9ffa77b79a76feb09241af0'
  says: ownerOf(4) returns 0x4dbd742d04bedf0ed9ffa77b79a76feb09241af0
  for:
  - evidence-1
  - what
- id: key0
  storage: '0x6cc1ace12eaafbbedb41560cc48856f3f4fcd6b9'
  slot: '0xf4803e074bd026baaf6ed2e288c9515f68c72fb7216eebdd7cae1718a53ec376'
  is: '0x000000000000000000000000e8fa976e4d2457b6a78af2cc9eb3323017e52814'
  says: the storage slot of bag 0's key holds 0xe8fa976e4d2457b6a78af2cc9eb3323017e52814
  for:
  - evidence-2
- id: rot-junk
  call: '0x6cc1ace12eaafbbedb41560cc48856f3f4fcd6b9'
  data: '0x14032cfe000000000000000000000000000000000000000000000000000000000000000492040e979bce7ff246b00c7794a66d25ce93c88887df8bb693274b840f4b5a4d00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000dead11111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000004145238e7db7729b69fdc3ec4f501e2989abee8f53ab6ca5741bcfbc25832eeb2a4b43fdf8b3c5854ba29ff25c3e7b5dc76a489e99e85bc0ba4b581764a669b1d51b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4dbd742d04bedf0ed9ffa77b79a76feb09241af0'
  reverts_with: '0x8baa579f'
  says: rotateBvgsKey for bag 4, sent by its owner with the right digest and a signature not by its key, reverts
    InvalidSignature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rot-ok
  call: '0x6cc1ace12eaafbbedb41560cc48856f3f4fcd6b9'
  data: '0x14032cfe000000000000000000000000000000000000000000000000000000000000000492040e979bce7ff246b00c7794a66d25ce93c88887df8bb693274b840f4b5a4d00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000dead11111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000004145238e7db7729b69fdc3ec4f501e2989abee8f53ab6ca5741bcfbc25832eeb2a4b43fdf8b3c5854ba29ff25c3e7b5dc76a489e99e85bc0ba4b581764a669b1d51b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4dbd742d04bedf0ed9ffa77b79a76feb09241af0'
  override:
    '0x6cc1ace12eaafbbedb41560cc48856f3f4fcd6b9':
      stateDiff:
        '0x367ccd2d0ac16bf7110a5dffe0801fdc9452a95a1adb7e1a12fe97dd3e9a4ede': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0x
  says: the same rotateBvgsKey call succeeds when bag 4's key slot is replaced by the test key that signed it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: unb-junk
  call: '0x6cc1ace12eaafbbedb41560cc48856f3f4fcd6b9'
  data: '0x4dfccf62000000000000000000000000000000000000000000000000000000000000000474ed50f4192203ff002a3a7067aed9dc2846ad1f30d0079704523942824eade100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000010000000000000000000000004dbd742d04bedf0ed9ffa77b79a76feb09241af022222222222222222222222222222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4dbd742d04bedf0ed9ffa77b79a76feb09241af0'
  reverts_with: '0x8baa579f'
  says: unbagETH of 1 wei from bag 4, sent by its owner with the right digest and a signature not by its key, reverts
    InvalidSignature
  for:
  - evidence-1
  - what
- id: unb-ok
  call: '0x6cc1ace12eaafbbedb41560cc48856f3f4fcd6b9'
  data: '0x4dfccf62000000000000000000000000000000000000000000000000000000000000000474ed50f4192203ff002a3a7067aed9dc2846ad1f30d0079704523942824eade100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000010000000000000000000000004dbd742d04bedf0ed9ffa77b79a76feb09241af0222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000041d50c56c1a21679cf8d59977d6183043c3bbdda7451d758fd2f22226b087142ab1f7c60088c73c5a6179643568400d55ea40311fc9d468ce857864ed53dd43a0f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4dbd742d04bedf0ed9ffa77b79a76feb09241af0'
  override:
    '0x6cc1ace12eaafbbedb41560cc48856f3f4fcd6b9':
      stateDiff:
        '0x367ccd2d0ac16bf7110a5dffe0801fdc9452a95a1adb7e1a12fe97dd3e9a4ede': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0x
  says: unbagETH of 1 wei from bag 4 succeeds when its key slot is replaced by the test key that signed it
  for:
  - evidence-1
  - what
- id: notowner
  call: '0x6cc1ace12eaafbbedb41560cc48856f3f4fcd6b9'
  data: '0x14032cfe000000000000000000000000000000000000000000000000000000000000000492040e979bce7ff246b00c7794a66d25ce93c88887df8bb693274b840f4b5a4d00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000dead11111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000004145238e7db7729b69fdc3ec4f501e2989abee8f53ab6ca5741bcfbc25832eeb2a4b43fdf8b3c5854ba29ff25c3e7b5dc76a489e99e85bc0ba4b581764a669b1d51b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3e498834fe543eca2f1c793b24b4080571a15a53'
  reverts_with: '0x30cd7471'
  says: the same rotateBvgsKey call sent from 0x3e498834fe543eca2f1c793b24b4080571a15a53 reverts NotOwner
  for:
  - evidence-1
- id: owner
  call: '0x6cc1ace12eaafbbedb41560cc48856f3f4fcd6b9'
  fn: owner()(address)
  is: '0x3e498834fe543eca2f1c793b24b4080571a15a53'
  says: owner() returns 0x3e498834fe543eca2f1c793b24b4080571a15a53
  for:
  - evidence-1
- id: deleg4
  code: '0x993bde7214f7428adce225b18709873f1b82a19f'
  is: delegation
  says: 0x993bde7214f7428adce225b18709873f1b82a19f holds an EIP-7702 delegation
  for:
  - what
- id: tx0
  tx: '0x71e2972818884618ad84efdaba031b6b3b7b3ce8c7ababfaa37430777c3dde66'
  to: '0x6cc1ace12eaafbbedb41560cc48856f3f4fcd6b9'
  ok: true
  says: this batchUnbag transaction for bag 0 to the contract succeeded
  for:
  - evidence-2
- id: bag20
  call: '0x6cc1ace12eaafbbedb41560cc48856f3f4fcd6b9'
  fn: getFullBag(uint256)(uint256,(address,uint256)[],(address,uint256)[])
  args:
  - 20
  from: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  is:
  - 21300000000
  - - - '0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce'
      - 1000000000000
    - - '0x6b175474e89094c44da98b954eedeac495271d0f'
      - 132100000000000
  - []
  says: getFullBag(20), called from 0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64, returns 21,300,000,000 wei and two
    token balances held for bag 20
  for:
  - whose
- id: owner20
  call: '0x6cc1ace12eaafbbedb41560cc48856f3f4fcd6b9'
  fn: ownerOf(uint256)(address)
  args:
  - 20
  is: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  says: ownerOf(20) returns 0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64
  for:
  - whose
- id: quiet-unbag
  logs: '0x6cc1ace12eaafbbedb41560cc48856f3f4fcd6b9'
  topic: '0xed5cde06b8fd39942af9650caf18ecdd41df6dbb8d7a30385fa440e4bbc03cf7'
  from: 26437000
  to: 26438999
  count: 0
  says: no Unbagged log in blocks 26,437,000 to 26,438,999
  for:
  - notes
- id: quiet-bag
  logs: '0x6cc1ace12eaafbbedb41560cc48856f3f4fcd6b9'
  topic: '0x14e519d8030c1e5bdd1754357afb1c9ab286d3de2b482b65f00ebecf60408055'
  from: 26437000
  to: 26438999
  count: 0
  says: no Bagged log in blocks 26,437,000 to 26,438,999
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6cc1ace1, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the 90-day dormancy rests only on two 2,000-block log windows of Bagged/Unbagged; it
    should rest on the activity fact (0 transactions in 90 days) or be dropped, since the card''s header already
    states it; checks'' says overreach: notowner says ''sent by the contract owner'' and bag20 ''called by its owner''
    though a call check does not read owner(); add an owner() check (it returns 0x3e498834fe543eca2f1c793b24b4080571a15a53)
    (the card was edited after this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17) candidate on bytecode: each bag needs its owner''s call and one stored
    per-bag ECDSA key, which the key rotates itself; funds-locked, whose users. Refuter''s objections (dormancy;
    owner checks) were fixed by the author.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "bbfaeb61998281fb7cdf5c72ff6f3ed69c1821638dfc3fb13665719aa8959cab"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the holder loses; it sends the transaction itself (checked as the token's owner) and first calls the key's wallet, which vouches for its signature; a signed rotation can also set a new key."
related: []
---

## What happens

Each of 22 bags keeps its assets under one stored key, and the bag's owner withdraws or rotates that key only with the key's ECDSA signature. If the key's account takes real code first, the bag locks; an EIP-7702 delegation still works.

## Evidence

- [Code](https://etherscan.io/address/0x6cc1ace12eaafbbedb41560cc48856f3f4fcd6b9#code): bag 4's owner can withdraw or rotate only with a signature by its key, 0x993bde7214f7428adce225b18709873f1b82a19f.
- [A withdrawal from bag 0](https://etherscan.io/tx/0x71e2972818884618ad84efdaba031b6b3b7b3ce8c7ababfaa37430777c3dde66) succeeded; bag 0's stored key is 0xe8fa976e4d2457b6a78af2cc9eb3323017e52814.
- The [bytecode](https://etherscan.io/address/0x6cc1ace12eaafbbedb41560cc48856f3f4fcd6b9#code) has no isValidSignature function, so a key account with real code cannot approve another way.

## Reviewer notes

### Mechanism

Unverified code (hash 0x27218ed3...). Each bag is a non-transferable ERC-721 token; mapping slot 15 keeps per token a struct {nonce, key}. rotateBvgsKey, unbagETH, unbagERC20, unbagERC721, batchUnbag, burnBag and setTokenMetadataURI first require msg.sender == ownerOf(tokenId) (else NotOwner), check the deadline, rebuild the EIP-712 digest (typehash 0x5fd4fde1..., fields tokenId, nonce, an operation code, and a hash of the call's arguments and the caller), require it to equal the digest passed in, recover the signature with OpenZeppelin ECDSA (all gas forwarded) and require the result to equal the stored key (else InvalidSignature), then bump the nonce. rotateBvgsKey then writes the new key (when nonzero) and logs KeyRotated. So every signed path needs one key per bag, plus the call from the bag's owner. Only the current key can rotate it. The contract owner 0x3e498834fe543eca2f1c793b24b4080571a15a53 has only setDefaultMetadataURI, transferOwnership and renounceOwnership. With the stored key of bag 4 replaced in the call's state by a test key, a withdrawal and a rotation signed by that key succeed; with the real key, a wrong signature reverts InvalidSignature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path: the selector 0x1626ba7e is absent and the code calls no signer.
- Ruled out: an unset key: all 22 bags (tokenByIndex 0 to 21) return a nonzero key; a nonexistent bag reverts in ownerOf before any signature check, and OpenZeppelin ECDSA rejects a zero recovery.
- Ruled out: a key that already has real code: of the 12 distinct keys, 10 hold no code and 0x993bde7214f7428adce225b18709873f1b82a19f and 0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64 hold EIP-7702 delegations.
- Ruled out: an owner rescue: the contract owner's call to rotateBvgsKey reverts NotOwner; its other functions touch only metadata and ownership.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA with all gas forwarded; the scan found no gas constant.
- Ruled out: a dependent relying on isValidSignature here: the contract implements none, and the dossier lists no dependents.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
