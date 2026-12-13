---
id: tokenvestinglinear-16b68e1c-rotate-signer-before-migrating
format: 2
title: 'TokenVestingLinear: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: No signer is active now, and the owner can set one; only a signer that moves to real code would be
  refused.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16b68e1c5d3b9b3028978d96e106d3a5c3b42093'
  name: TokenVestingLinear
  code: verified
  code_url: https://etherscan.io/address/0x16b68e1c5d3b9b3028978d96e106d3a5c3b42093#code
  copies: 5
  family: e9f9105e435a0443597eb8a40d883d77
  upgradeable: 'no'
  admin: '0x370a976ecf1b02dd8f56279d55d85c946f4a3fc6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSignerAddress before moving the signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x16b68e1c5d3b9b3028978d96e106d3a5c3b42093'
  file: src/TokenVestingLinear.sol
  line: 326
  has: address receivedAddress = ECDSA.recover(message, signature);
  says: _validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x16b68e1c5d3b9b3028978d96e106d3a5c3b42093'
  file: src/TokenVestingLinear.sol
  line: 327
  has: return (receivedAddress != address(0) && receivedAddress == signerAddress);
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x16b68e1c5d3b9b3028978d96e106d3a5c3b42093'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x16b68e1c5d3b9b3028978d96e106d3a5c3b42093'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x16b68e1c5d3b9b3028978d96e106d3a5c3b42093'
  file: src/TokenVestingLinear.sol
  line: 163
  has: function setSignerAddress(address signerAddress_) external onlyOwner {
  says: only the owner can change the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x16b68e1c5d3b9b3028978d96e106d3a5c3b42093'
  fn: owner()(address)
  is: '0x370a976ecf1b02dd8f56279d55d85c946f4a3fc6'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - what
- id: owner-code
  code: '0x370a976ecf1b02dd8f56279d55d85c946f4a3fc6'
  is: contract
  says: the owner is a contract, not a plain key
  for:
  - what
- id: signer
  call: '0x16b68e1c5d3b9b3028978d96e106d3a5c3b42093'
  fn: signerAddress()(address)
  is: '0x0000000000000000000000000000000000000001'
  says: the stored signer is the placeholder address 0x01 at the block
  for:
  - evidence-3
  - justification
  - what
- id: signer-early
  call: '0x16b68e1c5d3b9b3028978d96e106d3a5c3b42093'
  fn: signerAddress()(address)
  is: '0x0000000000000000000000000000000000000001'
  at: 24000000
  says: the same signer at block 24,000,000
  for:
  - justification
  - what
- id: signer-code
  code: '0x0000000000000000000000000000000000000001'
  is: empty
  says: address 0x01 has no code
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature (TokenVestingLinear.sol:322-328) ECDSA-recovers and compares with signerAddress; onlyOwner setSignerAddress (line 163) rotates it; no ERC-1271 path; fits PQ-17."
  claims: "8679e589fd7ef94ea0bb894e879a1bbfdc1a285c9f7ac90b5c9ec5f6a7ecd408"
related: []
---

## What happens

TokenVestingLinear accepts a recipient wallet by ECDSA signature from the one signer it stores. That signer is the placeholder address 0x01, so no signature passes now. The owner can set a real signer; one whose account takes real code would be refused.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x16b68e1c5d3b9b3028978d96e106d3a5c3b42093#code) recovers the signature with ECDSA and accepts only the stored signer; it never asks that account.
- [setSignerAddress](https://etherscan.io/address/0x16b68e1c5d3b9b3028978d96e106d3a5c3b42093#code) lets the owner replace the signer.
- The stored signer is [0x0000…0001](https://etherscan.io/address/0x0000000000000000000000000000000000000001), an address with no code.

## Reviewer notes

### Mechanism

_validateSignature (src/TokenVestingLinear.sol, lines 322-328) recovers a signer with ECDSA.recover and compares it with signerAddress; activateVesting reaches it through _findRecepientWallet only when the recipient wallet differs from the schedule's own wallet. setSignerAddress (line 163) is onlyOwner. At the block signerAddress is address 0x01, set the same at blocks 20,000,000 and 24,000,000, so the signed path accepts nothing today. Under EIP-8151 a recovery of an account with real code returns no address, so a signer set later that moved to real code would be refused (an EIP-7702 delegation still recovers). The contract holds PORTAL tokens released by releaseTokens, which needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code and _validateSignature has none (lines 322-328).
- Ruled out: releaseTokens (line 123) needs no signature, so claims by activated recipients do not depend on the signer.
- Ruled out: the owner's own state was not read beyond its code: whether it can act is not shown here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
