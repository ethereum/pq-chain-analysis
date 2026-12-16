---
id: artistv4-d7b0bfbd-rotate-signer-before-migrating
format: 2
title: Signed edition mints need a signer no edition has set yet
status: candidate
severity: INFORMATIONAL
justification: The signed purchase check uses a stored signer that an owner-only function sets.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd7b0bfbdff0230526ea52f754d13631e9b0a18c7'
  name: ArtistV4
  code: verified
  code_url: https://etherscan.io/address/0xd7b0bfbdff0230526ea52f754d13631e9b0a18c7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb0a36b3cedf210f37a5e7bc28d4b8e91d4e3c412'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xd7b0bfbdff0230526ea52f754d13631e9b0a18c7'
  file: contracts/ArtistV4.sol
  line: 37
  has: contract ArtistV4 is
  says: the contract is named ArtistV4
  for:
  - name
- id: recover
  source: '0xd7b0bfbdff0230526ea52f754d13631e9b0a18c7'
  file: contracts/ArtistV4.sol
  line: 478
  has: return digest.recover(_signature);
  says: getSigner recovers the signer of the digest with ECDSA
  for:
  - justification
  - what
- id: compare
  source: '0xd7b0bfbdff0230526ea52f754d13631e9b0a18c7'
  file: contracts/ArtistV4.sol
  lines:
  - 247
  - 250
  has: getSigner(_signature, _editionId, _ticketNumber) == editions[_editionId].signerAddress
  says: buyEdition requires the recovered address to equal the edition's stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd7b0bfbdff0230526ea52f754d13631e9b0a18c7'
  file: contracts/ArtistV4.sol
  line: 308
  has: function setSignerAddress(
  says: setSignerAddress replaces an edition's signer
  for:
  - justification
  - what
- id: setguard
  source: '0xd7b0bfbdff0230526ea52f754d13631e9b0a18c7'
  file: contracts/ArtistV4.sol
  line: 308
  has: external onlyOwner
  says: setSignerAddress is owner-only
  for:
  - justification
  - what
- id: count
  call: '0xd7b0bfbdff0230526ea52f754d13631e9b0a18c7'
  fn: editionCount()(uint256)
  is: '0'
  says: no edition was created at this address
  for:
  - what
- id: editions
  call: '0xd7b0bfbdff0230526ea52f754d13631e9b0a18c7'
  fn: editions(uint256)(address,uint256,uint32,uint32,uint32,uint32,uint32,uint32,address)
  args:
  - '1'
  is:
  - '0x0000000000000000000000000000000000000000'
  - '0'
  - '0'
  - '0'
  - '0'
  - '0'
  - '0'
  - '0'
  - '0x0000000000000000000000000000000000000000'
  says: edition 1 has a zero signerAddress
  for:
  - what
- id: mint
  source: '0xd7b0bfbdff0230526ea52f754d13631e9b0a18c7'
  file: contracts/ArtistV4.sol
  line: 279
  has: _mint(msg.sender, tokenId);
  says: buyEdition mints a token to the caller
  for:
  - notes
- id: branch
  source: '0xd7b0bfbdff0230526ea52f754d13631e9b0a18c7'
  file: contracts/ArtistV4.sol
  line: 242
  has: if (startTime > block.timestamp) {
  says: the signature branch runs when startTime is later than block time
  for:
  - what
- id: create
  source: '0xd7b0bfbdff0230526ea52f754d13631e9b0a18c7'
  file: contracts/ArtistV4.sol
  line: 172
  has: function createEdition(
  says: createEdition stores an edition
  for:
  - justification
  - what
- id: createguard
  source: '0xd7b0bfbdff0230526ea52f754d13631e9b0a18c7'
  file: contracts/ArtistV4.sol
  line: 181
  has: external onlyOwner
  says: createEdition carries onlyOwner
  for:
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
- who: r-0xd7b0bfbd, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signed purchase check uses a stored signer that an owner-only function
    sets. (candidate); the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: count 0 and editions(1) zero signer read on the node; branch (line 242), compare (247-250), setter/setguard (308), create/createguard (172/181) read in source and match the structure. The card states what it read (no edition, owner-only creation) and leaves the future signer as an open question on a candidate."
  claims: "c4e9ba65067a8097f5bf6e0a826043e039a0482c6583af170a95e5dc62eda04a"
related: []
---

## What happens

editionCount() reads 0 and editions(1) reads a zero signer address. When startTime is later than block time, buyEdition compares the recovered address with the edition signer. createEdition and setSignerAddress are onlyOwner functions.

## Evidence

- [buyEdition](https://etherscan.io/address/0xd7b0bfbdff0230526ea52f754d13631e9b0a18c7#code) compares the recovered address with the edition's stored signer.

## Reviewer notes

### Mechanism

branch and compare show buyEdition comparing getSigner(...) with the edition signerAddress when startTime is later than block time; recover shows the recovery; create, createguard, setter and setguard show the two owner-only functions that store a signer; count and editions show no edition.

### Checks

- Header facts: this address alone, at block 26,438,999.

### Questions

- Which account holds the signer key of any future edition is not read: no edition exists at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
