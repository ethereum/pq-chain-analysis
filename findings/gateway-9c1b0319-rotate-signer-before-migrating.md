---
id: gateway-9c1b0319-rotate-signer-before-migrating
format: 2
title: Attested mints stop if gateway signers move to real code
status: confirmed
severity: INFORMATIONAL
justification: Attested mints need signatures from the stored signer set; the owner can replace those keys before
  they migrate.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9c1b03198d29aa8a382fc8946715937e8574a9bd'
  name: Gateway
  code: verified
  code_url: https://etherscan.io/address/0x9c1b03198d29aa8a382fc8946715937e8574a9bd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8b4efcdf003d0ac449eee4956f56c2def4ffd43d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace each signer with addSigners and removeSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9c1b03198d29aa8a382fc8946715937e8574a9bd'
  file: src/Gateway.sol
  lines:
  - 550
  - 558
  has: address recovered = digest.recover(sigs[i].signature);
  says: each contribution is recovered with ECDSA and matched against a registered signer
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0x9c1b03198d29aa8a382fc8946715937e8574a9bd'
  file: src/Gateway.sol
  line: 561
  has: if (valid >= signatureThreshold) return true;
  says: enough distinct signers must contribute
  for:
  - evidence-1
  - justification
  - what
- id: usage
  source: '0x9c1b03198d29aa8a382fc8946715937e8574a9bd'
  file: src/Gateway.sol
  lines:
  - 242
  - 246
  has: function mintNft(MintNFTRequest calldata request)
  says: mintNft is an attested entry point
  for:
  - evidence-1
  - what
- id: setters
  source: '0x9c1b03198d29aa8a382fc8946715937e8574a9bd'
  file: src/Gateway.sol
  lines:
  - 169
  - 186
  has: function addSigners(address[] calldata newSigners) external onlyOwner {
  says: the owner replaces the signer set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold-now
  call: '0x9c1b03198d29aa8a382fc8946715937e8574a9bd'
  fn: signatureThreshold()(uint256)
  is: 2
  says: two signers are needed at the block
  for:
  - evidence-2
- id: owner
  call: '0x9c1b03198d29aa8a382fc8946715937e8574a9bd'
  fn: owner()(address)
  is: '0x8b4efcdf003d0ac449eee4956f56c2def4ffd43d'
  says: the owner that can rotate the signers
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9c1b0319, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This gateway mints and refreshes on contributions signed by a stored signer set: _verifyContributions
    recovers each with ECDSA and counts distinct registered signers to a threshold of 2, and addSigners and removeSigner
    replace the set under onlyOwner. PQ-17 migration notice, severity moved from the study''s LOW to INFORMATIONAL.
    The refuter agreed: all three signers are plain accounts, the owner is live, and the attested mint path is open.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifyContributions recovers each contribution and counts distinct registered signers to a threshold of 2, and addSigners and removeSigner replace the set under a live owner"
  claims: "2bb78dd53bf845c22dfd54ba3eef1177f1f108cd1f89803a0ee57a9b7dcd6918"
related: []
---

## What happens

This gateway mints and refreshes on contributions signed by a stored signer set: each signature is recovered with ECDSA and must match a registered signer. If enough signers take real code their recoveries return nothing, so the attested calls are refused until the owner replaces the keys.

## Evidence

- [mintNft](https://etherscan.io/address/0x9c1b03198d29aa8a382fc8946715937e8574a9bd#code) accepts contributions only when enough recover to registered signers.
- [addSigners and removeSigner](https://etherscan.io/address/0x9c1b03198d29aa8a382fc8946715937e8574a9bd#code) let the owner replace the set; the threshold is 2 at the block.

## Reviewer notes

### Mechanism

_verifyContributions (src/Gateway.sol lines 534-563) returns false unless signatureThreshold is set and the signer list holds at least that many, then rebuilds each contribution's digest, recovers it with ECDSA (line 552) and counts distinct registered signers until the threshold is reached (lines 556-561). mintNft (line 242) and the other attested calls use it. signers is a public array (line 65) that addSigners (lines 169-179) and removeSigner (lines 181-186) change under onlyOwner, and setSignatureThreshold writes the threshold (lines 197-198).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the check compares ECDSA recovery with the registered signers and asks no signature check on them.
- Ruled out: no way to rotate: addSigners and removeSigner are onlyOwner, and owner() is a live address at the block.
- Ruled out: a closed path: the attested calls have no pause on this check.
- Ruled out: a proxy or a retired copy: the address runs its own verified code and the dossier lists no other address of it.
- Ruled out: a fault usable today: the signers are plain accounts at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
