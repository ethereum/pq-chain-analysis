---
id: contract-0451af6f-rotate-signer-before-migrating
format: 2
title: Lockbox key must be rotated before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the lockbox key moves to real code; signed by that key, the owner can rotate it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0451af6fd3ec59d88696160e395fd4af44c3a14d'
  code: bytecode
  code_url: https://etherscan.io/address/0x0451af6fd3ec59d88696160e395fd4af44c3a14d#code
  copies: 2
  family: 7ac0bfc89dfdd2eea438f3d17ba80b67
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Rotate the lockbox key with rotateLockboxKey, or withdraw the lockbox, before that key's account takes real
  code.
evidence_level: bytecode
checks:
- id: codehash
  code: '0x0451af6fd3ec59d88696160e395fd4af44c3a14d'
  is: contract
  bytes: 19544
  says: the address holds contract code of 19,544 bytes
  for:
  - evidence-1
- id: sel-rotate
  selector: '0x0451af6fd3ec59d88696160e395fd4af44c3a14d'
  fn: rotateLockboxKey(uint256,bytes32,bytes,address,bytes32,uint256)
  says: the code has the rotateLockboxKey selector
  for:
  - evidence-1
- id: typehash
  bytecode: '0x0451af6fd3ec59d88696160e395fd4af44c3a14d'
  has: 5fd4fde1cb878824d6e96eec97296c9e818ad783a10b7c9ede6e7f27eca7b06b
  says: the code holds the EIP-712 type hash of Operation(uint256 tokenId,uint256 nonce,uint8 opType,bytes32 dataHash)
  for:
  - what
- id: no1271
  bytecode: '0x0451af6fd3ec59d88696160e395fd4af44c3a14d'
  has: 1626ba7e
  absent: true
  says: the code does not hold the ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: key
  call: '0x0451af6fd3ec59d88696160e395fd4af44c3a14d'
  fn: getActiveLockboxPublicKeyForToken(uint256)(address)
  args:
  - 0
  from: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  is: '0x1141546e65c449d6d87d10ef77cdb3d2d564ee9a'
  says: asked by the owner of lockbox 0, the contract returns 0x1141546e65c449d6d87d10ef77cdb3d2d564ee9a as its
    active key
  for:
  - evidence-2
- id: key-code
  code: '0x1141546e65c449d6d87d10ef77cdb3d2d564ee9a'
  is: empty
  says: the lockbox key's address holds no code
  for:
  - evidence-2
  - justification
- id: key-nonce
  nonce: '0x1141546e65c449d6d87d10ef77cdb3d2d564ee9a'
  is: 0
  says: the lockbox key's address has sent no transaction
  for:
  - what
- id: owner0
  call: '0x0451af6fd3ec59d88696160e395fd4af44c3a14d'
  fn: ownerOf(uint256)(address)
  args:
  - 0
  is: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  says: lockbox 0 belongs to 0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64
  for:
  - evidence-2
  - whose
- id: none1
  call: '0x0451af6fd3ec59d88696160e395fd4af44c3a14d'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  reverts: true
  says: 'ownerOf(1) reverts: no lockbox 1 exists'
  for:
  - what
- id: owner-code
  code: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the lockbox owner's account holds an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b
  for:
  - notes
- id: nonce1
  call: '0x0451af6fd3ec59d88696160e395fd4af44c3a14d'
  fn: getNonce(uint256)(uint256)
  args:
  - 0
  from: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  is: 1
  says: lockbox 0's signing nonce is 1
  for:
  - what
- id: init-nonce
  bytecode: '0x0451af6fd3ec59d88696160e395fd4af44c3a14d'
  has: 5f918252600960205260409091206001600160a01b0390911674010000000000000000000000000000000000000000179055
  says: the code stores into the slot-9 mapping entry an address ORed with 1 shifted left by 160 bits
  for:
  - what
- id: next-id
  storage: '0x0451af6fd3ec59d88696160e395fd4af44c3a14d'
  slot: 20
  is: 1
  says: storage slot 20 holds 1
  for:
  - what
