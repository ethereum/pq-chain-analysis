---
id: aspectabuildersachievement-14cee3b7-rotate-signer-before-migrating
format: 2
title: Aspecta achievement NFT stops minting if its owner moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner's account takes real code, and the owner can hand ownership to a
  new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x14cee3b75444d82e25ae32601748ab53be661512'
  name: AspectaBuildersAchievement
  project: aspecta
  code: verified
  code_url: https://etherscan.io/address/0x14cee3b75444d82e25ae32601748ab53be661512#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd70ced3de8aafe99b5202ed4f6ba24c4029b39d8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new signing key with transferOwnership before moving the owner's account to real
  code.
evidence_level: source
checks:
- id: claim
  source: '0x14cee3b75444d82e25ae32601748ab53be661512'
  file: AspectaBuildersAchievement.sol
  lines:
  - 2535
  - 2539
  has: _verifyClaiming(request);
  says: claim verifies the signed claiming request first
  for:
  - what
- id: mint
  source: '0x14cee3b75444d82e25ae32601748ab53be661512'
  file: AspectaBuildersAchievement.sol
  line: 2542
  has: _mint(request.data.recipient, newItemId);
  says: claim then mints the next token to the recipient
  for:
  - what
- id: recover
  source: '0x14cee3b75444d82e25ae32601748ab53be661512'
  file: AspectaBuildersAchievement.sol
  line: 2585
  has: if (ECDSA.recover(digest, signature.v, signature.r, signature.s) != owner()) {
  says: the claim's signer is recovered with ECDSA and must equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x14cee3b75444d82e25ae32601748ab53be661512'
  file: AspectaBuildersAchievement.sol
  line: 2427
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can name a new owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: checkowner
  source: '0x14cee3b75444d82e25ae32601748ab53be661512'
  file: AspectaBuildersAchievement.sol
  line: 2407
  has: if (owner() != _msgSender()) {
  says: onlyOwner compares the caller with the owner, without a signature
  for:
  - action
  - evidence-2
- id: owner
  call: '0x14cee3b75444d82e25ae32601748ab53be661512'
  fn: owner()(address)
  is: '0xd70ced3de8aafe99b5202ed4f6ba24c4029b39d8'
  says: the owner at the block
  for:
  - action
  - justification
- id: owner-eoa
  code: '0xd70ced3de8aafe99b5202ed4f6ba24c4029b39d8'
  is: empty
  says: the owner's account has no code at the block
  for:
  - justification
- id: owner-nonce
  nonce: '0xd70ced3de8aafe99b5202ed4f6ba24c4029b39d8'
  is: 38
  says: the owner key has sent 38 transactions
  for:
  - notes
- id: minted
  call: '0x14cee3b75444d82e25ae32601748ab53be661512'
  fn: ownerOf(uint256)(address)
  args:
  - 16
  is: '0xe9d93b62f6cd0ad8a55be1cbf199c90fb8da182c'
  says: token 16 exists
  for:
  - notes
- id: not-minted
  call: '0x14cee3b75444d82e25ae32601748ab53be661512'
  fn: ownerOf(uint256)(address)
  args:
  - 17
  reverts: true
  says: token 17 does not exist
  for:
  - notes
- id: team
  source: '0x14cee3b75444d82e25ae32601748ab53be661512'
  file: AspectaBuildersAchievement.sol
  line: 2500
  has: ERC721("Aspecta Builders Achievement", "ASP")
  says: the verified source names the collection after Aspecta
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-14cee3b7, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AspectaBuildersAchievement mints an achievement NFT only through claim, which requires an ECDSA
    signature by owner() (no ERC-1271 path, no pause or cap; deadlines per request). The owner is an account with
    no code (nonce 38); claims stop only if it moves to real code: a migration notice, INFORMATIONAL, PQ-17 (was
    LOW). The owner hands signing to a new key with transferOwnership first; the old row''s setTrustedForwarder
    does not change the key. Unredeemed claims are free vouchers the owner can void without migrating, so not a
    rechecked signature. Holds nothing; whose stays empty. The project slug rests on the collection name in the
    verified source; I ask the lead to confirm it on the task. Refuter agreed; no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim mints only after ECDSA.recover equals owner() (line 2585, no ERC-1271); onlyOwner transferOwnership (2427, 2407) lets the owner rotate; owner is a codeless key"
  claims: "391d7fedf4840cf4c43f4e54adfc8ce369f15c1eab23ac31366e60dd1ead7f99"
related: []
---

## What happens

This NFT contract mints an achievement to anyone who presents a claim signed with ECDSA by the contract's owner. If the owner's account takes real code, new claims are refused until ownership moves to another key; an EIP-7702 delegation keeps working.

## Evidence

- [_verifyClaiming](https://etherscan.io/address/0x14cee3b75444d82e25ae32601748ab53be661512#code) recovers the claim's signer with ECDSA and refuses any claim not signed by owner().
- [transferOwnership](https://etherscan.io/address/0x14cee3b75444d82e25ae32601748ab53be661512#code) lets the owner name a new owner, whose key then signs claims.

## Reviewer notes

### Mechanism

claim (line 2535) calls _verifyClaiming (line 2539), which checks the deadline, marks the packed signature used, builds an EIP-712 digest of recipient, identifier, data and deadline, and reverts with InvalidSignature unless ECDSA.recover of the digest equals owner() (line 2585). On success claim mints the next token id to the recipient (line 2542). There is no ERC-1271 branch. Ownable.transferOwnership (line 2427) is onlyOwner, which compares owner() with msg.sender (line 2407, _msgSender returns msg.sender at line 1850), so an owner whose account has code can still call it. At block 26,438,999 owner() is 0xd70ced3de8aafe99b5202ed4f6ba24c4029b39d8, an account with no code and nonce 38. Token ids 0 to 16 exist and 17 does not.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct mint by the owner without a signature: the only call to _mint is in claim (line 2542), after _verifyClaiming.
- Ruled out: an ERC-1271 path for an owner with code: _verifyClaiming compares only the ECDSA-recovered address with owner() (line 2585).
- Ruled out: a stale or unset key: owner() at the block is an account with no code and nonce 38.
- Ruled out: the trusted forwarder: setTrustedForwarder only stores an address; _msgSender is not overridden and the forwarder plays no part in claim.
- Ruled out: a fixed gas amount: the source recovers through Solidity's builtin ecrecover (line 229) and writes no gas amount for it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
