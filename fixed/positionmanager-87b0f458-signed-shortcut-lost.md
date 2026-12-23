---
id: positionmanager-87b0f458-signed-shortcut-lost
format: 2
title: Approved accounts that move to real code lose position NFT permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only on moving to real code; owners and operators keep approve, single-token approvees have
  no direct path.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x87b0f458d8f1acd28a83a748bffbe24bd6b701b1'
  name: PositionManager
  code: verified
  code_url: https://etherscan.io/address/0x87b0f458d8f1acd28a83a748bffbe24bd6b701b1#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell owners and all-token operators to use approve once they take real code; an account approved for one
  token acts on it directly.
evidence_level: source
checks:
- id: permit-entry
  source: '0x87b0f458d8f1acd28a83a748bffbe24bd6b701b1'
  file: src/base/PermitERC721.sol
  line: 142
  has: function permit(
  says: permit is an external function of the position NFT
  for:
  - what
- id: permit-nomod
  source: '0x87b0f458d8f1acd28a83a748bffbe24bd6b701b1'
  file: src/base/PermitERC721.sol
  line: 147
  has: ) external {
  says: permit is declared external with no modifier
  for:
  - notes
- id: ctor
  source: '0x87b0f458d8f1acd28a83a748bffbe24bd6b701b1'
  file: src/PositionManager.sol
  line: 115
  has: constructor(
  says: the pool factories and the permit domain are set in the constructor, not by an initializer
  for:
  - notes
- id: recover
  source: '0x87b0f458d8f1acd28a83a748bffbe24bd6b701b1'
  file: src/base/PermitERC721.sol
  line: 161
  has: (address recoveredAddress, ) = ECDSA.tryRecover(digest, signature_);
  says: permit recovers an address from the signature with ECDSA
  for:
  - evidence-1
  - what
- id: approved-cmp
  source: '0x87b0f458d8f1acd28a83a748bffbe24bd6b701b1'
  file: src/base/PermitERC721.sol
  lines:
  - 258
  - 259
  has: (recoveredAddress_ != address(0) && _isApprovedOrOwner(recoveredAddress_, tokenId_));
  says: the recovered address counts when it is the token's owner or an approved account
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-1271
  source: '0x87b0f458d8f1acd28a83a748bffbe24bd6b701b1'
  file: src/base/PermitERC721.sol
  lines:
  - 264
  - 265
  has: ownerOf(tokenId_),
  says: SignatureChecker is asked about the token's owner only
  for:
  - evidence-1
  - what
- id: or-check
  source: '0x87b0f458d8f1acd28a83a748bffbe24bd6b701b1'
  file: src/base/PermitERC721.sol
  line: 270
  has: isValidPermit_ = (isOwnerOrApproved || isValidSignature);
  says: either the ECDSA match or the owner's SignatureChecker answer passes permit
  for:
  - evidence-1
- id: sc-1271
  source: '0x87b0f458d8f1acd28a83a748bffbe24bd6b701b1'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 35
  - 36
  has: abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature)
  says: after a failed ECDSA match the checker asks the signer's isValidSignature with the full signature
  for:
  - what
- id: approve-guard
  source: '0x87b0f458d8f1acd28a83a748bffbe24bd6b701b1'
  file: lib/openzeppelin-contracts/contracts/token/ERC721/ERC721.sol
  line: 117
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender()),
  says: a direct approve call is open to the owner and to operators approved for all
  for:
  - action
  - evidence-2
  - justification
- id: mint-id
  source: '0x87b0f458d8f1acd28a83a748bffbe24bd6b701b1'
  file: src/PositionManager.sol
  line: 258
  has: tokenId_ = _nextId++;
  says: each mint takes the next id from _nextId
  for:
  - what
- id: next-id
  storage: '0x87b0f458d8f1acd28a83a748bffbe24bd6b701b1'
  slot: '0x9'
  is: '0x0000000000000000000000000000000000000000000000000000000000000004'
  says: '_nextId is 4: three position tokens have been minted'
  for:
  - what
- id: owner-1
  storage: '0x87b0f458d8f1acd28a83a748bffbe24bd6b701b1'
  slot: '0xe90b7bceb6e7df5418fb78d8ee546e97c83a08bbccc01a0644d599ccd2a7c2e0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: token 1 has no owner at the block
  for:
  - what
- id: owner-2
  storage: '0x87b0f458d8f1acd28a83a748bffbe24bd6b701b1'
  slot: '0x679795a0195a1b76cdebb7c51d74e058aee92919b8c3389af86ef24535e8a28c'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: token 2 has no owner at the block
  for:
  - what
