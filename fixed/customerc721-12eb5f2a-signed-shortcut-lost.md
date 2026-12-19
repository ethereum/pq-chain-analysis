---
id: customerc721-12eb5f2a-signed-shortcut-lost
format: 2
title: NFT permit signatures stop counting after migration to real code
status: confirmed
severity: INFORMATIONAL
justification: Migration to real code disables the signer's permit shortcut; direct approval remains available.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12eb5f2a06558e38b42f3f3d7ea9d4d58087447a'
  name: CustomERC721
  code: verified
  code_url: https://etherscan.io/address/0x12eb5f2a06558e38b42f3f3d7ea9d4d58087447a#code
  copies: 2
  family: 44bbfcc57b64a4967acc4a0686b33c14
  upgradeable: 'no'
  admin: '0x46382b95147ffcb6bc534bb7520cc5a0bcfb4bfe'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders and operators to prepare direct approve calls before moving their signing accounts to real
  code.
evidence_level: source
checks:
- id: permit
  source: '0x12eb5f2a06558e38b42f3f3d7ea9d4d58087447a'
  file: ERC721 contracts/CustomERC721.sol
  lines:
  - 38
  - 65
  has: signer == owner || isApprovedForAll(owner, signer)
  says: The deadline- and nonce-bound permit approves a spender after recovering the holder or an approved operator.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x12eb5f2a06558e38b42f3f3d7ea9d4d58087447a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 185
  - 195
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recovery uses the precompile and treats a failed recovery as an invalid signature.
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x12eb5f2a06558e38b42f3f3d7ea9d4d58087447a'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  lines:
  - 92
  - 95
  has: _approve(to, tokenId, _msgSender());
  says: Direct approval supplies the caller as authorization, without a signature.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approval-auth
  source: '0x12eb5f2a06558e38b42f3f3d7ea9d4d58087447a'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  lines:
  - 375
  - 399
  has: owner != auth && !isApprovedForAll(owner, auth)
  says: Approval accepts the holder or an approved operator and writes the token approval.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: next
  call: '0x12eb5f2a06558e38b42f3f3d7ea9d4d58087447a'
  fn: nextTokenId()(uint256)
  is: 0
  says: The mint counter has not advanced at the block.
  for:
  - what
- id: mint
  source: '0x12eb5f2a06558e38b42f3f3d7ea9d4d58087447a'
  file: ERC721 contracts/CustomERC721.sol
  lines:
  - 97
  - 112
  has: function safeMint(address to) public onlyOwner
  says: Both mint entry points advance the counter and are available to the owner without a phase or supply cap.
  for:
  - what
- id: owner
  call: '0x12eb5f2a06558e38b42f3f3d7ea9d4d58087447a'
  fn: owner()(address)
  is: '0x46382b95147ffcb6bc534bb7520cc5a0bcfb4bfe'
  says: The contract owner controls minting.
  for:
  - what
- id: owner-code
  code: '0x46382b95147ffcb6bc534bb7520cc5a0bcfb4bfe'
  is: empty
  says: The minting owner is an externally owned account at the block.
  for:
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
- who: r-12eb5f2a, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NFT permits are not active at the block because the mint counter has not advanced. The owner
    can mint through safeMint or safeMintBatch; permits then authorize holders or operators beside direct approve.
    INFORMATIONAL PQ-19 applies to a signer migrating to real code. The reader accepted the source and pinned checks
    without changes.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit and direct approval authorize the same holder or operator; pinned mint-counter and owner checks support dormancy and the cited mint functions can create tokens."
  claims: "aa872763b3af91fd8ff52ef7f02f2e05dd4e46317ec3f87507c191a6e596a758"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit and direct approval authorize the same holder or operator; pinned mint-counter and owner checks support dormancy and the cited mint functions can create tokens."
  claims: "aa872763b3af91fd8ff52ef7f02f2e05dd4e46317ec3f87507c191a6e596a758"
related: []
---

## What happens

NFT permits are not active at the block; the owner can mint with safeMint or safeMintBatch. Permits trust holder or operator ECDSA signatures. Under EIP-8151, a signer moving to real code loses this shortcut, not direct approve; EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x12eb5f2a06558e38b42f3f3d7ea9d4d58087447a#code) accepts the token holder or an approved operator's recovered signature.
- [approve](https://etherscan.io/address/0x12eb5f2a06558e38b42f3f3d7ea9d4d58087447a#code) lets the holder or an approved operator authorize a spender directly.

## Reviewer notes

### Mechanism

permit checks the deadline, reads ownerOf(tokenId), hashes spender/tokenId/current nonce/deadline using EIP712, recovers an ECDSA signer, and accepts the holder or an isApprovedForAll operator. It increments the nonce and writes approval. No ERC-1271 branch exists. Direct approve authorizes the caller as holder or operator without recovery. batchPermitAndTransfer skips permit when the caller is already authorized. nextTokenId is 0 at the pinned block, so no NFTs have been minted; safeMint and safeMintBatch can create them, guarded by the current EOA owner. There is no pause, mint window or supply cap. EIP-8151's real-code restriction affects future signing holders or operators, not all permit users. Transfer increments the nonce. No holdings claim is made.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 fallback: permit calls ECDSA.recover unconditionally; the library rejects failed recovery.
- Ruled out: Permanent closure: no tokens have been minted, but owner-only safeMint and safeMintBatch remain available to the checked owner.
- Ruled out: Only-exit interpretation: direct approve and transferFrom exist; batchPermitAndTransfer also skips permit for an already authorized caller.
- Ruled out: Deferred third-party reliance: this is an approval shortcut; transfers change the token nonce and ownership.
- Ruled out: Fixed recovery gas: the library uses Solidity ecrecover, not a fixed 3000-gas assembly call. No replay was supplied or claimed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
