---
id: carpoolersmetadata-752b4082-rotate-signer-before-migrating
format: 2
title: 'CarpoolersMetadata: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The NFT rejects score updates from this contract. The owner can reopen scoring and replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x752b40828e443fadcfbe31997750b64f6cc39bd2'
  name: CarpoolersMetadata
  code: verified
  code_url: https://etherscan.io/address/0x752b40828e443fadcfbe31997750b64f6cc39bd2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5cb8d03ac40f952c394564981d809559417bada0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x752b40828e443fadcfbe31997750b64f6cc39bd2'
  file: contracts/arcade-v2/CarpoolersMetadata.sol
  line: 221
  has: address recovered = ECDSA.recover(digest, signature);
  says: submitScore recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x752b40828e443fadcfbe31997750b64f6cc39bd2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x752b40828e443fadcfbe31997750b64f6cc39bd2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x752b40828e443fadcfbe31997750b64f6cc39bd2'
  file: contracts/arcade-v2/CarpoolersMetadata.sol
  line: 222
  has: if (recovered != signer) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x752b40828e443fadcfbe31997750b64f6cc39bd2'
  file: contracts/arcade-v2/CarpoolersMetadata.sol
  line: 249
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x752b40828e443fadcfbe31997750b64f6cc39bd2'
  fn: signer()(address)
  is: '0x30b4473aea7f72b78322a9cab9d0b2e49dd86db1'
  says: The signer it keeps in storage is 0x30b4473aea7f72b78322a9cab9d0b2e49dd86db1 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: score-switch
  call: '0x752b40828e443fadcfbe31997750b64f6cc39bd2'
  fn: scoreEnabled()(bool)
  is: true
  says: Score submission is enabled locally
  for: [what, notes]
- id: nft-pointer
  call: '0x752b40828e443fadcfbe31997750b64f6cc39bd2'
  fn: nftContract()(address)
  is: '0x6689138052228f46851ae7f5c4947892ca766343'
  says: This NFT receives the required metadata update
  for: [what, evidence-1, justification, notes]
- id: callback
  source: '0x752b40828e443fadcfbe31997750b64f6cc39bd2'
  file: contracts/arcade-v2/CarpoolersMetadata.sol
  line: 237
  has: ICarpoolersSeaDrop(nftContract).emitMetadataUpdate(tokenId);
  says: Submitting a score calls the configured NFT
  for: [what, evidence-1, justification]
- id: callback-check
  source: '0x6689138052228f46851ae7f5c4947892ca766343'
  file: contracts/arcade-v2/CarpoolersSeaDrop.sol
  line: 106
  has: if (msg.sender != metadataContract) revert OnlyMetadataContract();
  says: The NFT rejects updates from any other metadata contract
  for: [what, evidence-1, justification]
- id: callback-caller
  call: '0x6689138052228f46851ae7f5c4947892ca766343'
  fn: metadataContract()(address)
  is: '0x79a14f94791f6215a6ae4188ca0b00f90c275aa7'
  says: The NFT expects a different caller
  for: [what, evidence-1, justification, notes]
- id: nft-setter
  source: '0x752b40828e443fadcfbe31997750b64f6cc39bd2'
  file: contracts/arcade-v2/CarpoolersMetadata.sol
  lines: [259, 260]
  has: nftContract = nft_;
  says: The owner can clear the NFT pointer to skip the callback
  for: [what, evidence-2, justification, notes]
- id: owner
  call: '0x752b40828e443fadcfbe31997750b64f6cc39bd2'
  fn: owner()(address)
  is: '0x5cb8d03ac40f952c394564981d809559417bada0'
  says: The contract has a nonzero owner
  for: [what, evidence-2, justification, notes]
- id: signer-code
  code: '0x30b4473aea7f72b78322a9cab9d0b2e49dd86db1'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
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
- who: "parithosh:01a25a85-9399, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The NFT rejects the score callback from this address; the metadata owner can disable the optional callback."
  claims: "626afdd84ec9f4c16277fd816bb1e68d5998f8703c90e8774a63bc03d66c6cd2"
related: []
---

## What happens

Score submissions fail because the NFT expects updates from another contract. The owner can clear the NFT setting to reopen scoring. Scores then need the stored signer's ECDSA signature. If that account takes real code its signatures fail; a delegation still works.

## Evidence

- After checking the signature, submitScore calls the [NFT](https://etherscan.io/address/0x6689138052228f46851ae7f5c4947892ca766343#code), which allows only another metadata contract to send updates.
- The [owner's setters](https://etherscan.io/address/0x752b40828e443fadcfbe31997750b64f6cc39bd2#code) can clear the NFT setting and replace the signer.
- The signer at the block is [0x30b4…6db1](https://etherscan.io/address/0x30b4473aea7f72b78322a9cab9d0b2e49dd86db1), an account without code.

## Reviewer notes

### Mechanism

submitScore (contracts/arcade-v2/CarpoolersMetadata.sol, line 200) recovers a signer on line 221 and tests it on line 222 against the signer it keeps in storage (signer() returns 0x30b4473aea7f72b78322a9cab9d0b2e49dd86db1). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/arcade-v2/CarpoolersMetadata.sol, line 249) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- scoreEnabled is true, but the NFT rejects this sender, reverting the submission. Setting nftContract to zero skips the NFT existence check and both update calls.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: checked the NFT callback and how the owner can reopen score submission.
