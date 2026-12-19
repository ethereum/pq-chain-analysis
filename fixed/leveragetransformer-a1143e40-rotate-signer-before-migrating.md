---
id: leveragetransformer-a1143e40-rotate-signer-before-migrating
format: 2
title: Leverage mints stop if the approving signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the approving signer moves to real code; the owner can then replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa1143e401cd2b996987008cf62957491aa428171'
  name: LeverageTransformer
  code: verified
  code_url: https://etherscan.io/address/0xa1143e401cd2b996987008cf62957491aa428171#code
  copies: 2
  family: 91d68a380bf945460da78a09061ebcfd
  admin: '0xc5f5e4e6dbd759a9ac9890de04035b792af641c3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new trusted signer with setTrustedSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: entry
  source: '0xa1143e401cd2b996987008cf62957491aa428171'
  file: contracts/rb8.sol
  line: 324
  has: _verifySignatureMint(params);
  says: flashLeverageMint checks the signer's approval before it mints
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xa1143e401cd2b996987008cf62957491aa428171'
  file: contracts/rb8.sol
  lines:
  - 437
  - 438
  has: if (signer == address(0) || !isTrustedSigner[signer]) revert InvalidSignature();
  says: the approval is recovered with ecrecover and must come from a trusted signer
  for:
  - evidence-1
  - justification
  - what
- id: len
  source: '0xa1143e401cd2b996987008cf62957491aa428171'
  file: contracts/rb8.sol
  line: 420
  has: if (params.signature.length != 65) revert InvalidSignature();
  says: only a 65-byte ECDSA signature is accepted
  for:
  - what
- id: rotate
  source: '0xa1143e401cd2b996987008cf62957491aa428171'
  file: contracts/rb8.sol
  lines:
  - 293
  - 294
  has: function setTrustedSigner(address signer, bool status) external onlyOwner {
  says: the owner sets or clears any trusted signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xa1143e401cd2b996987008cf62957491aa428171'
  fn: owner()(address)
  is: '0xc5f5e4e6dbd759a9ac9890de04035b792af641c3'
  says: the owner that can change the trusted signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xc5f5e4e6dbd759a9ac9890de04035b792af641c3'
  is: delegation
  says: the owner is an account with an EIP-7702 delegation, not a dead address
  for:
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0xc5f5e4e6dbd759a9ac9890de04035b792af641c3'
  min: 23970
  says: the owner has sent 23,970 transactions
  for:
  - evidence-2
- id: paused
  call: '0xa1143e401cd2b996987008cf62957491aa428171'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a1143e40, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: LeverageTransformer''s flashLeverageMint checks approvals with plain ecrecover
    against its trusted signers (no ERC-1271); the live owner can replace them with setTrustedSigner.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rb8.sol:420-438 accepts only an ecrecover'd 65-byte signature from isTrustedSigner; setTrustedSigner (293) is onlyOwner and the owner is a live 7702-delegated account"
  claims: "aad97ba8a741b9c6890dffa27955283814953429eccf33d3891acfce4b82bad9"
related: []
---

## What happens

This contract opens leveraged Uniswap positions only when a trusted signer approves each request with an ECDSA signature. If that signer's account moves to real code, its approvals stop counting and mints fail; an EIP-7702 delegation keeps working. The owner can add or remove trusted signers.

## Evidence

- [flashLeverageMint](https://etherscan.io/address/0xa1143e401cd2b996987008cf62957491aa428171#code) recovers the approval with ecrecover and requires a trusted signer.
- [setTrustedSigner](https://etherscan.io/address/0xa1143e401cd2b996987008cf62957491aa428171#code) lets the owner, a live account, change the trusted signers.

## Reviewer notes

### Mechanism

flashLeverageMint (lines 313-324) requires msg.sender to be params.user, is not paused at the block, and calls _verifySignatureMint. That builds an EIP-712 hash of the request with the user's nonce, requires a 65-byte signature (line 420), recovers it with ecrecover (line 437) and reverts unless the recovered address is in isTrustedSigner (line 438). The signer approves requests; the user only sends them. setTrustedSigner (lines 293-296, onlyOwner) sets or clears any address in isTrustedSigner. The owner at the block is an account with an EIP-7702 delegation and 23,970 transactions sent, so it can act.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignatureMint has none, only ecrecover on a 65-byte signature (lines 420-438).
- Ruled out: a paused contract: paused() is false at the block.
- Ruled out: a fixed gas amount for the recovery: ecrecover is called as a plain Solidity call (line 437), which forwards the gas it needs.
- Ruled out: the owner itself as trusted signer: isTrustedSigner(owner) is false at the block.

### Questions

- Which addresses are trusted signers at block 26,438,999? Only the constructor argument and SignerUpdated logs show it; is the set non-empty, and has flashLeverageMint ever been called?
- Which other address runs the same code (the row says 2 copies), and is it in use?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
