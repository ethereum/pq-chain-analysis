---
id: contract-60237e9c-rotate-signer-before-migrating
format: 2
title: Bag withdrawals stop if the token's signing key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the token's key moves to real code; the holder can rotate the key with its signature
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x60237e9c373bfda42793f98e6befc01faece62af'
  project: bvgs
  code: bytecode
  code_url: https://etherscan.io/address/0x60237e9c373bfda42793f98e6befc01faece62af#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Rotate each token's key to a new key before moving the current key's account to real code.
evidence_level: bytecode
checks:
- id: key0
  call: '0x60237e9c373bfda42793f98e6befc01faece62af'
  fn: getActiveBvgsPublicKeyForToken(uint256)(address)
  args:
  - 0
  from: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  is: '0x3fdc41028a27f9b6f25407fa23f8c2ef55210aa7'
  says: token 0's stored signing key is 0x3fdc…0aa7
  for:
  - justification
  - what
- id: key1
  call: '0x60237e9c373bfda42793f98e6befc01faece62af'
  fn: getActiveBvgsPublicKeyForToken(uint256)(address)
  args:
  - 1
  from: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  is: '0x3fdc41028a27f9b6f25407fa23f8c2ef55210aa7'
  says: token 1's stored signing key is the same 0x3fdc…0aa7
  for:
  - evidence-1
  - what
- id: holder0
  call: '0x60237e9c373bfda42793f98e6befc01faece62af'
  fn: ownerOf(uint256)(address)
  args:
  - 0
  is: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  says: token 0 is held by 0xa7a4…ed64
  for:
  - whose
- id: holder1
  call: '0x60237e9c373bfda42793f98e6befc01faece62af'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  says: token 1 is held by 0xa7a4…ed64
  for:
  - what
  - whose
- id: supply
  call: '0x60237e9c373bfda42793f98e6befc01faece62af'
  fn: totalSupply()(uint256)
  is: 2
  says: two tokens exist
  for:
  - notes
- id: owner
  call: '0x60237e9c373bfda42793f98e6befc01faece62af'
  fn: owner()(address)
  is: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  says: the contract's owner is the same 0xa7a4…ed64 that holds both tokens
  for:
  - whose
- id: keycode
  code: '0x3fdc41028a27f9b6f25407fa23f8c2ef55210aa7'
  is: empty
  says: the key's account has no code at the block
  for:
  - what
- id: keynonce
  nonce: '0x3fdc41028a27f9b6f25407fa23f8c2ef55210aa7'
  is: 0
  says: the key's account has never sent a transaction; it only signs
  for:
  - notes
- id: wtx
  tx: '0x015cbf06f2aaefc6680e515085ccab746ce3363e061dd2b839a49694f54a8e51'
  to: '0x60237e9c373bfda42793f98e6befc01faece62af'
  ok: true
  says: a withdrawal from token 1's bag by its holder succeeded
  for:
  - evidence-1
- id: recover
  call: '0x0000000000000000000000000000000000000001'
  data: '0x7721832aa3c4b4887496ba9f7a6edc3034b4fdf55b32e3eab5ae22fdd88de403000000000000000000000000000000000000000000000000000000000000001bd2122f2c9b2b1c03cd03dc24010d8ee8339699031c67142a94ee33f938a183137571c01776b7f72e9da9a4580fc71c78e37dbe83bc20364152685cb20658fe4b'
  is: '0x0000000000000000000000003fdc41028a27f9b6f25407fa23f8c2ef55210aa7'
  says: the signature in that withdrawal recovers the stored key 0x3fdc…0aa7
  for:
  - evidence-1
- id: accept
  call: '0x60237e9c373bfda42793f98e6befc01faece62af'
  data: '0x4effa543000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000017721832aa3c4b4887496ba9f7a6edc3034b4fdf55b32e3eab5ae22fdd88de4030000000000000000000000000000000000000000000000000000000000000100000000000000000000000000d539a3a5edb713e6587e559a9d007ffff92bd9ab0000000000000000000000000000000000000000000000000000000000001625000000000000000000000000a7a45b3a135efef1c1160ec18433fdaa1b74ed6400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d2122f2c9b2b1c03cd03dc24010d8ee8339699031c67142a94ee33f938a183137571c01776b7f72e9da9a4580fc71c78e37dbe83bc20364152685cb20658fe4b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  at: 21828591
  is: 0x
  says: the withdrawal's own calldata, sent by the holder just before it was mined, succeeds
  for:
  - evidence-1
  - what
