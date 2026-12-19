---
id: americanapecomics-6197042f-rotate-signer-before-migrating
format: 2
title: Comic presale ticket signer must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Ticket mint trusts one stored key; the owner can replace it. Presale is off and the current comic
  has no signer set.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6197042f048122b60b644fc263e7b49fe40e00ef'
  name: AmericanApeComics
  code: verified
  code_url: https://etherscan.io/address/0x6197042f048122b60b644fc263e7b49fe40e00ef#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb0fe0fcf9f4cf9e283da6e1f2382f9eb421d8b14'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Replace a comic's ticket signer with setComicTicketSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6197042f048122b60b644fc263e7b49fe40e00ef'
  file: contracts/basyc/AmericanApeComics.sol
  lines:
  - 380
  - 386
  has: ECDSA.recover(claimDigest, _ticket)
  says: the ticket is recovered with ECDSA and must equal the comic's stored ticket signer
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: setter
  source: '0x6197042f048122b60b644fc263e7b49fe40e00ef'
  file: contracts/basyc/AmericanApeComics.sol
  lines:
  - 176
  - 179
  has: onlyOwner
  says: setComicTicketSigner is owner-only
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x6197042f048122b60b644fc263e7b49fe40e00ef'
  fn: owner()(address)
  is: '0xb0fe0fcf9f4cf9e283da6e1f2382f9eb421d8b14'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: presale
  call: '0x6197042f048122b60b644fc263e7b49fe40e00ef'
  fn: mintIsActivePresale()(bool)
  is: 'false'
  says: presale is off
  for:
  - justification
  - what
- id: signer6
  source: '0x6197042f048122b60b644fc263e7b49fe40e00ef'
  file: contracts/basyc/AmericanApeComics.sol
  lines:
  - 376
  - 379
  has: comic.ticketSigner != address(0)
  says: the ticket mint requires a set signer
  for:
  - justification
  - what
- id: signer0
  call: '0x6197042f048122b60b644fc263e7b49fe40e00ef'
  fn: comics(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,bytes32,address,bytes32)
  args:
  - '0'
  is:
  - 36000000000000000
  - 20000000000000000
  - 5
  - 1500
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x59288a5b6d26c2b1ce8c751dcd19effdd97241cc'
  - '0x6ebf2409455ad558db6cc6cca4b50dcfd4007a650c9d52ce5159194260afee29'
  says: comic 0 stores this signer
  for:
  - notes
- id: signer0code
  code: '0x59288a5b6d26c2b1ce8c751dcd19effdd97241cc'
  is: empty
  says: that signer has no code
  for:
  - notes
- id: signer0nonce
  nonce: '0x59288a5b6d26c2b1ce8c751dcd19effdd97241cc'
  is: 0
  says: that signer has sent no transaction
  for:
  - notes
- id: mintid
  call: '0x6197042f048122b60b644fc263e7b49fe40e00ef'
  fn: comicMintId()(uint256)
  is: '6'
  says: the comic currently minting is 6
  for:
  - notes
- id: signer6set
  call: '0x6197042f048122b60b644fc263e7b49fe40e00ef'
  fn: comics(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,bytes32,address,bytes32)
  args:
  - '6'
  is:
  - 30000000000000000
  - 30000000000000000
  - 20
  - 5750
  - 1
  - 5000
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: comic 6 has no ticket signer
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6197042f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-17): the presale ticket mint checks a stored ticket signer
    only the owner replaces; presale is off and the current comic has no ticket signer, so the path is dormant as
    read.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintPresaleTicket requires recoveredSigner == comic.ticketSigner (AmericanApeComics.sol:386), owner-only setter at 176, presale off and comic 6 signer zero, no ERC-1271 path."
  claims: "6396e724145cd63bc981e37597b66ffd2650b50574f0748e9cba8c810277b3f2"
related: []
---

## What happens

The presale ticket mint accepts a buyer whose ticket is signed by the comic's stored signer key. A signer account that takes real code stops matching; an EIP-7702 delegation keeps working. The owner can replace the key. Presale is off and the current comic has no signer set.

## Evidence

- [mintPresaleTicket](https://etherscan.io/address/0x6197042f048122b60b644fc263e7b49fe40e00ef#code) recovers the ticket signature and requires it to equal the stored signer.

## Reviewer notes

### Mechanism

recover: the ticket is recovered with ECDSA and compared to the comic's stored signer. setter: only the owner replaces it; owner shows who. presale and signer6: the guards read at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: comic 0 has a signer key with no real code that has sent no transaction (signer0, signer0code, signer0nonce); it is used only if the owner selects comic 0 again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
