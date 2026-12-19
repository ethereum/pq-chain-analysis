---
id: goldbux-0c81dc84-rotate-signer-before-migrating
format: 2
title: GoldBux claim signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop counting a signer whose account takes real code; the owner can replace the key with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c81dc8473a321c7919ceffbbf75d212e9096cf3'
  name: GoldBux
  code: verified
  code_url: https://etherscan.io/address/0x0c81dc8473a321c7919ceffbbf75d212e9096cf3#code
  copies: 1
  admin: '0x44da678f4836ee3fae02ff0df11804f66114af32'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Have the owner call setSigner with a new key before the claim signer's account takes real code.
evidence_level: source
checks:
- id: claim
  source: '0x0c81dc8473a321c7919ceffbbf75d212e9096cf3'
  file: GoldBux.sol
  line: 94
  has: require(isValidSignature(msgHash, signature), "Invalid signature");
  says: claim requires a valid signature over the caller, nonce, expiry and amount
  for:
  - evidence-1
  - what
- id: recover
  source: '0x0c81dc8473a321c7919ceffbbf75d212e9096cf3'
  file: GoldBux.sol
  line: 103
  has: return signedHash.recover(signature) == claimSigner;
  says: the signature is recovered with ECDSA and compared with the stored claim signer; no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x0c81dc8473a321c7919ceffbbf75d212e9096cf3'
  file: GoldBux.sol
  lines:
  - 73
  - 75
  has: function setSigner(address signer) external onlyOwner {
  says: the owner can replace the claim signer
  for:
  - action
  - evidence-2
  - justification
- id: unpause
  source: '0x0c81dc8473a321c7919ceffbbf75d212e9096cf3'
  file: GoldBux.sol
  lines:
  - 69
  - 71
  has: function unpause() external onlyOwner {
  says: the owner can unpause claims
  for:
  - evidence-2
- id: paused
  call: '0x0c81dc8473a321c7919ceffbbf75d212e9096cf3'
  fn: paused()(bool)
  is: true
  says: claims are paused at the block (claim requires not paused)
  for:
  - what
- id: signer
  call: '0x0c81dc8473a321c7919ceffbbf75d212e9096cf3'
  fn: claimSigner()(address)
  is: '0x7dfd9697c6a7ab3ed5f26f4fa38d967a4a687f29'
  says: the stored claim signer
  for:
  - what
- id: signercode
  code: '0x7dfd9697c6a7ab3ed5f26f4fa38d967a4a687f29'
  is: empty
  says: the claim signer is an account without code
  for:
  - what
- id: owner
  call: '0x0c81dc8473a321c7919ceffbbf75d212e9096cf3'
  fn: owner()(address)
  is: '0x44da678f4836ee3fae02ff0df11804f66114af32'
  says: the owner who can call setSigner and unpause
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x44da678f4836ee3fae02ff0df11804f66114af32'
  is: empty
  says: the owner is an account without code, so a live key can call setSigner
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0c81dc84, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GoldBux claim signer must be replaced before its account takes real code. GoldBux pays tokens to
    a caller who presents a claim signed by one stored key, today a plain account. If that account takes real code,
    its signatures stop counting; an EIP-7702 delegation keeps working. Claims are paused today. Have the owner
    call setSigner with a new key before the claim signer''s account takes real code. INFORMATIONAL PQ-17 (confirmed),
    kept from the old entry. Refuter agree.'
related: []
---

## What happens

GoldBux pays tokens to a caller who presents a claim signed by one stored key, today a plain account. If that account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. Claims are paused today.

## Evidence

- [claim](https://etherscan.io/address/0x0c81dc8473a321c7919ceffbbf75d212e9096cf3#code) accepts a signature only if it recovers to the stored claim signer.
- [setSigner](https://etherscan.io/address/0x0c81dc8473a321c7919ceffbbf75d212e9096cf3#code) replaces the key; its owner is an account without real code, and it can unpause claims.

## Reviewer notes

### Mechanism

claim (GoldBux.sol 86-99) requires the contract not paused, an unused nonce, an unexpired window, then isValidSignature (101-104), which hashes the message and compares the ECDSA-recovered address with the stored claimSigner; no ERC-1271 path. The signer is set in the constructor and replaced by setSigner (73-75, onlyOwner). The owner is an account with no code at the block. Under EIP-8151 a signer account with real code recovers nothing, so claim reverts until setSigner installs another key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature (101-104) has none.
- Ruled out: an owner-only setSigner with a dead owner: the owner is an account with no code, not the zero address.
- Ruled out: a direct path instead of the signature: claim needs the signature; the owner's airdrop moves held tokens without one, but that is the owner's act, not a user's.
- Ruled out: a fixed gas amount for the recovery: ECDSA.recover calls ecrecover with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
