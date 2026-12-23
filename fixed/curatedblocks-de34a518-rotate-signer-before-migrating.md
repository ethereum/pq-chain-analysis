---
id: curatedblocks-de34a518-rotate-signer-before-migrating
format: 2
title: Whitelisted mints stop if the CuratedBlocks signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: A whitelisted mint needs the stored whitelist signer's ECDSA signature; the owner can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xde34a5185784c5e4483e835e512965ce2b5ac1c0'
  name: CuratedBlocks
  code: verified
  code_url: https://etherscan.io/address/0xde34a5185784c5e4483e835e512965ce2b5ac1c0#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc507874192f03ef37f7d13e6d8dee5062c66ebf3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the whitelist signer with setWhitelist before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xde34a5185784c5e4483e835e512965ce2b5ac1c0'
  file: '@lambdalf-dev/ethereum-contracts/contracts/utils/Whitelist_ECDSA.sol'
  lines:
  - 103
  - 104
  has: return _signer_ == _adminSigner;
  says: the recovered address must equal the stored admin signer
  for:
  - evidence-1
  - justification
  - what
- id: entry
  source: '0xde34a5185784c5e4483e835e512965ce2b5ac1c0'
  file: contracts/CuratedBlocks.sol
  lines:
  - 155
  - 162
  has: _allowed_ = checkWhitelistAllowance(account_, MAGMA_SALE, alloted_, proof_);
  says: the mint reads the whitelist proof
  for:
  - what
- id: setter
  source: '0xde34a5185784c5e4483e835e512965ce2b5ac1c0'
  file: contracts/CuratedBlocks.sol
  lines:
  - 591
  - 593
  has: function setWhitelist(address newAdminSigner_) external onlyOwner {
  says: the owner replaces the whitelist signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xde34a5185784c5e4483e835e512965ce2b5ac1c0'
  fn: owner()(address)
  is: '0xc507874192f03ef37f7d13e6d8dee5062c66ebf3'
  says: the owner that can rotate the key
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
- who: r-de34a518, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CuratedBlocks mints on a whitelist proof that Whitelist_ECDSA recovers with ecrecover and compares
    with the stored admin signer, which setWhitelist replaces under onlyOwner. PQ-17 migration notice, severity
    moved from the study''s LOW to INFORMATIONAL. The refuter agreed: the signer is a code-less account at the block,
    the sale is live (184 of 222 minted), and every mint goes through the whitelist check.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Whitelist_ECDSA recovers the proof with ecrecover and compares it with _adminSigner (lines 103-104), and setWhitelist replaces that key under onlyOwner."
  claims: "069195b2c2694385232a7d48679fe728d766b6725cbac0c19928c49d4fc2fcbd"
related: []
---

## What happens

CuratedBlocks mints on a whitelist proof whose signature must recover to the stored whitelist signer. If that key takes real code the recovery returns nothing and whitelisted mints are refused until the owner sets a new signer.

## Evidence

- [Whitelist_ECDSA.sol](https://etherscan.io/address/0xde34a5185784c5e4483e835e512965ce2b5ac1c0#code) recovers the proof with ecrecover and compares it with the stored admin signer.
- [setWhitelist](https://etherscan.io/address/0xde34a5185784c5e4483e835e512965ce2b5ac1c0#code) lets the owner replace the signer at any time.

## Reviewer notes

### Mechanism

CuratedBlocks inherits Whitelist_ECDSA. The library's check at lines 103-104 recovers the proof with ecrecover and returns whether it equals _adminSigner; _setWhitelist (lines 83-86) writes that address. The contract calls checkWhitelistAllowance and _consumeWhitelist in _processWhitelist (CuratedBlocks lines 155-162), and its setWhitelist (lines 591-593) replaces the signer under onlyOwner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the comparison is ecrecover's answer against the stored address, with no signature check on it.
- Ruled out: no way to rotate: setWhitelist (lines 591-593) writes it under onlyOwner, and owner() is a live address at the block.
- Ruled out: a closed path: the mint has no pause on this check.
- Ruled out: a proxy or a retired copy: the address runs its own verified code and the dossier lists no other address of it.
- Ruled out: a fault usable today: the signer is a plain account at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
