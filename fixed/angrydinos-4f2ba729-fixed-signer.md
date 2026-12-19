---
id: angrydinos-4f2ba729-fixed-signer
format: 2
title: AngryDinos whitelist mint stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fixed signer moves to real code; sold out, but the owner can raise the cap.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f2ba7296391ab85ce4f4fc9f64608db6a267101'
  name: AngryDinos
  code: verified
  code_url: https://etherscan.io/address/0x4f2ba7296391ab85ce4f4fc9f64608db6a267101#code
  copies: 4
  family: 64e9cd85a9e1a1ab70f2642a3874ab8e
  upgradeable: 'no'
  admin: '0xb9862ca9ed78a9be216b8582db515c0b050c5430'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 38
impact: liveness
action: Keep the whitelist signer on a plain account (EIP-7702 delegation works) before reopening whitelist mints.
evidence_level: source
checks:
- id: recover
  source: '0x4f2ba7296391ab85ce4f4fc9f64608db6a267101'
  file: AngryDinos.sol
  lines:
  - 59
  - 62
  has: )).recover(signature) == signer);
  says: recovered signer must equal signer
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x4f2ba7296391ab85ce4f4fc9f64608db6a267101'
  fn: signer()(address)
  is: '0x9e6376d88d7cb9bfc8a3a87bf12853017460e544'
  says: signer
  for:
  - action
  - justification
  - what
- id: signercode
  code: '0x9e6376d88d7cb9bfc8a3a87bf12853017460e544'
  is: empty
  says: signer has no code
  for:
  - action
- id: state
  call: '0x4f2ba7296391ab85ce4f4fc9f64608db6a267101'
  fn: saleState()(uint8)
  is: '1'
  says: whitelist sale state
  for:
  - what
- id: supply
  call: '0x4f2ba7296391ab85ce4f4fc9f64608db6a267101'
  fn: totalSupply()(uint256)
  is: '4444'
  says: minted
  for:
  - justification
  - what
- id: info
  call: '0x4f2ba7296391ab85ce4f4fc9f64608db6a267101'
  fn: tokenInfo()(uint8,uint16,uint112)
  is:
  - '1'
  - '4444'
  - '0'
  says: maxSupply 4444
  for:
  - justification
  - what
- id: editsupply
  source: '0x4f2ba7296391ab85ce4f4fc9f64608db6a267101'
  file: AngryDinos.sol
  lines:
  - 77
  - 79
  has: tokenInfo.maxSupply = newSupply;
  says: owner can change the cap
  for:
  - action
  - justification
  - what
- id: editstate
  source: '0x4f2ba7296391ab85ce4f4fc9f64608db6a267101'
  file: AngryDinos.sol
  lines:
  - 81
  - 83
  has: saleState = newState;
  says: owner sets the sale state
  for:
  - action
- id: owner
  call: '0x4f2ba7296391ab85ce4f4fc9f64608db6a267101'
  fn: owner()(address)
  is: '0xb9862ca9ed78a9be216b8582db515c0b050c5430'
  says: owner
  for:
  - what
- id: ownercode
  code: '0xb9862ca9ed78a9be216b8582db515c0b050c5430'
  is: empty
  says: owner is a plain account
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4f2ba729, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Angry Dinos: the whitelist mint''s signer is in the code with no setter; sold out at 4,444, but
    the live owner can reopen it with editSupply or editState (dormant): a migration notice. Re-rated MEDIUM to
    INFORMATIONAL, PQ-17. Refuter agreed.'
related: []
---

## What happens

AngryDinos whitelist mints need a signature from a signer address set in the code with no setter, recovered with ECDSA. The sale is in its whitelist state but sold out at 4,444; the owner can raise the cap. If the signer's account takes real code, whitelist mints revert.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x4f2ba7296391ab85ce4f4fc9f64608db6a267101#code) requires the recovered address to equal the signer.

## Reviewer notes

### Mechanism

whitelistMint (AngryDinos.sol lines 54-65) requires saleState == WHITELIST_SALE, supply below maxSupply, recovers a signature over keccak256(msg.sender) and requires it to equal `signer`, initialised at line 27 and never written again. At the block saleState is 1 (WHITELIST_SALE), totalSupply equals maxSupply 4,444, so the path is dormant; the owner (a plain account) can reopen it with editSupply and editState.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: whitelistMint has none.
- Ruled out: closed for good: editSupply lets the live owner raise maxSupply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
