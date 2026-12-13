---
id: depunkbot-84d1a2b1-rotate-signer-before-migrating
format: 2
title: DePunks Bots mint signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints and reveals work until the signer moves to real code; the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x84d1a2b12d910c3240176ec18980661ef726d94c'
  name: DePunkBot
  code: verified
  code_url: https://etherscan.io/address/0x802567c4e906a507764e2ff7e58ede7c2bdfde4c#code
  proxy_of: '0x802567c4e906a507764e2ff7e58ede7c2bdfde4c'
  copies: 1
  upgradeable: 'yes'
  admin: '0xfe93d561a66c7f71862219bbd640bddb9f7eb1be'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Call setSignerAddress with a new key before the current signer's account takes real code.
evidence_level: source
checks:
- id: mintcmp
  source: '0x802567c4e906a507764e2ff7e58ede7c2bdfde4c'
  file: src/DePunkBot.sol
  line: 338
  has: recovered != signerAddress) revert InvalidMintSignature();
  says: the mint signature must recover to the stored signer
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: revcmp
  source: '0x802567c4e906a507764e2ff7e58ede7c2bdfde4c'
  file: src/DePunkBot.sol
  line: 324
  has: recovered != signerAddress) revert InvalidRevealSignature();
  says: the reveal signature must recover to the stored signer
  for:
  - justification
  - what
- id: ecrec
  source: '0x802567c4e906a507764e2ff7e58ede7c2bdfde4c'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery is the plain ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x802567c4e906a507764e2ff7e58ede7c2bdfde4c'
  file: src/DePunkBot.sol
  line: 130
  has: function setSignerAddress(address newSignerAddress) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: gate
  source: '0x802567c4e906a507764e2ff7e58ede7c2bdfde4c'
  file: src/DePunkBot.sol
  line: 168
  has: ) external payable whenNotPaused {
  says: signed mint runs only while not paused
  for:
  - what
- id: cap
  call: '0x84d1a2b12d910c3240176ec18980661ef726d94c'
  fn: MAX_SUPPLY()(uint256)
  is: '3500'
  says: the supply cap is 3500
  for:
  - what
- id: next
  call: '0x84d1a2b12d910c3240176ec18980661ef726d94c'
  fn: nextTokenId()(uint256)
  is: '1554'
  says: next token id is below the cap
  for:
  - what
- id: paused
  call: '0x84d1a2b12d910c3240176ec18980661ef726d94c'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - what
- id: signer
  call: '0x84d1a2b12d910c3240176ec18980661ef726d94c'
  fn: signerAddress()(address)
  is: '0x1d19b2F358Cf27eB0B7Adb9d924db47AddFd7197'
  says: the stored signer
  for:
  - action
  - what
- id: owner
  call: '0x84d1a2b12d910c3240176ec18980661ef726d94c'
  fn: owner()(address)
  is: '0xfe93D561A66C7F71862219bBd640Bddb9f7eB1Be'
  says: the owner is a nonzero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signercode
  code: '0x1d19b2f358cf27eb0b7adb9d924db47addfd7197'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signernonce
  nonce: '0x1d19b2f358cf27eb0b7adb9d924db47addfd7197'
  is: 142
  says: the signer has sent 142 transactions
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
- who: r-84d1a2b1, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy of an NFT whose signed mint and reveal accept only an ECDSA signature from the stored signer
    (no code); owner-only setSignerAddress replaces it; mints open (not paused, supply below the cap). PQ-17, INFORMATIONAL
    (was LOW). The author did not read per-signature state; the owner account is EIP-7702-delegated, which the card
    does not claim anything on. No reader corrections; refuter agreed, no objections.'
- who: "reader-64"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mint and reveal recover via ecrecover and must equal signerAddress (DePunkBot.sol:338, 324); setSignerAddress is onlyOwner (:130); not paused, nextTokenId 1554 < 3500, signer has no code."
  claims: "0554f67b4f79e01b80bea2a9dcef5bfef8b244177b45ae89e1237debbab5dadb"
related: []
---

## What happens

DePunks Bots sells mints and reveals on of a signature from its stored signer, recovered with ECDSA. The signer has no code and has sent transactions; mints are open and the contract is not paused. If that account takes real code, its signatures stop working. The owner can replace the signer.

## Evidence

- [Mint check](https://etherscan.io/address/0x802567c4e906a507764e2ff7e58ede7c2bdfde4c#code) recovers the signature with ECDSA and requires it to equal the stored signer.
- [setSignerAddress](https://etherscan.io/address/0x802567c4e906a507764e2ff7e58ede7c2bdfde4c#code) replaces the signer and is owner-only.

## Reviewer notes

### Mechanism

mintcmp and revcmp compare the ECDSA-recovered address (ecrec) with the stored signer (signer); setter is the owner-only replacement (owner). Live state: paused, next, cap, gate.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: mintcmp and revcmp compare the recovered address only and ecrec is plain ecrecover.
- Ruled out: a closed path: paused is false and next is below cap, and gate shows the mint function runs while not paused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
