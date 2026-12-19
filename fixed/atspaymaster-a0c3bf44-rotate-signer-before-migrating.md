---
id: atspaymaster-a0c3bf44-rotate-signer-before-migrating
format: 2
title: Paymaster backend signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Backend-signed modes stop if the key's account takes real code; the Safe owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa0c3bf443fa8e71672928429632e64e29e3e33d3'
  name: ATSPaymaster
  code: verified
  code_url: https://etherscan.io/address/0xa0c3bf443fa8e71672928429632e64e29e3e33d3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb42f545bf8ab1a1ba968e21a32e553d25fdf8e6d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the backend signer with setBackendSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa0c3bf443fa8e71672928429632e64e29e3e33d3'
  file: contracts/ATSPaymaster.sol
  line: 768
  has: ECDSA.tryRecoverCalldata(h, sig)
  says: the backend signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xa0c3bf443fa8e71672928429632e64e29e3e33d3'
  file: contracts/ATSPaymaster.sol
  line: 769
  has: recovered == signer
  says: the signature counts only if the recovered address is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xa0c3bf443fa8e71672928429632e64e29e3e33d3'
  file: contracts/ATSPaymaster.sol
  lines:
  - 506
  - 509
  has: function setBackendSigner(address signer) external onlyOwner
  says: the owner can replace the backend signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xa0c3bf443fa8e71672928429632e64e29e3e33d3'
  fn: owner()(address)
  is: '0xb42f545bf8ab1a1ba968e21a32e553d25fdf8e6d'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe
  call: '0xb42f545bf8ab1a1ba968e21a32e553d25fdf8e6d'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs two owners to act
  for:
  - action
  - justification
  - what
- id: signer
  call: '0xa0c3bf443fa8e71672928429632e64e29e3e33d3'
  fn: backendSigner()(address)
  is: '0x76e67eb749409977db0c98e694b3b90eb5fdb1a0'
  says: the stored backend signer at the block
  for:
  - what
- id: eoa
  code: '0x76e67eb749409977db0c98e694b3b90eb5fdb1a0'
  is: empty
  says: the backend signer is a plain account at the block
  for:
  - what
- id: norate
  call: '0xa0c3bf443fa8e71672928429632e64e29e3e33d3'
  fn: rate()(uint256)
  is: 0
  says: no price is set at the block
  for:
  - what
- id: norate-gate
  source: '0xa0c3bf443fa8e71672928429632e64e29e3e33d3'
  file: contracts/ATSPaymaster.sol
  line: 816
  has: if (pp.rate == 0) revert NoRate();
  says: validation reverts for every mode while no price is set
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
- who: r-a0c3bf44, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Paymaster backend signer must be replaced before its account takes real code. The paymaster sponsors
    gas in exchange for ATS. Its two backend-signed modes need an ECDSA signature from one stored key. If that key''s
    account takes real code, those modes stop; an EIP-7702 delegation keeps working. The owner Safe can replace
    it. No price is set yet, so nothing is sponsored now. Replace the backend signer with setBackendSigner before
    moving that key''s account to real code. INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

The paymaster sponsors gas in exchange for ATS. Its two backend-signed modes need an ECDSA signature from one stored key. If that key's account takes real code, those modes stop; an EIP-7702 delegation keeps working. The owner Safe can replace it. No price is set yet, so nothing is sponsored now.

## Evidence

- [_backendSigOk](https://etherscan.io/address/0xa0c3bf443fa8e71672928429632e64e29e3e33d3#code) recovers the signature with ECDSA and requires the stored signer.
- [setBackendSigner](https://etherscan.io/address/0xa0c3bf443fa8e71672928429632e64e29e3e33d3#code) lets the owner replace the signer.

## Reviewer notes

### Mechanism

_backendSigOk (ATSPaymaster.sol, lines 762-770) reads _backendSigner, recovers the signature in paymasterAndData with ECDSA.tryRecoverCalldata and returns true only if the recovered address equals the signer. Only modes 0x02 and 0x03 call it (line 874); mode 0x01 needs no backend signature. A failed check returns SIG_VALIDATION_FAILED. setBackendSigner (lines 506-509) is onlyOwner; the owner is a Safe 1.4.1 with threshold 2, pendingOwner is zero, and renounceOwnership is disabled. At the block the signer is an EOA with nonce 0, the contract is not paused, and rate() is 0: _gates reverts NoRate (line 816) for every mode until a rate updater writes a price, so the contract is idle.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path for a signer with code: _backendSigOk has none (lines 762-770).
- Ruled out: Direct path: mode 0x01 (user-signed, no backend) stays open, so ordinary sponsorship does not depend on the backend key once a rate is written.
- Ruled out: Key unset: backendSigner() is non-zero at the block.
- Ruled out: Owner unable to act: the owner is a live Safe 1.4.1 with 2 owners needed of 3; setBackendSigner has no delay.
- Ruled out: Breaks by itself: no fixed-gas recovery call; recovery is a plain ECDSA.tryRecoverCalldata, no gas amount is fixed.
- Ruled out: Value: the paymaster holds no ETH or priced tokens and its EntryPoint deposit is 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