- id: reject
  call: '0x60237e9c373bfda42793f98e6befc01faece62af'
  data: '0x4effa543000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000017721832aa3c4b4887496ba9f7a6edc3034b4fdf55b32e3eab5ae22fdd88de4030000000000000000000000000000000000000000000000000000000000000100000000000000000000000000d539a3a5edb713e6587e559a9d007ffff92bd9ab0000000000000000000000000000000000000000000000000000000000001625000000000000000000000000a7a45b3a135efef1c1160ec18433fdaa1b74ed6400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d2122f2c9b2b1c03cd03dc24010d8ee8339699031c67142a94ee33f938a183137571c01776b7f72e9da9a4580fc71c78e37dbe83bc20364152685cb20658fe4b1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  at: 21828591
  reverts_with: '0x8baa579f'
  says: the same call with the signature's v changed (it recovers another address) fails with InvalidSignature()
  for:
  - evidence-1
  - justification
  - what
- id: notholder
  call: '0x60237e9c373bfda42793f98e6befc01faece62af'
  data: '0x4effa543000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000017721832aa3c4b4887496ba9f7a6edc3034b4fdf55b32e3eab5ae22fdd88de4030000000000000000000000000000000000000000000000000000000000000100000000000000000000000000d539a3a5edb713e6587e559a9d007ffff92bd9ab0000000000000000000000000000000000000000000000000000000000001625000000000000000000000000a7a45b3a135efef1c1160ec18433fdaa1b74ed6400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d2122f2c9b2b1c03cd03dc24010d8ee8339699031c67142a94ee33f938a183137571c01776b7f72e9da9a4580fc71c78e37dbe83bc20364152685cb20658fe4b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  at: 21828591
  reverts_with: '0x30cd7471'
  says: the same call from an address that does not hold the token fails with NotOwner()
  for:
  - what
- id: rotsel
  bytecode: '0x60237e9c373bfda42793f98e6befc01faece62af'
  has: 63d7c59cc1
  says: the code dispatches selector 0xd7c59cc1, the key rotation function (token, nonce, hash, signature, new key)
  for:
  - action
  - evidence-2
  - justification
- id: rottopic
  bytecode: '0x60237e9c373bfda42793f98e6befc01faece62af'
  has: 29b3755a96b5442982657a1a4bbcca2b92c4ff369c17aae3044548d5721969fc
  says: the code emits KeyRotated(uint256)
  for:
  - action
  - evidence-2
  - justification
- id: rotguard
  call: '0x60237e9c373bfda42793f98e6befc01faece62af'
  data: '0xd7c59cc100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000006111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000041222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000'
  from: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  reverts_with: '0x8b56642d'
  says: 'the holder''s rotation call with a message hash the code does not expect fails with InvalidMessageHash():
    it checks a signed message'
  for:
  - action
  - evidence-2
  - justification
- id: rotholder
  call: '0x60237e9c373bfda42793f98e6befc01faece62af'
  data: '0xd7c59cc100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000006111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000041222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x30cd7471'
  says: a rotation call from an address that does not hold the token fails with NotOwner()
  for:
  - action
  - evidence-2
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x60237e9c373bfda42793f98e6befc01faece62af'
  is: 2100000
  says: the contract holds 2.1 USDT, kept in the two tokens' bags
  for:
  - whose
