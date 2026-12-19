---
id: shibadogearmy-v1-c-b7532cf6-rotate-signer-before-migrating
format: 2
title: Shiba Doge Army mint signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints work until the signer moves to real code; the owner can then replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7532cf6b31e89a21e94a6d0e294d460aea4bc28'
  name: ShibaDogeArmy_V1_C
  code: verified
  code_url: https://etherscan.io/address/0x89868a7fd3d7fd2ba71d00538d05048420f306c5#code
  proxy_of: '0x89868a7fd3d7fd2ba71d00538d05048420f306c5'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2ff9e5170c6b4146f6bab3b416e56817a34b556c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer key with updateSignerAddress before moving the signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x89868a7fd3d7fd2ba71d00538d05048420f306c5'
  file: contracts/ShibaDogeArmy.sol
  lines:
  - 449
  - 451
  has: ECDSA.recover(message, signature)
  says: the mint signature is recovered with ECDSA and compared with signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x89868a7fd3d7fd2ba71d00538d05048420f306c5'
  file: contracts/ShibaDogeArmy.sol
  lines:
  - 456
  - 458
  has: function updateSignerAddress(address _signer) public onlyOwner
  says: the owner replaces the signer address
  for:
  - action
  - justification
  - what
- id: signer
  call: '0xb7532cf6b31e89a21e94a6d0e294d460aea4bc28'
  fn: signerAddress()(address)
  is: '0x5aBEF98fdD9a83B1c8C90224F86673959C19C701'
  says: the stored signer at the block
  for:
  - what
- id: owner
  call: '0xb7532cf6b31e89a21e94a6d0e294d460aea4bc28'
  fn: owner()(address)
  is: '0x1B3324b415464b861C004d51872869A4483474E6'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x1b3324b415464b861c004d51872869a4483474e6'
  is: empty
  says: the owner is an account with no code, so it can call the setter
  for:
  - action
  - justification
  - what
- id: nftsupply-now
  call: '0xb7532cf6b31e89a21e94a6d0e294d460aea4bc28'
  fn: NFTSupply()(uint256)
  is: '3458'
  says: NFTs minted so far at the pinned block, of a cap of 10000
  for:
  - what
- id: nftsupply-earlier
  call: '0xb7532cf6b31e89a21e94a6d0e294d460aea4bc28'
  fn: NFTSupply()(uint256)
  at: 26000000
  is: '3458'
  says: 'same count at an earlier block: no mints in between'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b7532cf6, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: activity: card says ''not established''; it should say the contract is idle (NFTSupply 3458,
    unchanged between block 26000000 and 26438999) (the card was edited after this answer)'
- who: reader-72, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter objected that the card did not say the contract is idle (NFTSupply 3,458 at blocks 26,000,000
    and 26,438,999): the sentence and its checks were added.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature/_validateMintSignature (ShibaDogeArmy.sol:415-453) ECDSA.recover against signerAddress, no ERC-1271; updateSignerAddress (456) onlyOwner, owner is a codeless account."
  claims: "ef688ac849d34fca2f6a1eeb21953fc29b09cbf4877fd3a126411b04211182bf"
related: []
---

## What happens

Its signed mints are accepted when an ECDSA signature recovers to the stored signer. A signer that moves its account to real code stops counting; the owner can replace it. No mint since block 26,000,000: 3,458 of 10,000 minted at both blocks.

## Evidence

- [_validateMintSignature](https://etherscan.io/address/0x89868a7fd3d7fd2ba71d00538d05048420f306c5#code) recovers the signature with ECDSA and compares it with the stored signer.

## Reviewer notes

### Mechanism

freeMint and mintNFT call _validateMintSignature and _validateSignature, which ECDSA.recover the signature over a hash and require the result to equal signerAddress. There is no ERC-1271 path. updateSignerAddress (onlyOwner) replaces signerAddress; the owner is an account with no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: the validators have none.
- Ruled out: a direct owner call that does the signed mint: freeMint and mintNFT both need the signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
