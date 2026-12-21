---
id: contract-ab467160-rotate-signer-before-migrating
format: 2
title: bvgs.net bag keys must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Works until a bag's key account takes real code; the token holder can replace that key beforehand.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab4671604192eba2fd47bdb01700d36d3bb14fe4'
  code: bytecode
  code_url: https://etherscan.io/address/0xab4671604192eba2fd47bdb01700d36d3bb14fe4#code
  copies: 2
  family: 9c0c53e06706f1b2bc532ff0d8395f67
  upgradeable: 'no'
  admin: '0x3e498834fe543eca2f1c793b24b4080571a15a53'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Replace a token's key with the key-change function, signed by the old key, before that key's account takes
  real code.
evidence_level: bytecode
checks:
- id: keyslot
  bytecode: '0xab4671604192eba2fd47bdb01700d36d3bb14fe4'
  has: 5b845f52600d60205260405f20916001830194
  says: 'the key change reads the token''s record at keccak(tokenId, 13): its nonce and, one slot on, its key'
  for:
  - justification
  - what
- id: rotate
  bytecode: '0xab4671604192eba2fd47bdb01700d36d3bb14fe4'
  has: 5b1691160361070a57612828906134ce565b905580612858575b50507f984cbcf51cba481417bc4c1f7faacf7392a4cbcd6c7fb7888b24ed2e50a0be775f80a3005b7fffffffffffffffffffffffff0000000000000000000000000000000000000000825416179055828061283056
  says: the key change reverts unless the signer is the stored key, bumps the nonce, and stores a non-zero new key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invsig
  bytecode: '0xab4671604192eba2fd47bdb01700d36d3bb14fe4'
  has: 5b7f8baa579f
  says: the branch the signed functions take on a signer mismatch reverts with InvalidSignature()
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0xab4671604192eba2fd47bdb01700d36d3bb14fe4'
  has: 60015afa15
  says: the signer is recovered with the ecrecover precompile, passing all remaining gas
  for:
  - what
- id: nftout
  bytecode: '0xab4671604192eba2fd47bdb01700d36d3bb14fe4'
  has: 5b1691160361070a5761057c906134ce565b9055
  says: the NFT withdrawal reverts unless the recovered signer equals the token's stored key, then increments the
    nonce
  for:
  - evidence-1
  - what
- id: nftsend
  bytecode: '0xab4671604192eba2fd47bdb01700d36d3bb14fe4'
  has: 0000000081523060048201526001600160a01b039290921660248301526044820152905f908290606490829084905af1
  says: the NFT withdrawal then calls safeTransferFrom from this contract to the recipient
  for:
  - what
- id: rotcall
  call: '0xab4671604192eba2fd47bdb01700d36d3bb14fe4'
  from: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  data: '0x119cd9b7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000072f77a12ce94f49c4de2fcb13cefa6a70ee7fffe4a73e08e67726a9170fdcd9a300000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000090000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  says: the holder's key change for token 1, with a correct message hash and a signature not from the stored key,
    reverts with InvalidSignature()
  for:
  - action
  - evidence-1
  - justification
  - what
- id: keyread
  call: '0xab4671604192eba2fd47bdb01700d36d3bb14fe4'
  from: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  fn: getActiveBvgsPublicKeyForToken(uint256)(address)
  args:
  - 1
  is: '0x62d7c91e8da9ecacaf73e8222a53c336b843d5b2'
  says: token 1 has a stored key, 0x62d7…d5b2
  for:
  - what
- id: keycode
  code: '0x62d7c91e8da9ecacaf73e8222a53c336b843d5b2'
  is: empty
  says: token 1's key has no code today, so it signs
  for:
  - notes
- id: holder
  call: '0xab4671604192eba2fd47bdb01700d36d3bb14fe4'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  says: token 1 belongs to the account 0xa7a4…ed64
  for:
  - whose
