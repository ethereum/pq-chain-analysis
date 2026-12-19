---
id: pocketprotect-7c186b83-rotate-signer-before-migrating
format: 2
title: Presale signer must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Presale mints check the stored signer, and an owner-only setter can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c186b839c97f7788d5fcc73e04489f7e99e92b7'
  name: PocketProtect
  code: verified
  code_url: https://etherscan.io/address/0x7c186b839c97f7788d5fcc73e04489f7e99e92b7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x85c153aae1f101af08151863306d9e0b823ea1b5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the presale signer with setPresaleSignerAddress before its account takes real code.
evidence_level: source
checks:
- id: verify
  source: '0x7c186b839c97f7788d5fcc73e04489f7e99e92b7'
  file: PocketProtect.sol
  lines:
  - 519
  - 526
  has: presaleSignerAddress ==
  says: verifySignerAddress compares the stored signer with the recovered address; the whole function is these lines
  for:
  - evidence-1
  - justification
  - what
- id: call-verify
  source: '0x7c186b839c97f7788d5fcc73e04489f7e99e92b7'
  file: PocketProtect.sol
  lines:
  - 575
  - 578
  has: verifySignerAddress(_messageHash, _signature)
  says: the presale mint requires that check
  for:
  - evidence-1
  - what
- id: signer-slot
  storage: '0x7c186b839c97f7788d5fcc73e04489f7e99e92b7'
  slot: '0x9'
  is: '0x000000000000000000000000041f9cc92894f08614bf36939c30617bde7bb5b2'
  says: the stored presale signer at its slot
  for:
  - what
- id: signer-decl
  source: '0x7c186b839c97f7788d5fcc73e04489f7e99e92b7'
  file: PocketProtect.sol
  lines:
  - 29
  - 30
  has: address private presaleSignerAddress
  says: the declaration of the stored presale signer
  for:
  - notes
- id: signer-code
  code: '0x041f9cc92894f08614bf36939c30617bde7bb5b2'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x041f9cc92894f08614bf36939c30617bde7bb5b2'
  is: 0
  says: the signer account has sent no transaction
  for:
  - what
- id: setter
  source: '0x7c186b839c97f7788d5fcc73e04489f7e99e92b7'
  file: PocketProtect.sol
  lines:
  - 405
  - 411
  has: function setPresaleSignerAddress(
  says: the setter that replaces the presale signer
  for:
  - action
  - evidence-2
  - justification
- id: setter-guard
  source: '0x7c186b839c97f7788d5fcc73e04489f7e99e92b7'
  file: PocketProtect.sol
  lines:
  - 405
  - 411
  has: onlyOwner
  says: the setter is owner-only
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x7c186b839c97f7788d5fcc73e04489f7e99e92b7'
  fn: owner()(address)
  is: '0x85c153aae1f101af08151863306d9e0b823ea1b5'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: flag-decl
  source: '0x7c186b839c97f7788d5fcc73e04489f7e99e92b7'
  file: PocketProtect.sol
  lines:
  - 57
  - 57
  has: mapping(uint256 => bool) public tokenPresaleSaleActive;
  says: the presale flag per token id
  for:
  - what
- id: flag-guard
  source: '0x7c186b839c97f7788d5fcc73e04489f7e99e92b7'
  file: PocketProtect.sol
  lines:
  - 538
  - 538
  has: require(tokenPresaleSaleActive[_tokenId], "PRESALE_IS_NOT_ACTIVE");
  says: the presale mint requires the flag
  for:
  - what
- id: flag-val
  call: '0x7c186b839c97f7788d5fcc73e04489f7e99e92b7'
  fn: tokenPresaleSaleActive(uint256)(bool)
  args:
  - 1
  is: false
  says: the flag for token 1 reads false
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
- who: r-0x7c186b83, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Presale mints check the stored signer, and an owner-only setter can replace
    it. (candidate); the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: verify/call-verify (source lines 519-526, 575-578) show the presale mint compares the recovered address with the stored signer; signer-slot/signer-code/signer-nonce read the signer as codeless with nonce 0; setter/setter-guard/owner back the owner-only setter; flag-decl/guard/val back the token 1 flag reading false. Rule 6: the card states what it read (flag false for token 1) and leaves other token ids and the owner's 7702 path as stated open questions of a candidate."
  claims: "9ee8913d75d8464a0fda75ad10db2c9edfaab5adc9b8dd38e4b4511fdeeb1e82"
related: []
---

## What happens

Presale minting compares the address recovered from a signature with the stored presale signer. That signer is an address with no code that has sent no transaction. The presale flag for token 1 reads false.

## Evidence

- [verifySignerAddress](https://etherscan.io/address/0x7c186b839c97f7788d5fcc73e04489f7e99e92b7#code) compares the stored presale signer with the recovered address.
- [setPresaleSignerAddress](https://etherscan.io/address/0x7c186b839c97f7788d5fcc73e04489f7e99e92b7#code) is owner-only and sets the stored presale signer.

## Reviewer notes

### Mechanism

verify, call-verify: the presale mint passes its message hash and signature to verifySignerAddress, which compares the recovered address with the stored signer. signer-slot reads that signer; signer-code and signer-nonce read its account. setter and setter-guard show the owner-only setter; owner reads the owner. flag-decl, flag-guard and flag-val show the token 1 presale flag the mint requires.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: verify shows the whole function body, a compare of the stored signer with the recovered address.

### Questions

- How the owner account, which holds an EIP-7702 delegation at the block, reaches setPresaleSignerAddress is not read here; presale flags of token ids other than 1 are not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
