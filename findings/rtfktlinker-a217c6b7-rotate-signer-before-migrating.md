---
id: rtfktlinker-a217c6b7-rotate-signer-before-migrating
format: 2
title: RTFKT signed tag linking stops if its signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; an authorized owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  name: RTFKTLinker
  project: rtfkt
  code: verified
  code_url: https://etherscan.io/address/0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: team
  source: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  file: Linking.sol
  line: 4
  has: RTFKT Legal Overview
  says: the verified source carries RTFKT's legal header
  for:
  - project
  - what
- id: team-code
  source: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  file: Storage.sol
  line: 6
  has: keccak256("rtfkt.linking.storage")
  says: the contract's own storage namespace names RTFKT in code, not only in a comment
  for:
  - project
- id: approvedreq
  source: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  file: Linking.sol
  line: 56
  has: require(LinkingStorage.isAuthorizedCollection(collectionAddress), "This collection has not been approved");
  says: linkNft requires an approved collection
  for:
  - what
- id: linkfn
  source: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  file: Linking.sol
  line: 57
  has: require(_isValidSignature(_hash(collectionAddress, tokenId, tagId), signature), "Invalid signature");
  says: linkNft requires the signer's signature
  for:
  - evidence-1
  - what
- id: valid
  source: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  file: Linking.sol
  line: 174
  has: return digest.toEthSignedMessageHash().recover(signature) == LinkingStorage.getSigner();
  says: the signature is recovered with ECDSA and compared with the stored signer, with no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: setsig
  source: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  file: Linking.sol
  line: 116
  has: function setSigner(address newSigner) public isAuthorizedOwner {
  says: an authorized owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: toggle
  source: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  file: Linking.sol
  line: 130
  has: function toggleAuthorizedCollection(address[] calldata collectionAddress) public isAuthorizedOwner {
  says: an authorized owner can flip a collection's approval
  for:
  - evidence-2
  - what
- id: force
  source: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  file: Linking.sol
  lines:
  - 152
  - 153
  has: require(LinkingStorage.isAuthorizedCollection(collectionAddress), "This collection has not been approved");
  says: forceLinking, the owner's link without a signature, also needs an approved collection
  for:
  - notes
- id: signer
  call: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  fn: getSigner()(address)
  is: '0xd05472c1d4994181fa4e80b80b0f1bf91d1c551c'
  says: the stored signer at the block
  for:
  - action
  - what
- id: signer-code
  code: '0xd05472c1d4994181fa4e80b80b0f1bf91d1c551c'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: owner-slot
  storage: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  slot: '0x02bbb096b1baba6c55d0766c689081771da2e7baf99dd5c29f8381faa696f392'
  is: 1
  says: authorizedOwners[0x623f…f98c] is true at the block
  for:
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0x623fc4f577926c0aadaef11a243754c546c1f98c'
  min: 6901
  says: the authorized owner key has sent at least 6,901 transactions
  for:
  - notes
- id: setsig-ok
  call: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0x623fc4f577926c0aadaef11a243754c546c1f98c'
  is: ''
  says: setSigner called by the authorized owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsig-no
  call: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  fn: setSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: Unauthorized
  says: setSigner from an address that is not an authorized owner reverts
  for:
  - evidence-2
- id: toggle-ok
  call: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  data: '0x97f9f32900000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000029af5c555807c2b5d337478e5f895e8f3b557e2'
  from: '0x623fc4f577926c0aadaef11a243754c546c1f98c'
  is: ''
  says: the authorized owner can reapprove a collection at the block
  for:
  - evidence-2
  - what
- id: c1-then
  storage: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  slot: '0xd288291a26c39917301646493dd593e73de0381cb4c986d11b71a2e75e4b3dc6'
  is: 1
  at: 16069300
  says: collection 0x029a…57e2 was approved before the toggle back
  for:
  - evidence-3
  - what
- id: c1-now
  storage: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  slot: '0xd288291a26c39917301646493dd593e73de0381cb4c986d11b71a2e75e4b3dc6'
  is: 0
  says: collection 0x029a…57e2 is not approved at the block
  for:
  - evidence-3
  - what
- id: c2-then
  storage: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  slot: '0x8c0dc97a14e4791fe6f60904241d4cff6981087e5b9bb4e1023d4a0dd1784e82'
  is: 1
  at: 16069300
  says: collection 0x1bb6…0916 was approved before the toggle back
  for:
  - evidence-3
  - what
- id: c2-now
  storage: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  slot: '0x8c0dc97a14e4791fe6f60904241d4cff6981087e5b9bb4e1023d4a0dd1784e82'
  is: 0
  says: collection 0x1bb6…0916 is not approved at the block
  for:
  - evidence-3
  - what
- id: tx-off
  tx: '0x7c07d2566835e6c1769082fb1c0ee24534fc422aa25e399f3cedd253e8dbb5f8'
  to: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  ok: true
  says: the toggle transaction to the linker succeeded
  for:
  - notes
- id: link-c1
  call: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  fn: linkNft(string,uint256,address,bytes)()
  args:
  - x
  - 1
  - '0x029af5c555807c2b5d337478e5f895e8f3b557e2'
  - 0x
  reverts_with: This collection has not been approved
  says: linking a token of 0x029a…57e2 reverts at the block
  for:
  - what
  - evidence-3
- id: link-c2
  call: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  fn: linkNft(string,uint256,address,bytes)()
  args:
  - x
  - 1
  - '0x1bb6edf7b129967d512086fbdf489ed659580916'
  - 0x
  reverts_with: This collection has not been approved
  says: linking a token of 0x1bb6…0916 reverts at the block
  for:
  - what
  - evidence-3
- id: force-c1
  call: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  fn: forceLinking(string,uint256,address,address)()
  args:
  - x
  - 1
  - '0x029af5c555807c2b5d337478e5f895e8f3b557e2'
  - '0x623fc4f577926c0aadaef11a243754c546c1f98c'
  from: '0x623fc4f577926c0aadaef11a243754c546c1f98c'
  reverts_with: This collection has not been approved
  says: the owner's forceLinking for 0x029a…57e2 reverts too
  for:
  - notes
- id: force-c2
  call: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  fn: forceLinking(string,uint256,address,address)()
  args:
  - x
  - 1
  - '0x1bb6edf7b129967d512086fbdf489ed659580916'
  - '0x623fc4f577926c0aadaef11a243754c546c1f98c'
  from: '0x623fc4f577926c0aadaef11a243754c546c1f98c'
  reverts_with: This collection has not been approved
  says: the owner's forceLinking for 0x1bb6…0916 reverts too
  for:
  - notes
- id: no-1271
  bytecode: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the runtime code
  for:
  - what
- id: ecrec
  source: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery is the ecrecover builtin
  for:
  - notes
- id: zero-reverts
  source: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 153
  has: if (signer == address(0)) {
  says: a zero recovery is an error, which recover() reverts on
  for:
  - notes
- id: signer-empty
  code: '0xd05472c1d4994181fa4e80b80b0f1bf91d1c551c'
  is: empty
  says: the stored signer has no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0xd05472c1d4994181fa4e80b80b0f1bf91d1c551c'
  is: 0
  says: the signer key has never sent a transaction
  for:
  - notes
- id: force-src
  source: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  file: Linking.sol
  line: 152
  has: function forceLinking(string calldata tagId, uint256 tokenId, address collectionAddress, address newOwner)
    public isAuthorizedOwner {
  says: forceLinking takes no signature; an authorized owner calls it
  for:
  - what
- id: force-ok
  call: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  data: '0x517e7db300000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000029af5c555807c2b5d337478e5f895e8f3b557e2000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000'
  from: '0x623fc4f577926c0aadaef11a243754c546c1f98c'
  override:
    '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07':
      stateDiff:
        '0xd288291a26c39917301646493dd593e73de0381cb4c986d11b71a2e75e4b3dc6': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: ''
  says: with 0x029a…57e2 reapproved, forceLinking from the authorized owner links tag x without any signature
  for:
  - what
- id: link-needs-sig
  call: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  data: '0x26db9a5400000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000029af5c555807c2b5d337478e5f895e8f3b557e200000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000178000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x623fc4f577926c0aadaef11a243754c546c1f98c'
  override:
    '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07':
      stateDiff:
        '0xd288291a26c39917301646493dd593e73de0381cb4c986d11b71a2e75e4b3dc6': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ECDSA: invalid signature length'
  says: with the collection reapproved, linkNft without a signature passes the approval and fails at the ECDSA check
  for:
  - what
- id: owners-toggle
  source: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  file: Linking.sol
  line: 124
  has: function toggleAuthorizedOwners(address[] calldata ownersAddress) public isAuthorizedOwner {
  says: authorized owners can add other authorized owners
  for:
  - notes
- id: team-line
  source: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  file: Linking.sol
  line: 4
  has: RTFKT Legal Overview
  says: the verified source names RTFKT
  for:
  - notes
- id: clonex-off
  storage: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  slot: '0xe13799b9765dd02c0a2b7bcf84d9d6887de70fdf5b1700f4e9ba2000e0d36775'
  is: 0
  says: CloneX (0x49cf…a28b) is not an approved collection at the block
  for:
  - what
- id: egg-off
  storage: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  slot: '0x3fbfc51fb424b546f40c5993d95c65361a113441c4657f26da76498d8e987716'
  is: 0
  says: Egg (0x6c41…5082) is not an approved collection at the block
  for:
  - what
- id: spacedrip-off
  storage: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  slot: '0x87d6e1b3ad92872f683da10e784d44221aa685bd861f4b59d37d74e187f2c38c'
  is: 0
  says: 'RTFKT Capsule : Space Drip #1.2 (0xc541…6399) is not an approved collection at the block'
  for:
  - what
- id: mnlth-off
  storage: '0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07'
  slot: '0x78da26f67c16449150c1417a8133c47b2cd42e0f5f6a8196dba1a5c21614e5a7'
  is: 0
  says: MNLTHRVLD (0xf661…c692) is not an approved collection at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a217c6b7, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''only with a signature of one stored signer key'' is false: forceLinking lets any authorized
    owner link a tag without a signature once the collection is approved; the card should say holders link with
    the signer''s signature and authorized owners can also link directly; what-3 (open question, not a fault): other
    approved collections cannot be enumerated; CloneX, Egg, Space Drip #1.2 and MNLTHRVLD read unapproved at the
    block, and this could be added as checks (the card was edited after this answer)'
- who: reader-113, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17 candidate (open: other approved collections; who holds the signer key); refuter''s objection
    applied: authorized owners can also link directly with forceLinking'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: linkNft checks ECDSA against the stored signer (Linking.sol:57,174), setSigner/toggle from 0x623f succeed, both collections read 0 at the block and linkNft reverts not approved"
  claims: "098aa3af861bfdc726bd0d5afafd0e075348fae3460299b145711e32b8b9091c"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: linkNft checks ECDSA against the stored signer (Linking.sol:57,174), setSigner/toggle from 0x623f succeed, both collections read 0 at the block; project backed by Storage.sol:6 code line"
  claims: "109e9686836d679dcf228f5b79b5a051f39b4426e6382c67974879ff5457d3d3"
related: []
---

## What happens

The linker ties a tag to an NFT with an ECDSA signature of one stored signer key; authorized owners can link directly. If the signer takes real code, signed linking fails. Two collections approved at block 16,069,300 are unapproved now; others were not read. An owner can reapprove and swap signers.

## Evidence

- [linkNft](https://etherscan.io/address/0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07#code) compares the ECDSA-recovered address with the stored signer and asks no ERC-1271 contract.
- [setSigner and toggleAuthorizedCollection](https://etherscan.io/address/0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07#code) need an authorized owner; the key 0x623f…f98c is one.
- Two collections approved at block 16,069,300 read unapproved at the block: [linking](https://etherscan.io/address/0xa217c6b70f2f2d5bbd6f809621b3fdffc92fac07#code) a token of either reverts.

## Reviewer notes

### Mechanism

linkNft (Linking.sol lines 55-69) first requires the collection to be approved (line 56), then _isValidSignature (line 174) recovers the signature over the sender, collection, token id and tag with OpenZeppelin's ECDSA and compares it with the signer kept in the rtfkt.linking.storage slot, 0xd054…551c at the block, an account with no code. setSigner (line 116) replaces that signer and toggleAuthorizedCollection (line 130) flips a collection's approval; both need an authorized owner. 0x623f…f98c is authorized at the block (its mapping slot reads 1), has sent 6,901 or more transactions, and a simulated setSigner and toggleAuthorizedCollection from it succeed; from another address setSigner reverts Unauthorized. The two collections 0x029a…57e2 and 0x1bb6…0916 were approved at block 16,069,300 and are not at the block; linkNft for each reverts 'This collection has not been approved'. forceLinking lets an authorized owner link a tag without a signature once the collection is approved; CloneX, Egg, Space Drip #1.2 and MNLTHRVLD are not approved at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _isValidSignature only compares the ECDSA result with the stored signer (line 174).
- Ruled out: the signer already being a contract: its account has no code at the block.
- Ruled out: a path closed for good: an authorized owner can still approve a collection and set the signer (simulated calls succeed).
- Ruled out: a direct path without the signer: forceLinking (lines 152-153) needs an authorized owner and also an approved collection, and reverts for both collections.

### Questions

- Is any collection other than 0x029af5c5…57e2 and 0x1bb6edf7…0916 approved at the block? The approval toggle emits no event, so only the contract's transactions and internal calls can show it.
- Who holds the signer key 0xd05472c1d4994181fa4e80b80b0f1bf91d1c551c, RTFKT itself or a service?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-17: #3323: the team name is backed by a line of code as well as the legal header (team-code).
- 2026-12-17: #3323 card check: Evidence bullet 3 now states what the reads show (both collections unapproved at the block) instead of what the toggle transaction did, which no check reads.
- 2026-12-17: #3323, lead's ruling: the approved collections sit in a mapping with no event, so they cannot be listed within the 1,000-block log rule; What happens now states only the two collections read, and the rest stays a Question.
- 2026-12-17: #3323 card check: the two collections are named as those approved at block 16,069,300, not as all it ever approved.
