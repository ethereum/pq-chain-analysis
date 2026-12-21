---
id: marketplace-9eb5d239-rotate-signer-before-migrating
format: 2
title: Marketplace payments stop if its voucher signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the voucher signer moves its account to real code; the owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9eb5d23979c9827e1f4baa119bd54f9af88f3ad3'
  name: Marketplace
  code: verified
  code_url: https://etherscan.io/address/0x1c919d9155417669d7a55aa7eedfb8529df48e50#code
  proxy_of: '0x1c919d9155417669d7a55aa7eedfb8529df48e50'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa2cfbb335c44af246c07bfbd888577299749b6f0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new voucher signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: verify
  source: '0x1c919d9155417669d7a55aa7eedfb8529df48e50'
  file: contracts/Marketplace.sol
  lines:
  - 253
  - 260
  has: address signatureSigner = digest.recover(signature);
  says: the voucher signer is recovered with ECDSA and must equal the stored _signer, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x1c919d9155417669d7a55aa7eedfb8529df48e50'
  file: contracts/Marketplace.sol
  lines:
  - 131
  - 136
  has: _verifySignature(_hash(voucher), signature);
  says: pay checks the voucher signature
  for:
  - what
- id: sale
  source: '0x1c919d9155417669d7a55aa7eedfb8529df48e50'
  file: contracts/Marketplace.sol
  lines:
  - 170
  - 178
  has: _verifySignature(_hash(voucher), signature);
  says: secondarySale checks the voucher signature
  for:
  - what
- id: setsigner
  source: '0x1c919d9155417669d7a55aa7eedfb8529df48e50'
  file: contracts/Marketplace.sol
  lines:
  - 230
  - 232
  has: function setSigner(address signer) external onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x9eb5d23979c9827e1f4baa119bd54f9af88f3ad3'
  fn: getSigner()(address)
  is: '0xe8ec7f4fec023dab50fe2ddd95610ca3d7df158d'
  says: a signer key is set at the block
  for:
  - what
- id: signer-eoa
  code: '0xe8ec7f4fec023dab50fe2ddd95610ca3d7df158d'
  is: empty
  says: the signer account has no code today
  for:
  - notes
- id: owner
  call: '0x9eb5d23979c9827e1f4baa119bd54f9af88f3ad3'
  fn: owner()(address)
  is: '0xa2cfbb335c44af246c07bfbd888577299749b6f0'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  nonce: '0xa2cfbb335c44af246c07bfbd888577299749b6f0'
  min: 1
  says: the owner account has sent transactions, so it is a live key
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9eb5d239, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rated INFORMATIONAL: breaks only if the signer moves its account to code, and the owner can replace
    it with setSigner; refuter agreed.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pay and secondarySale require _verifySignature (Marketplace.sol:253-260) to match _signer, which onlyOwner setSigner (230-232) replaces; owner 0xa2cf\u2026 has no code, nonce 8"
  claims: "143b29831464219e5a583b9f28100bf1586b12ecdcabc7f15f763602ea14d30a"
related: []
---

## What happens

This marketplace takes payments and secondary name sales only with a voucher that one stored signer key signs with ECDSA. If that signer's account moves to real code, every voucher is refused until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x1c919d9155417669d7a55aa7eedfb8529df48e50#code) recovers the voucher signer with ECDSA and reverts unless it equals the stored signer.
- [setSigner](https://etherscan.io/address/0x1c919d9155417669d7a55aa7eedfb8529df48e50#code) lets the owner, an account without code, replace the signer.

## Reviewer notes

### Mechanism

pay (Marketplace.sol lines 131-136) and secondarySale (lines 170-178) call _verifySignature on the EIP-712 hash of the voucher. _verifySignature (lines 253-260) recovers the signer with ECDSAUpgradeable.recover, which calls ecrecover, and reverts with InvalidSigner unless it equals the stored _signer. Both functions also require msg.sender to equal voucher.buyer. setSigner (lines 230-232) is onlyOwner and writes _signer; the owner 0xa2cfbb335c44af246c07bfbd888577299749b6f0 has no code and nonce 8 at the block. The signer 0xe8ec7f4fec023dab50fe2ddd95610ca3d7df158d has no code and nonce 0: it signs off chain. The proxy is UUPS; _authorizeUpgrade is onlyOwner (line 251).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature has none (lines 253-260).
- Ruled out: a direct path without a voucher: pay and secondarySale are the only payment functions and both check the signature.
- Ruled out: a signature another party holds and loses by (PQ-15): a buyer holding a voucher pays nothing until its own call succeeds, so a refused voucher reverts without loss.
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover through the OpenZeppelin library with all gas forwarded.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
