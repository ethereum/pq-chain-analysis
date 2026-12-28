---
id: floppynfterc1155-15d64a67-fixed-signer
format: 2
title: Floppy NFT mints stop if the fixed mint signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x15d64a67b6836fc99f6934655338e98d454e7403'
  name: FloppyNftErc1155
  code: verified
  code_url: https://etherscan.io/address/0x15d64a67b6836fc99f6934655338e98d454e7403#code
  copies: 1
  upgradeable: 'no'
  admin: '0x99dad544d50dd3a71f72309731942a8a022e4d39'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
unfixed: third-party
action: Keep the mint signer's account without real code while any collection sale is open, or close the sales with
  toggleCollectionSale first.
evidence_level: source
checks:
- id: signer
  source: '0x15d64a67b6836fc99f6934655338e98d454e7403'
  file: contracts/FloppyNftErc1155.sol
  lines:
  - 34
  - 35
  has: address private constant SIGNER =
  says: the signer is a constant in the code
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x15d64a67b6836fc99f6934655338e98d454e7403'
  file: contracts/FloppyNftErc1155.sol
  line: 88
  has: return SIGNER == hash.recover(signature);
  says: the recovered address must equal the constant signer
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x15d64a67b6836fc99f6934655338e98d454e7403'
  file: contracts/FloppyNftErc1155.sol
  lines:
  - 96
  - 105
  has: if (!matchAddresSigner(signature, collectionId))
  says: mint needs the signature, then mints one token to the caller
  for:
  - what
- id: toggle
  source: '0x15d64a67b6836fc99f6934655338e98d454e7403'
  file: contracts/FloppyNftErc1155.sol
  lines:
  - 130
  - 136
  has: collections[collectionId].active = !collections[collectionId].active;
  says: the owner can open or close each collection's sale
  for:
  - action
  - justification
- id: owner
  call: '0x15d64a67b6836fc99f6934655338e98d454e7403'
  fn: owner()(address)
  is: '0x99dad544d50dd3a71f72309731942a8a022e4d39'
  says: the owner is set
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0x99dad544d50dd3a71f72309731942a8a022e4d39'
  is: '125'
  says: the owner account is in use
  for:
  - notes
- id: open1
  call: '0x15d64a67b6836fc99f6934655338e98d454e7403'
  fn: collections(uint256)(bool,uint32)
  args:
  - '1'
  is:
  - true
  - 799
  says: collection 1's sale is open
  for:
  - action
  - what
- id: open5
  call: '0x15d64a67b6836fc99f6934655338e98d454e7403'
  fn: collections(uint256)(bool,uint32)
  args:
  - '5'
  is:
  - true
  - 299
  says: collection 5's sale is open
  for:
  - what
- id: signercode
  code: '0x3f22e08ca09bf365f9fe3ad69fa4f213444e1062'
  is: empty
  says: the signer has no code today
  for:
  - what
- id: "who-sends"
  source: "0x15d64a67b6836fc99f6934655338e98d454e7403"
  file: "contracts/FloppyNftErc1155.sol"
  line: 105
  has: "_mint(msg.sender, collectionId, 1, \"\");"
  says: "mint acts for its sender: minters send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-15d64a67, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FloppyNFTERC1155: the mint signer is written into the code, so minting stops in the five open
    collections if its account takes code; the live owner can close those sales first: a migration notice. Re-rated
    MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Minters bring the key's signature and lose the mint; the who-sends check shows the sender; nothing replaces the key; nothing of theirs is locked"
  claims: "3409e5ec4fddd127a6354cc5acb1b567ca6b3b07f154a5bd3a3a6b8d77cc53f7"
related: []
---

## What happens

Floppy NFT mints one token per wallet per collection when a fixed signer address, written in the code, signs the request with ECDSA. Five collections are open for minting at the block; if the signer's account takes real code, those mints stop. Minters cannot make it vouch.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0x15d64a67b6836fc99f6934655338e98d454e7403#code) compares the recovered address with a constant SIGNER; no function changes it.

## Reviewer notes

### Mechanism

mint (lines 91-106) requires the collection sale to be active, then matchAddresSigner (lines 77-89) recovers the signature over (sender, FLOPPY_NFT, collectionId) with OpenZeppelin ECDSA and compares it with the constant SIGNER (lines 34-35). The owner can only toggle sales and set the URI. Collections 1 to 5 are active and below their supply caps at the block; collection 0 is closed. Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: matchAddresSigner has none (lines 77-89).
- Ruled out: a sale closed for good: collections 1 to 5 are active and below their caps, and the owner is a live account that can toggle them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved back from fixed/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
