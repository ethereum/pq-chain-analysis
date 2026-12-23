---
id: megamimoviesbt-7200e40a-rotate-signer-before-migrating
format: 2
title: MEGAMI movie badge mints stop if the URI signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the URI signer moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7200e40a4d3c31e0fb66fa387288ec92443ddb43'
  name: MEGAMIMovieSBT
  code: verified
  code_url: https://etherscan.io/address/0x7200e40a4d3c31e0fb66fa387288ec92443ddb43#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2c846fe59f8cdb757352def5f6dfa9d83e7ae19e'
value:
  usd: 126
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new URI signer with setUriSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7200e40a4d3c31e0fb66fa387288ec92443ddb43'
  file: contracts/MEGAMIMovieSBT.sol
  lines:
  - 100
  - 107
  has: .recover(signature), "invalid signer");
  says: mint requires the recovered signer of the token URI to equal uriSigner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x7200e40a4d3c31e0fb66fa387288ec92443ddb43'
  file: contracts/MEGAMIMovieSBT.sol
  lines:
  - 171
  - 173
  has: function setUriSigner(address _newAddress) external onlyOwner {
  says: the owner can replace the URI signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x7200e40a4d3c31e0fb66fa387288ec92443ddb43'
  fn: uriSigner()(address)
  is: '0x237fc18d27ed9419670e57b209193d00d8a6f802'
  says: a URI signer is set at the block
  for:
  - what
- id: owner
  call: '0x7200e40a4d3c31e0fb66fa387288ec92443ddb43'
  fn: owner()(address)
  is: '0x2c846fe59f8cdb757352def5f6dfa9d83e7ae19e'
  says: the owner is set at the block
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x2c846fe59f8cdb757352def5f6dfa9d83e7ae19e'
  is: empty
  says: the owner is an account without code, able to call setUriSigner
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7200e40a-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: mint (lines 95-118) requires msg.value == tokenPrice and that the ECDSA recovery of the EIP-191
    hash of keccak256(tokenURI) equals the stored uriSigner, then mints. setUriSigner (lines 171-173, onlyOwner)
    replaces the signer. The owner is an account without code at the block; the signer is set and holds no code.
    teamMint lets the owner mint without a signature. INFORMATIONAL PQ-17 (was LOW), as the author found and the
    refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source lines 100-107 and 171-173 back the signer check and the owner-only setUriSigner, and the owner (no code) can rotate the signer; INFORMATIONAL PQ-17 with liveness impact follows the migration-notice rules."
  claims: "2eb7ef8fab7ae0b40bcf90f525f049f4a551329ccc21a68c0b4ca469760990a1"
related: []
---

## What happens

Public mints of this soulbound badge need an ECDSA signature over the token URI from one stored signer key. If that signer's account takes real code, public mints fail; an EIP-7702 delegation keeps working, and the owner can set another signer.

## Evidence

- [mint](https://etherscan.io/address/0x7200e40a4d3c31e0fb66fa387288ec92443ddb43#code) recovers the signer of the token URI and requires it to equal uriSigner; setUriSigner, owner-only, replaces it.

## Reviewer notes

### Mechanism

mint (lines 95-118) requires msg.value == tokenPrice and that the ECDSA recovery of the EIP-191 hash of keccak256(tokenURI) equals the stored uriSigner, then mints. setUriSigner (lines 171-173, onlyOwner) replaces the signer. The owner is an account without code at the block; the signer is set and holds no code. teamMint lets the owner mint without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: mint compares the recovered address directly (lines 100-107).
- Ruled out: a fixed gas amount: the recovery goes through the ECDSA library, not a hand-set gas call.
- Ruled out: an unset signer: uriSigner is a nonzero address at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