- id: full
  call: '0x0451af6fd3ec59d88696160e395fd4af44c3a14d'
  data: '0xe124a17c0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: getFullLockbox(0), asked by its owner, returns 0 ETH, 1 unit of USDC and no NFT
  for:
  - what
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0451af6fd3ec59d88696160e395fd4af44c3a14d'
  is: 1
  says: the contract holds 1 unit of USDC
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0451af6fd3ec59d88696160e395fd4af44c3a14d'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: admin0
  call: '0x0451af6fd3ec59d88696160e395fd4af44c3a14d'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the contract's owner is the zero address
  for:
  - evidence-1
  - what
  - whose
- id: rotate-sim
  call: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  data: '0xf3eb9a16000000000000000000000000000000000000000000000000000000000000000089bb9a5af27f2d95f8c991570595da746bb066b829e26895dc2b3ae53130657000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000681098c61405a9b04e93fc8b3dd6a3e5d1b6e051000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f48657000000000000000000000000000000000000000000000000000000000000000041c75cf60e3e9969611d67ced8d4cd9f0c14af2f3e95c0dc2c7bc70e66d7425bed3315d98c480613b92ff6919671e870c36386c3ef900c97811aa24058ea0f4f7f1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64':
      code: '0x365f5f375f5f365f5f730451af6fd3ec59d88696160e395fd4af44c3a14d5af11561006e577faea5cf30000000000000000000000000000000000000000000000000000000005f525f60045260205f60245f730451af6fd3ec59d88696160e395fd4af44c3a14d5afa5060205ff35b3d5f5f3e3d5ffd'
    '0x0451af6fd3ec59d88696160e395fd4af44c3a14d':
      stateDiff:
        '0xec8156718a8372b1db44bb411437d0870f3e3790d4a08526d024ce1b0b668f6b': '0x000000000000000000000001dcceb698c8fb4250d3a22c1be0cd21e9a7678074'
  is: 000000000000000000000000681098c61405a9b04e93fc8b3dd6a3e5d1b6e051
  says: with a test key in lockbox 0's key slot, the owner's rotateLockboxKey signed by it succeeds and the key
    read afterwards is the new one
  for:
  - action
  - justification
  - what
- id: rotate-ctrl
  call: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  data: '0xf3eb9a16000000000000000000000000000000000000000000000000000000000000000089bb9a5af27f2d95f8c991570595da746bb066b829e26895dc2b3ae53130657000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000681098c61405a9b04e93fc8b3dd6a3e5d1b6e051000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f48657000000000000000000000000000000000000000000000000000000000000000041c75cf60e3e9969611d67ced8d4cd9f0c14af2f3e95c0dc2c7bc70e66d7425bed3315d98c480613b92ff6919671e870c36386c3ef900c97811aa24058ea0f4f7f1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64':
      code: '0x365f5f375f5f365f5f730451af6fd3ec59d88696160e395fd4af44c3a14d5af11561006e577faea5cf30000000000000000000000000000000000000000000000000000000005f525f60045260205f60245f730451af6fd3ec59d88696160e395fd4af44c3a14d5afa5060205ff35b3d5f5f3e3d5ffd'
  reverts_with: '0x8baa579f'
  says: the same rotateLockboxKey call, with the real key left in place, reverts with InvalidSignature (0x8baa579f)
  for:
  - justification
  - what
- id: withdraw-sim
  call: '0x0451af6fd3ec59d88696160e395fd4af44c3a14d'
  from: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  data: '0x6267699a00000000000000000000000000000000000000000000000000000000000000007f00cca5317f0d400139bdbc4a623af2bea34d08fcd938fe3460aa3ccfb337ff0000000000000000000000000000000000000000000000000000000000000100000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a7a45b3a135efef1c1160ec18433fdaa1b74ed64000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000418001018dd8efa993ea043c51a4e2c9d2c724df791d689ab6764e1e181d0867ea33307272087eb04a079197d6e5c1e644c972aee0b32eed57ce3a7de792aa481a1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x0451af6fd3ec59d88696160e395fd4af44c3a14d':
      stateDiff:
        '0xec8156718a8372b1db44bb411437d0870f3e3790d4a08526d024ce1b0b668f6b': '0x000000000000000000000001dcceb698c8fb4250d3a22c1be0cd21e9a7678074'
  is: 0x
  says: with lockbox 0's key slot set to a test key, withdrawERC20 of 1 unit of USDC signed by the test key and
    sent by the lockbox owner succeeds
  for:
  - action
  - what
