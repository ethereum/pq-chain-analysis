---
id: crosstowernft1155v2-e12f8976-rotate-signer-before-migrating
format: 2
title: NFT collection's signed minting stops if its owner's key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; the owner can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe12f8976d7afc4f90fb85bacfbb9145d13daf556'
  name: CrossTowerNFT1155V2
  code: verified
  code_url: https://etherscan.io/address/0xe12f8976d7afc4f90fb85bacfbb9145d13daf556#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Hand ownership to a new key with transferOwnership before moving the owner account to real code.
evidence_level: source
checks:
- id: verify
  source: '0xe12f8976d7afc4f90fb85bacfbb9145d13daf556'
  file: contracts/ERC1155.sol
  line: 728
  has: require(owner == ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)), sign.v,
    sign.r, sign.s), "Owner sign verification failed");
  says: the recovered signer must equal the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xe12f8976d7afc4f90fb85bacfbb9145d13daf556'
  file: contracts/ERC1155.sol
  lines:
  - 731
  - 736
  has: verifySign(uri, msg.sender, sign);
  says: mint checks the owner's signature for the caller before minting to the caller
  for:
  - evidence-1
  - what
- id: transfer
  source: '0xe12f8976d7afc4f90fb85bacfbb9145d13daf556'
  file: contracts/ERC1155.sol
  lines:
  - 711
  - 714
  has: function transferOwnership(address newOwner) public onlyOwner returns(bool){
  says: the owner can replace the owner, and so the signing key, by a direct call
  for:
  - action
  - evidence-2
  - justification
- id: owner
  storage: '0xe12f8976d7afc4f90fb85bacfbb9145d13daf556'
  slot: '0xe'
  is: '0x0000000000000000000000003f4b7bce967c668813dab8bcb20581d010c6a6f7'
  says: the owner that verifySign compares with is 0x3f4b7bce967c668813dab8bcb20581d010c6a6f7
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x3f4b7bce967c668813dab8bcb20581d010c6a6f7'
  is: empty
  says: the owner is an account without code at the block
  for:
  - what
- id: ownernonce
  nonce: '0x3f4b7bce967c668813dab8bcb20581d010c6a6f7'
  min: 41
  says: the owner key has sent transactions, so it is live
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
- who: r-e12f8976, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CrossTowerNFT1155V2: signed mints need an ECDSA signature recovered to the stored owner (slot
    14), no ERC-1271 path. PQ-17 migration notice, re-rated LOW to INFORMATIONAL: it breaks only if the owner''s
    account takes real code, and the owner (live, nonce 41, no code) can move ownership with transferOwnership first.
    mintAndTransfer mints without a signature but only for the stored transferProxy. The refuter agreed on every
    part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint requires ecrecover == owner (ERC1155.sol:728, 731-736), owner slot 14 is a codeless EOA with nonce 41, and onlyOwner transferOwnership (711-716) lets it rotate the key"
  claims: "78a518a6815835b2cca19759fed67481a4070be3c2cc2b4e197d85d67d847ab2"
related: []
---

## What happens

This ERC-1155 collection lets anyone mint a token when the owner signed its URI for that caller. The signature is recovered with ECDSA and compared with the stored owner, an ordinary account today. If that account takes real code, these mints fail; an EIP-7702 delegation keeps working.

## Evidence

- [verifySign](https://etherscan.io/address/0xe12f8976d7afc4f90fb85bacfbb9145d13daf556#code) requires that the recovered signer equal the stored owner; mint calls it before minting.
- [transferOwnership](https://etherscan.io/address/0xe12f8976d7afc4f90fb85bacfbb9145d13daf556#code) lets the owner, by a direct call, set a new owner, who then signs mints.

## Reviewer notes

### Mechanism

mint (lines 731-737) marks sign.nonce used, then verifySign (lines 726-729) hashes this contract, the caller, the URI and the nonce with the eth_sign prefix, recovers the signer with ecrecover and requires it to equal the owner variable of CrossTowerNFT1155V2 (storage slot 14, which shadows the parent's owner in slot 12; both hold 0x3f4b7bce967c668813dab8bcb20581d010c6a6f7 at the block, an account with no code and nonce 41). On success the caller gets a new token id. transferOwnership (lines 711-716) is onlyOwner, checked against msg.sender, so the owner can call it directly even after its account takes real code and name a new signing key. lastTokenId reads 5, so four tokens were minted by either path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for an owner with code: verifySign has none (lines 726-729).
- Ruled out: a second mint path: mintAndTransfer (lines 607-616) mints without the owner's signature, but only when called by the stored transferProxy 0x3ee7fd3f5c3f93273d7afa49abe75c61695d068a, a contract; ordinary callers cannot use it, so the signed mint is their only way in.
- Ruled out: an unused implementation: the address is not a proxy target; the EIP-1967 slots are empty and its own storage holds an owner, a transferProxy and a token counter of 5.
- Ruled out: a rated issue: nothing fails under the change unless the owner's account takes real code; the recovery forwards all gas (a Solidity ecrecover call), no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