- id: owner-3
  storage: '0x87b0f458d8f1acd28a83a748bffbe24bd6b701b1'
  slot: '0x88601476d11616a71c5be67555bd1dff4b1cbf21533d2669b768b61518cfe1c3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: token 3 has no owner at the block
  for:
  - what
- id: status
  storage: '0x87b0f458d8f1acd28a83a748bffbe24bd6b701b1'
  slot: '0x7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: slot 7 is the reentrancy flag at rest, which confirms the layout behind slots 2 and 9
  for:
  - what
- id: exists
  source: '0x87b0f458d8f1acd28a83a748bffbe24bd6b701b1'
  file: src/base/PermitERC721.sol
  line: 265
  has: ownerOf(tokenId_),
  says: permit calls ownerOf, which reverts for a token that does not exist
  for:
  - what
- id: mint-open
  source: '0x87b0f458d8f1acd28a83a748bffbe24bd6b701b1'
  file: src/PositionManager.sol
  lines:
  - 254
  - 256
  has: if (!_isAjnaPool(pool_, poolSubsetHash_)) revert NotAjnaPool();
  says: mint has no role check; it only requires a pool from its factories
  for:
  - what
- id: sc-magic
  source: '0x87b0f458d8f1acd28a83a748bffbe24bd6b701b1'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  line: 40
  has: abi.decode(result, (bytes32)) == bytes32(IERC1271.isValidSignature.selector));
  says: the owner's code counts only when it returns the ERC-1271 magic value
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approved-def
  source: '0x87b0f458d8f1acd28a83a748bffbe24bd6b701b1'
  file: lib/openzeppelin-contracts/contracts/token/ERC721/ERC721.sol
  line: 241
  has: getApproved(tokenId) == spender
  says: an address approved for a single token counts as approved in the permit check
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-87b0f458, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this Ajna PositionManager''s permit matches
    an owner or approved account by ECDSA only and asks only the owner through ERC-1271; owners and all-token operators
    keep approve. Dormant: no token exists at the block and anyone can mint. The first refuter''s objections (single-token
    approvees and owners without ERC-1271 code) and the second''s (the action) are corrected on the card; the third
    refuter agreed (PQ-19, not PQ-21) and the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _checkSignature (PermitERC721.sol 258-270) matches approved accounts by ECDSA only and asks only ownerOf via ERC-1271; approve (ERC721 117) and dormancy (_nextId 4, _owners[1..3] empty) hold"
  claims: "51718aef743219e63bb1a1c996d5e05c410423f3c5b360a00d2a0e24280b8145"
related: []
---

## What happens

Permit approves a spender for a position NFT by signature. An approved account is matched by ECDSA only and stops counting once it takes real code; the owner then counts only if its new code answers ERC-1271. No token exists at the block, so permit is dormant.

## Evidence

- [permit](https://etherscan.io/address/0x87b0f458d8f1acd28a83a748bffbe24bd6b701b1#code) accepts an ECDSA signer that is owner or approved, or the owner's ERC-1271 answer.
- [approve](https://etherscan.io/address/0x87b0f458d8f1acd28a83a748bffbe24bd6b701b1#code) admits only the owner or an operator approved for all; an address approved for one token has no direct approve.

## Reviewer notes

### Mechanism

permit (PermitERC721.sol 142-166) checks the deadline, builds the EIP-712 digest with the token's nonce, recovers an address with tryRecover (161) and passes it to _checkSignature (250-271). That accepts the recovered address when it is non-zero and owner or approved for the token (258-259, ERC721 _isApprovedOrOwner 241), or when SignatureChecker.isValidSignatureNow accepts the signature for ownerOf(tokenId) (263-268). The checker tries ECDSA first and then calls the owner's isValidSignature(hash, signature) with the full signature (SignatureChecker 30-40). Under EIP-8151 an owner with real code is still asked through ERC-1271; an approved account (single-token approval or operator) is matched only by ECDSA. approve (ERC721 112-122) is open to the owner and to operators approved for all. Guards on the path: deadline (caller's argument), the token must exist (ownerOf), the token's nonce. permit carries no modifier (147), so no pause or role gates it. At the block _nextId is 4 and _owners[1..3] are empty: no token exists, so permit reverts at ownerOf; mint (254-256) has no role check and reopens it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The owner losing permit outright: the owner is asked through ERC-1271 with the full signature (owner-1271, sc-1271) and counts when its code returns the magic value (sc-magic).
- Ruled out: A proxy or an implementation used elsewhere: the contract sets its pool factories and permit domain in its constructor (ctor).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
