---
id: router-8a8eec7b-fixed-signer
format: 2
title: Payment router stops if its invoice signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the backend signer moves its account to real code; a new router with a new key avoids
  it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a8eec7b704f045114ddd6199a9a71f0883af3c6'
  name: Router
  project: safeconnect
  code: verified
  code_url: https://etherscan.io/address/0x8a8eec7b704f045114ddd6199a9a71f0883af3c6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new router with a new invoice signer before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8a8eec7b704f045114ddd6199a9a71f0883af3c6'
  file: src/Router.sol
  lines:
  - 222
  - 223
  has: if (recovered != APPROVED_SIGNER) revert InvalidSignature();
  says: pay recovers the invoice signature with ECDSA and reverts unless it is APPROVED_SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x8a8eec7b704f045114ddd6199a9a71f0883af3c6'
  file: src/Router.sol
  line: 66
  has: address public immutable APPROVED_SIGNER;
  says: the signer is an immutable fixed at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rotation
  source: '0x8a8eec7b704f045114ddd6199a9a71f0883af3c6'
  file: src/Router.sol
  line: 65
  has: rotation means deploying a new router
  says: the source says a new signer needs a new router
  for:
  - action
  - justification
- id: backend
  source: '0x8a8eec7b704f045114ddd6199a9a71f0883af3c6'
  file: src/Router.sol
  line: 150
  has: _approvedSigner backend signer address
  says: the signer is the team's backend key
  for:
  - action
  - what
- id: title
  source: '0x8a8eec7b704f045114ddd6199a9a71f0883af3c6'
  file: src/Router.sol
  line: 10
  has: /// @title SafeConnect Payment Router
  says: the verified source names SafeConnect
  for:
  - project
  - what
- id: ecrecover
  source: '0x8a8eec7b704f045114ddd6199a9a71f0883af3c6'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the plain ecrecover builtin, with no ERC-1271 fallback
  for:
  - what
- id: signer
  call: '0x8a8eec7b704f045114ddd6199a9a71f0883af3c6'
  fn: APPROVED_SIGNER()(address)
  is: '0x7ff5b8b7e2561a6d7ac9f0e6e192bc364eeb97ef'
  says: the invoice signer at the block
  for:
  - evidence-2
- id: signercode
  code: '0x7ff5b8b7e2561a6d7ac9f0e6e192bc364eeb97ef'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
- id: signernonce
  nonce: '0x7ff5b8b7e2561a6d7ac9f0e6e192bc364eeb97ef'
  is: 17
  says: the signer key has sent 17 transactions, so it is live
  for:
  - evidence-2
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8a8eec7b, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-196, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: refuter agreed with no objections; card kept as drafted'
- who: "reader-196"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: APPROVED_SIGNER is immutable (Router.sol:66, 170), checked at 222-223 on payments payers send; no owner, pause or other pay path; signer EOA, nonce 17"
  claims: "73ff4e9ddee16f2c77f67dd3d08d338508cd10f8e01c597127cb7cee38694fa4"
related: []
---

## What happens

This router takes tip and subscription payments only against an invoice signed by one backend key fixed at deployment. If that key's account takes real code, every payment reverts; payers cannot make the key vouch. An EIP-7702 delegation keeps working.

## Evidence

- [pay](https://etherscan.io/address/0x8a8eec7b704f045114ddd6199a9a71f0883af3c6#code) recovers the invoice signature with ECDSA and reverts unless it is the immutable APPROVED_SIGNER.
- The [signer](https://etherscan.io/address/0x7ff5b8b7e2561a6d7ac9f0e6e192bc364eeb97ef) has no code and has sent 17 transactions.

## Reviewer notes

### Mechanism

pay (Router.sol lines 194-244) checks the recipient, fee collector, purpose and expiry, hashes the InvoiceTerms with EIP-712, recovers the signer with OpenZeppelin ECDSA.recover (plain ecrecover, all gas forwarded) and reverts InvalidSignature unless it equals APPROVED_SIGNER (line 223). Only then does it mark the invoice used and move the payer's ETH or tokens to the recipient and fee collector. APPROVED_SIGNER is an immutable set in the constructor (lines 66, 170); the contract has no owner, admin or upgrade, and a comment says rotation means deploying a new router. At the block the signer 0x7ff5...97ef has no code and nonce 17. The payer sends the transaction and cannot run the signer's code, so the amended vouch does not help the payer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: pay calls only ECDSA.recover (line 222), no isValidSignature in Router.sol.
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin, which forwards all gas (ECDSA.sol line 148).
- Ruled out: another way to pay: receive() only takes an anti-spam fee and refunds the rest (lines 388-431); it pays no invoice.
- Ruled out: a signer that is already unset or a contract: APPROVED_SIGNER reads 0x7ff5...97ef, an account with no code and nonce 17.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
