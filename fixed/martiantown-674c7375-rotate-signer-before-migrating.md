---
id: martiantown-674c7375-rotate-signer-before-migrating
format: 2
title: MartianTown mint signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Mints work until the signer's account takes real code; the owner can then set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x674c73756a1076588374241a3d5dd0d05dfc3251'
  name: MartianTown
  code: verified
  code_url: https://etherscan.io/address/0x674c73756a1076588374241a3d5dd0d05dfc3251#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb55cef2f4d7a408484b40bbd4c3f1e4cf8fb56ff'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call setSignerAddress with a new key before moving the signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x674c73756a1076588374241a3d5dd0d05dfc3251'
  file: src/MartianTown.sol
  lines:
  - 128
  - 129
  has: _signerAddress ==
  says: the stored signer is compared with the address recovered from the signature
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x674c73756a1076588374241a3d5dd0d05dfc3251'
  file: src/MartianTown.sol
  lines:
  - 189
  - 191
  has: function setSignerAddress(address signerAddress_) external onlyOwner
  says: the owner can replace the signer
  for:
  - action
  - justification
  - what
- id: flip
  source: '0x674c73756a1076588374241a3d5dd0d05dfc3251'
  file: src/MartianTown.sol
  lines:
  - 147
  - 148
  has: function flipSaleState() external onlyOwner
  says: only the owner flips the public sale state
  for:
  - what
- id: sale
  call: '0x674c73756a1076588374241a3d5dd0d05dfc3251'
  fn: saleIsActive()(bool)
  is: 'false'
  says: the public sale is closed at the block
  for:
  - what
- id: wl
  call: '0x674c73756a1076588374241a3d5dd0d05dfc3251'
  fn: whitelistIsActive()(bool)
  is: 'false'
  says: the whitelist sale is closed at the block
  for:
  - what
- id: signer
  storage: '0x674c73756a1076588374241a3d5dd0d05dfc3251'
  slot: '0x9'
  is: '0x000000000000000000000000b55cef2f4d7a408484b40bbd4c3f1e4cf8fb56ff'
  says: the stored signer is 0xb55c...56ff
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x674c73756a1076588374241a3d5dd0d05dfc3251'
  fn: owner()(address)
  is: '0xb55cef2f4d7a408484b40bbd4c3f1e4cf8fb56ff'
  says: the owner is 0xb55c...56ff
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xb55cef2f4d7a408484b40bbd4c3f1e4cf8fb56ff'
  is: empty
  says: that account holds no code at the block
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-674c7375, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MartianTown mint signer must be replaced before its account takes real code. MartianTown mints an
    NFT only when its stored signer has signed for the buyer. If that account takes real code, its signatures stop
    counting and mints fail until a new signer is set; an EIP-7702 delegation keeps working. Both sales are closed
    at this block; the owner can reopen them. Call setSignerAddress with a new key before moving the signer''s account
    to real code. INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

MartianTown mints an NFT only when its stored signer has signed for the buyer. If that account takes real code, its signatures stop counting and mints fail until a new signer is set; an EIP-7702 delegation keeps working. Both sales are closed at this block; the owner can reopen them.

## Evidence

- [_verifySig](https://etherscan.io/address/0x674c73756a1076588374241a3d5dd0d05dfc3251#code) compares the stored signer with the address recovered from the signature.
- The stored signer and the owner are the same [account](https://etherscan.io/address/0xb55cef2f4d7a408484b40bbd4c3f1e4cf8fb56ff), which holds no code.

## Reviewer notes

### Mechanism

mint (lines 64-80) calls _verifySig, which hashes sender, value sent, quantity and sale type, and requires the stored _signerAddress to equal the recovered address (lines 117-130). setSignerAddress (onlyOwner, lines 189-192) replaces the key. Storage slot 9 holds the signer and slot 8 the owner; both are 0xb55c...56ff, an account with no code and 31 transactions. A recovery of 0xb55c...56ff appears in the table of recoveries to March 2026.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: _verifySig has none (lines 117-130).
- Ruled out: a direct mint without a signature: mint always calls _verifySig; the owner's airdop (line 139) is a separate owner path.
- Ruled out: closed for good: flipSaleState and flipWhitelistSaleState are owner-only and the owner is a live account, so the sale can reopen.
- Ruled out: holdings: the contract holds no ETH and no priced token at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