- id: bag
  call: '0xab4671604192eba2fd47bdb01700d36d3bb14fe4'
  from: '0xa7a45b3a135efef1c1160ec18433fdaa1b74ed64'
  data: '0x34b250290000000000000000000000000000000000000000000000000000000000000001'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000d539a3a5edb713e6587e559a9d007ffff92bd9ab0000000000000000000000000000000000000000000000000000000000001625000000000000000000000000d539a3a5edb713e6587e559a9d007ffff92bd9ab0000000000000000000000000000000000000000000000000000000000001625'
  says: token 1's bag lists PixelBeasts (0xd539…d9ab) token 5669
  for:
  - evidence-2
  - whose
- id: nftowner
  call: '0xd539a3a5edb713e6587e559a9d007ffff92bd9ab'
  fn: ownerOf(uint256)(address)
  args:
  - 5669
  is: '0xab4671604192eba2fd47bdb01700d36d3bb14fe4'
  says: PixelBeasts token 5669 is held by this contract
  for:
  - evidence-2
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ab467160, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: bvgs.net (unverified): each token''s bag needs its stored key''s ECDSA signature for every withdrawal,
    and the key change needs the old key''s signature too; no ERC-1271, no owner rescue, transfers disabled. PQ-17,
    INFORMATIONAL (re-rated from LOW), funds-locked if the key''s account migrates unprepared; candidate on bytecode.
    Refuter agrees; its note on swapped key/nonce slots in one check note is fixed.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Stored per-token key compared with recovered signer (rotate, nftout, invsig bytes; rotcall reverts 0x8baa579f); 0x119cd9b7 rotates the key; bag NFT held by contract."
  claims: "87488fcfb77c749c807c7ab209bbd61b6d9f4ae330ee61c924751fbab9912069"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the holder loses; it sends the transaction itself (checked as the token's owner) and first calls the key's wallet, which vouches for its signature; a signed rotation can also set a new key."
related: []
---

## What happens

Each bvgs.net token holds a bag of assets; its holder takes them out with a signature from a key stored for that token. If that key's account takes real code, its signatures stop counting, so the bag and the key change itself stay locked. An EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0xab4671604192eba2fd47bdb01700d36d3bb14fe4#code) reverts withdrawals and the key change unless the recovered signer is the token's stored key.
- Token 1's bag lists [PixelBeasts #5669](https://etherscan.io/nft/0xd539a3a5edb713e6587e559a9d007ffff92bd9ab/5669), which this contract owns.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. Each token has a record at keccak(tokenId, slot 13): the key address and a nonce. The signed functions (selectors 0x119cd9b7, 0x4a78aba9, 0x59088dcf, 0x9c3437c9, 0xaf25b2c3, 0xbd032a7e, 0xd5c9302e) require the caller to be the token's holder (NotOwner), rebuild an eth_sign hash of packed fields (an argument, the stored key, this address, the token id, the nonce, an operation byte, encoded arguments), require it to equal the hash passed in (InvalidMessageHash), recover the signer with OpenZeppelin's ECDSA through the precompile with all gas, and revert with InvalidSignature unless it equals the stored key. Then the nonce is incremented. 0xd5c9302e then sends an NFT from the bag with safeTransferFrom. 0x119cd9b7 (operation byte 0) stores the address argument as the new key when it is not zero, so the old key must sign its own replacement. A call to 0x119cd9b7 from the holder with a correct hash and a wrong signature reverts with InvalidSignature, which shows the recovery is compared with the stored key.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: the recovery passes all remaining gas to the precompile (PUSH1 1, GAS, STATICCALL).
- Ruled out: an ERC-1271 path for a key with real code: the final ERC-1271 selector 0x1626ba7e is absent from the code, and the recovered address is compared directly with the stored key.
- Ruled out: a contract-owner way out: the owner-only modifier guards only transferOwnership, renounceOwnership and setDefaultMetadataURI; deposits and burn move nothing out of a bag; transferFrom reverts with 'Transfers are not allowed'.
- Ruled out: an unset key: token 1's key is 0x62d7c91e8da9ecacaf73e8222a53c336b843d5b2, an account with no code and nonce 0, so it can sign today.

### Questions

- Who holds the bag keys (the token holder, a bvgs.net service or a device) cannot be read from the chain; the action is written for whoever holds a key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
