---
id: atsremotepaymaster-1b057b56-rotate-signer-before-migrating
format: 2
title: Paymaster stops sponsoring if its signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Sponsorship stops only if the signer's account takes real code, and the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1b057b5610129c379bb2056a9bb2a55a48f1c21e'
  name: ATSRemotePaymaster
  code: verified
  code_url: https://etherscan.io/address/0x1b057b5610129c379bb2056a9bb2a55a48f1c21e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb42f545bf8ab1a1ba968e21a32e553d25fdf8e6d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the backend signer through the owner Safe with setBackendSigner before that signer's account takes
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1b057b5610129c379bb2056a9bb2a55a48f1c21e'
  file: contracts/ATSRemotePaymaster.sol
  line: 332
  has: ECDSA.tryRecover(h, v, r, s)
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x1b057b5610129c379bb2056a9bb2a55a48f1c21e'
  file: contracts/ATSRemotePaymaster.sol
  line: 333
  has: recovered == signer
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: only-path
  source: '0x1b057b5610129c379bb2056a9bb2a55a48f1c21e'
  file: contracts/ATSRemotePaymaster.sol
  line: 303
  has: return _signedBy(signer, h, pmData[HEADER_LEN:]);
  says: the only signature check of validation goes to the ECDSA function, with no other path
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x1b057b5610129c379bb2056a9bb2a55a48f1c21e'
  file: contracts/ATSRemotePaymaster.sol
  lines:
  - 148
  - 151
  has: function setBackendSigner(address signer) external onlyOwner
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x1b057b5610129c379bb2056a9bb2a55a48f1c21e'
  file: '@account-abstraction/contracts/core/BasePaymaster.sol'
  lines:
  - 105
  - 109
  has: function withdrawTo(
  says: the owner can withdraw the EntryPoint deposit
  for:
  - notes
- id: signer
  call: '0x1b057b5610129c379bb2056a9bb2a55a48f1c21e'
  fn: backendSigner()(address)
  is: '0x76e67eb749409977db0c98e694b3b90eb5fdb1a0'
  says: the stored signer is this address
  for:
  - evidence-3
  - what
- id: signer-code
  code: '0x76e67eb749409977db0c98e694b3b90eb5fdb1a0'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-3
  - what
- id: signer-nonce
  nonce: '0x76e67eb749409977db0c98e694b3b90eb5fdb1a0'
  is: 0
  says: the signer has sent no transaction, so it is presumed live
  for:
  - evidence-3
- id: owner
  call: '0x1b057b5610129c379bb2056a9bb2a55a48f1c21e'
  fn: owner()(address)
  is: '0xb42f545bf8ab1a1ba968e21a32e553d25fdf8e6d'
  says: the owner that can replace the signer and withdraw the deposit
  for:
  - action
  - evidence-2
  - justification
- id: threshold
  call: '0xb42f545bf8ab1a1ba968e21a32e553d25fdf8e6d'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs 2 owner signatures
  for:
  - action
  - evidence-2
- id: deposit
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1b057b5610129c379bb2056a9bb2a55a48f1c21e'
  is: 38332991391076032
  says: the paymaster's EntryPoint deposit is 0.038 ETH, which its owner can withdraw
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-1b057b56, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Paymaster stops sponsoring if its signer''s account moves to real code. This paymaster pays gas for
    user operations that its stored backend signer approves with an ECDSA signature. If the signer''s account takes
    real code, its signatures stop counting and sponsorship stops until the owner sets a new key. An EIP-7702 delegation
    keeps working. Replace the backend signer through the owner Safe with setBackendSigner before that signer''s
    account takes INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader (overnight rule):
    whose set to null (no check shows whose money it is).'
related: []
---

## What happens

This paymaster pays gas for user operations that its stored backend signer approves with an ECDSA signature. If the signer's account takes real code, its signatures stop counting and sponsorship stops until the owner sets a new key. An EIP-7702 delegation keeps working.

## Evidence

- [_signedBy](https://etherscan.io/address/0x1b057b5610129c379bb2056a9bb2a55a48f1c21e#code) recovers the signature with ECDSA and accepts only the stored backend signer.
- [setBackendSigner](https://etherscan.io/address/0x1b057b5610129c379bb2056a9bb2a55a48f1c21e#code) lets the owner replace the signer; the owner is a Safe with a threshold of 2.
- At the block [the signer](https://etherscan.io/address/0x76e67eb749409977db0c98e694b3b90eb5fdb1a0) is a key with no code and no transactions sent; the EntryPoint deposit is 0.038 ETH.

## Reviewer notes

### Mechanism

_signatureOk (lines 288-304) reads the stored backendSigner and passes it with the digest to _signedBy, which calls ECDSA.tryRecover and returns true only if the recovered address equals that signer (lines 327-334). There is no ERC-1271 branch. setBackendSigner (lines 148-151) is onlyOwner and overwrites the signer; the owner at the block is a Safe 1.4.1 with threshold 2. Under EIP-8151 a signer account that takes real code recovers nothing, so every signature fails until the owner rotates the key. Owner-only withdrawTo (BasePaymaster) lets the owner take the deposit out.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _signedBy has none (lines 327-334).
- Ruled out: a fixed gas amount for the recovery: ECDSA.tryRecover is an internal library call, not a staticcall with a constant gas limit.
- Ruled out: nobody able to replace the key: the owner is a live Safe 1.4.1 with threshold 2, not a zero or dead address; renounceOwnership is disabled.
- Ruled out: the signer already has real code: its code is empty at the block and it has never sent a transaction.
- Ruled out: an upgrade path: the code is not a proxy; a fix is setBackendSigner, a setting.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
