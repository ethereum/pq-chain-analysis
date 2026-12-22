---
id: chainzokustorednftpartners-f4ec73d9-rotate-signer-before-migrating
format: 2
title: NFT store's signing key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signing key's account takes real code; the owner or an admin can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4ec73d92fe314b38d8f0c7c97dd505e7111124e'
  name: ChainZokuStoredNftPartners
  code: verified
  code_url: https://etherscan.io/address/0xf4ec73d92fe314b38d8f0c7c97dd505e7111124e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x76de050980cbedbca6bec638637016ea5d467d7e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signing key with setSignAddress before moving its account to real code.
evidence_level: source
checks:
- id: transfer
  source: '0xf4ec73d92fe314b38d8f0c7c97dd505e7111124e'
  file: contracts/ZokuStoreByChainZoku/libs/StoreNFT.sol
  lines:
  - 29
  - 31
  has: signedUnique(_canTransfer(_collection, _id, _count, _signatureId), _signatureId, _signature)
  says: Transfer sends the held NFT to the caller after the signedUnique check
  for:
  - what
- id: require
  source: '0xf4ec73d92fe314b38d8f0c7c97dd505e7111124e'
  file: contracts/ZokuStoreByChainZoku/libs/Signature.sol
  line: 24
  has: 'require(checkSignature(_hash, _signature) == signAddress, "Signature error : bad result");'
  says: the recovered signer must equal the stored signAddress
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xf4ec73d92fe314b38d8f0c7c97dd505e7111124e'
  file: contracts/ZokuStoreByChainZoku/libs/Signature.sol
  line: 38
  has: return ECDSA.recover(
  says: the signer is recovered with ECDSA only
  for:
  - evidence-1
  - what
- id: setter
  source: '0xf4ec73d92fe314b38d8f0c7c97dd505e7111124e'
  file: contracts/ZokuStoreByChainZoku/libs/Signature.sol
  lines:
  - 33
  - 35
  has: function setSignAddress(address _signAddress) public virtual onlyOwnerOrAdmins {
  says: the owner or an admin can replace the signing key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  source: '0xf4ec73d92fe314b38d8f0c7c97dd505e7111124e'
  file: contracts/ZokuStoreByChainZoku/libs/StoreNFT.sol
  line: 34
  has: function TransferByAdmin(address _to, address _collection, uint256 _id, uint256 _count) external onlyOwnerOrAdmins
    nonReentrant {
  says: the owner or an admin can send a held NFT without a signature
  for:
  - what
- id: signer
  call: '0xf4ec73d92fe314b38d8f0c7c97dd505e7111124e'
  fn: signAddress()(address)
  is: '0x85097C7eE2451C6a035B7DA79C3f897BdF5c2483'
  says: the stored signing key at the block
  for:
  - evidence-1
- id: signercode
  code: '0x85097c7ee2451c6a035b7da79c3f897bdf5c2483'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - notes
- id: owner
  call: '0xf4ec73d92fe314b38d8f0c7c97dd505e7111124e'
  fn: owner()(address)
  is: '0x76De050980cbedBcA6bec638637016eA5D467d7e'
  says: the owner that can replace the key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x76de050980cbedbca6bec638637016ea5d467d7e'
  is: 65
  says: the owner has sent 65 transactions, a live key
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
- who: r-f4ec73d9, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Chainzoku''s NFT store sends an NFT only on a transfer signed with ECDSA by one stored key; no
    ERC-1271 path. The owner or an admin (live accounts) replaces it with setSignAddress, so it breaks only if the
    key migrates unprepared: a migration notice, PQ-17 INFORMATIONAL (was LOW), a candidate. Owner and admins can
    also send held NFTs without a signature. Open question: which NFTs the store holds and whether anyone claimed
    through the signed path (transfer logs only), so whose stays empty. The refuter agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signature.sol:24 requires ECDSA.recover (line 38) to equal signAddress, set by onlyOwnerOrAdmins setSignAddress (33-35); signer has no code, nonce 0; owner nonce 65"
  claims: "ac777791660d8c6a19bd45975f265f7b4622aff01aefa34f015a0b1af600ee5a"
related: []
---

## What happens

This store sends a user an NFT it holds when a stored signing key has signed that transfer with ECDSA. If that key's account takes real code, these signed claims fail; an EIP-7702 delegation keeps working. The owner or an admin can set a new key, and can still send NFTs directly.

## Evidence

- The [verified source](https://etherscan.io/address/0xf4ec73d92fe314b38d8f0c7c97dd505e7111124e#code) requires the ECDSA signer of each signed transfer to equal the stored signAddress.
- setSignAddress lets the [owner](https://etherscan.io/address/0x76de050980cbedbca6bec638637016ea5d467d7e) or an admin replace that key.

## Reviewer notes

### Mechanism

Transfer and TransferBatch (StoreNFT.sol lines 29-49) run the signedUnique modifier (Signature.sol lines 22-27): the signature id must be unused, and checkSignature (line 37-39, OpenZeppelin ECDSA.recover over the eth_sign prefix of a hash of sender, collection, ids, counts, id and HASH_SIGN) must return the stored signAddress. The store then sends the ERC-721 or ERC-1155 tokens it holds to the caller. setSignAddress (line 33-35) is onlyOwnerOrAdmins and not gated by the multisig contract. TransferByAdmin and TransferBatchByAdmin (lines 34-36, 51-55) let the owner or an admin send any held NFT without a signature; TransferExternal lets whitelisted contracts do the same.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: checkSignature is pure and only calls ECDSA.recover (Signature.sol line 37-39).
- Ruled out: an unset key: signAddress is 0x85097c7ee2451c6a035b7da79c3f897bdf5c2483 at the block, an account with no code and nonce 0 (presumed live).
- Ruled out: a proxy or upgrade path: the scaffold found no proxy slots and no delegatecall; the owner is an account without code, nonce 65.
- Ruled out: a dead owner: owner() is 0x76de…7d7e, an account that has sent 65 transactions.

### Questions

- Which NFTs does this store hold at block 26,438,999, and has anyone claimed through the signed Transfer path? Only transfer logs to this address show it; until read, the card does not say what is at stake or whose it is.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