- id: withdraw-ctrl
  call: '0x0451af6fd3ec59d88696160e395fd4af44c3a14d'
  from: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  data: '0x6267699a00000000000000000000000000000000000000000000000000000000000000007f00cca5317f0d400139bdbc4a623af2bea34d08fcd938fe3460aa3ccfb337ff0000000000000000000000000000000000000000000000000000000000000100000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a7a45b3a135efef1c1160ec18433fdaa1b74ed64000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000418001018dd8efa993ea043c51a4e2c9d2c724df791d689ab6764e1e181d0867ea33307272087eb04a079197d6e5c1e644c972aee0b32eed57ce3a7de792aa481a1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  says: the same withdrawERC20 call, with the real key left in place, reverts with InvalidSignature (0x8baa579f)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0451af6f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: its check init-nonce cites the source of 0x75f8440c2d6ef129571feaf51bdbe9c774f5dba8 as
    ''the verified copy of this contract'', but that address runs different code (23,554 bytes, extra functions);
    back the nonce-starts-at-1 claim with this code''s bytecode (init-here) and back ''one lockbox'' with _nextId
    in slot 20 = 1 (next-id), since ownerOf(1) reverting does not exclude lockbox 2 (the card was edited after this
    answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17) candidate on bytecode: one lockbox whose withdrawals need one stored ECDSA
    key, which its owner can rotate today; funds-locked, whose users. Refuter''s one objection (what-3 backed by
    another address''s code) was fixed by the author.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "bbfd5fe658a1339f9c66cbcee100500affb7336b6bd493c38ac06810ab0dfe68"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the holder loses; it sends the transaction itself (checked as the token's owner) and first calls the key's wallet, which vouches for its signature; a signed rotation can also set a new key."
related: []
---

## What happens

Lockx keeps tokens in lockboxes; a withdrawal or key rotation needs the owner's call and an ECDSA signature from the stored key. If that key's account takes real code, the lockbox locks; an EIP-7702 delegation keeps working. Its one lockbox holds 1 unit of USDC and is dormant.

## Evidence

- The [contract code](https://etherscan.io/address/0x0451af6fd3ec59d88696160e395fd4af44c3a14d#code) is unverified; it has rotateLockboxKey and no ERC-1271 check, and its owner is the zero address.
- [Lockbox 0](https://etherscan.io/address/0x0451af6fd3ec59d88696160e395fd4af44c3a14d#code) belongs to 0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64; its key 0x1141546e65c449d6d87d10ef77cdb3d2d564ee9a has no code.

## Reviewer notes

### Mechanism

The code is unverified (EIP-712 domain 'LockX' version 2). _nextId sits in slot 20 and is 1, so lockbox 0 is the only one minted. When a lockbox is created, its mapping entry at slot 9 is written as key | 1<<160 (nonce 1) after an AlreadyInitialized (0x0dc149f0) guard; lockbox 0's nonce is still 1, so its key has never signed an operation. Each lockbox (a soulbound NFT) stores one key and a nonce in a mapping at slot 9. withdrawETH, withdrawERC20, withdrawERC721, batchWithdraw, burnLockbox, setTokenMetadataURI and rotateLockboxKey require the NFT owner as caller and an EIP-712 signature recovered with ECDSA that must equal the stored key (InvalidSignature otherwise). rotateLockboxKey writes a new key after a valid signature. Executed with eth_call overrides at the block: with the key slot set to a test key, rotateLockboxKey signed by it succeeds and the key read afterwards is the new one, and withdrawERC20 of 1 USDC unit succeeds; with the real key, both revert with InvalidSignature. Fewest keys per signed path: one (the lockbox key), plus the owner's transaction. The contract owner is zero, so no admin path moves lockbox funds.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a key with code: the ERC-1271 selector is absent from the code.
- Ruled out: an admin sweep: the contract owner is the zero address, so no owner-only function can be called.
- Ruled out: a rated issue: no recovery with fixed gas is known (the scanner names no gas constant) and the dossier lists no replay; nothing called the address in the 90 days before the block.
- Ruled out: rotation blocked by a payout: rotateLockboxKey moves no funds; the executed call succeeds while the lockbox still holds its USDC.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