- id: brand
  call: '0x60237e9c373bfda42793f98e6befc01faece62af'
  fn: name()(string)
  is: bvgs.net
  says: the token's on-chain name is bvgs.net
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-60237e9c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. The unverified bvgs.net bag NFT 0x60237e9c pays out a bag only when
    the token''s holder sends the call and the token''s stored key signs it; the key is 0x3fdc..0aa7 for both tokens
    (no code), checked with all gas and no ERC-1271. Rotation (0xd7c59cc1) also needs the current key''s signature,
    so the holder must rotate before that key''s account takes real code, or withdrawals and rotation both fail
    and the bags stay locked: PQ-17 migration notice, INFORMATIONAL, funds-locked. The 2.1 USDT is the owner 0xa7a4..ed64''s,
    who holds both tokens; the old note confused the signing key with the owner. Whether a later KeyRotated log
    exists stays an open question, so it stays a candidate. The refuter agreed with no objections. No corrections
    by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle it: stored key 0x3fdc\u20260aa7 for both tokens, the withdrawal's signature recovers it and a changed v fails InvalidSignature; rotation 0xd7c59cc1 is holder-gated and signed"
  claims: "bfb164e6119487ca0392abc1a6e4aefbb5d6214f53cf504e16f7a621cbdb3bd4"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the bag''s holder submits the withdrawal or key change after calling the bag key''s account first, whose code vouches for the signature it made; the key is replaceable before or after the migration by the signed rotation, and the payout goes to a recipient the holder names, so nothing else locks'
related: []
---

## What happens

This contract keeps assets in bags tied to its tokens; the token's holder withdraws them with a signature from the key stored for that token. If that key's account takes real code, its signatures stop counting and withdrawals fail; an EIP-7702 delegation keeps working.

## Evidence

- [A withdrawal](https://etherscan.io/tx/0x015cbf06f2aaefc6680e515085ccab746ce3363e061dd2b839a49694f54a8e51) by the holder carried a signature that recovers the token's stored key; with that signature changed, the call fails.
- [The code](https://etherscan.io/address/0x60237e9c373bfda42793f98e6befc01faece62af#code) has a key rotation function that the token's holder calls with a signed message.

## Reviewer notes

### Mechanism

Unverified ERC-721 named bvgs.net (two tokens, both held by 0xa7a4…ed64, also the contract owner). Each token has a bag of ETH, ERC-20 and NFTs and a stored key (getActiveBvgsPublicKeyForToken, readable by the holder; both tokens use 0x3fdc…0aa7, a key with no code and nonce 0 that the holder named when it minted). Every signed function (withdrawals 0xa327637d ETH, 0x4effa543 and 0x7efa05c8 NFT, 0xbc94902a and 0xc51d8ea5 batches; also 0x0be7b6bf and 0x4f923e78) first requires msg.sender == ownerOf(token) (NotOwner), then that the given hash equals the EIP-191 hash of keccak(1, stored key, this contract, token, nonce, operation) (InvalidMessageHash), then that ECDSA.recover of the hash equals the stored key (InvalidSignature), and bumps the nonce. 0xd7c59cc1(token, nonce, hash, signature, newKey) is the rotation: same three checks with operation 0, then stores newKey and emits KeyRotated(token). Read from a decompilation and confirmed on a local copy of the runtime code (mint, deposit, rotation signed by the old key; the stored key changed and KeyRotated was emitted). If the key's account takes real code, ecrecover returns nothing, every withdrawal and the rotation fail, and the bags' contents stay in the contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a key with code: the signed functions recover with ECDSA only (decompilation; no isValidSignature selector 0x1626ba7e in the dispatcher).
- Ruled out: a direct path without the key: the holder-only functions 0x45bdd67b and 0x1028c61d mint with an ERC-20 or NFT deposit, 0x7d6f643b and 0xb0facab3 and 0x5358fbda deposit, burn(uint256) leaves the bag in the contract (local copy), and transfers revert with 'Transfers are not allowed'; the owner's functions set the default URI and ownership only.
- Ruled out: a fixed gas amount: the recovery forwards all gas (the scanner found no gas constant), so nothing breaks under EIP-8151 with nobody migrating; the dossier lists no replay.
- Ruled out: the holder's own account: 0xa7a4…ed64 has an EIP-7702 delegation, but the contract checks it only as msg.sender, never by signature.

### Questions

- The rotation function's effect (it stores the new key) is shown on a local copy of the code, not by a rotation transaction on chain or by verified source; a reader with logs can look for a KeyRotated(uint256) log from this address after block 21,805,811.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
