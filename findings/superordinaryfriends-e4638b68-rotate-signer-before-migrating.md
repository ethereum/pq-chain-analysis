---
id: superordinaryfriends-e4638b68-rotate-signer-before-migrating
format: 2
title: NFT presale passes fail if the phase signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the phase signer moves to real code; the admin can set another signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe4638b681b9f5b4ae99cd783329bde66a50914b5'
  name: SuperordinaryFriends
  code: verified
  code_url: https://etherscan.io/address/0xe4638b681b9f5b4ae99cd783329bde66a50914b5#code
  copies: 3
  family: 523caacac62bfdd0ddb5ca24cc0270c2
  upgradeable: 'no'
  admin: '0x50781806f5267e96cd0d4693894db8d4223bde7f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set each phase signer with setSigner to a key whose account has no real code before reopening a listed phase.
evidence_level: source
checks:
- id: ecrecover
  source: '0xe4638b681b9f5b4ae99cd783329bde66a50914b5'
  file: contracts/lib/Signature.sol
  line: 19
  has: return ecrecover(messageHash, v, r, s);
  says: the pass signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xe4638b681b9f5b4ae99cd783329bde66a50914b5'
  file: contracts/SF.sol
  lines:
  - 138
  - 141
  has: Signature.verify(maxAmount, msg.sender, signature) == _signer
  says: the recovered address must equal the phase's stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0xe4638b681b9f5b4ae99cd783329bde66a50914b5'
  file: contracts/SF.sol
  lines:
  - 206
  - 211
  has: signer[_p] = _signer;
  says: setSigner, admin only, replaces a phase's signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setphase
  source: '0xe4638b681b9f5b4ae99cd783329bde66a50914b5'
  file: contracts/SF.sol
  lines:
  - 226
  - 235
  has: function setPhase(Phases _phase) external onlyRole(DEFAULT_ADMIN_ROLE)
  says: the admin opens a phase, with a signer set for listed phases
  for:
  - action
  - evidence-2
  - what
- id: phase
  call: '0xe4638b681b9f5b4ae99cd783329bde66a50914b5'
  fn: phase()(uint8)
  is: 0
  says: the sale is in phase CLOSED at the block
  for:
  - what
- id: signer1
  call: '0xe4638b681b9f5b4ae99cd783329bde66a50914b5'
  fn: signer(uint8)(address)
  args:
  - 1
  is: '0x0000000000000000000000000000000000000000'
  says: no OG list signer is set
  for:
  - what
- id: signer2
  call: '0xe4638b681b9f5b4ae99cd783329bde66a50914b5'
  fn: signer(uint8)(address)
  args:
  - 2
  is: '0x0000000000000000000000000000000000000000'
  says: no whitelist signer is set
  for:
  - what
- id: signer3
  call: '0xe4638b681b9f5b4ae99cd783329bde66a50914b5'
  fn: signer(uint8)(address)
  args:
  - 3
  is: '0x0000000000000000000000000000000000000000'
  says: no waitlist signer is set
  for:
  - what
- id: admin
  call: '0xe4638b681b9f5b4ae99cd783329bde66a50914b5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x4e2b32230c0c0388e35790257b0c89e40e3ac6c5'
  is: true
  says: 0x4e2b32230c0c0388e35790257b0c89e40e3ac6c5 holds DEFAULT_ADMIN_ROLE, which setSigner and setPhase require
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-code
  code: '0x4e2b32230c0c0388e35790257b0c89e40e3ac6c5'
  is: empty
  says: the admin is an account without code
  for:
  - action
  - what
- id: admin-nonce
  nonce: '0x4e2b32230c0c0388e35790257b0c89e40e3ac6c5'
  min: 1
  says: the admin key has sent transactions
  for:
  - action
- id: supply
  call: '0xe4638b681b9f5b4ae99cd783329bde66a50914b5'
  fn: totalSupply()(uint256)
  is: 150
  says: 150 of 2,500 tokens are minted, so supply is left
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e4638b68, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SuperordinaryFriends: the three pass-gated mint phases accept a pass only when ecrecover returns
    that phase''s stored signer (SF.sol 138-141, Signature.sol 19), no ERC-1271. PQ-17, INFORMATIONAL, dormant:
    the sale is closed and no signer is set, but the live DEFAULT_ADMIN_ROLE holder 0x4e2b...c6c5 can set a signer
    and reopen a phase. The first author left that holder open; I read it from the role''s RoleGranted log at creation
    and hasRole at the block (feedback.md), and a fresh author wrote this card from it. The refuter agreed on every
    part.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifyMint (SF.sol:138-141) requires ecrecover result == stored phase signer; admin-only setSigner/setPhase (206-235); phase CLOSED and signers unset stated as dormant"
  claims: "0a974de6a43ae703f35fdaf78e06e8a49b54a3184eb18770027b1d6adf38f7bc"
related: []
---

## What happens

This NFT sale mints its three listed phases only for buyers holding a pass the phase signer signed with ECDSA. The sale is closed and no signer is set; the admin can set one and reopen a phase, and a signer whose account takes real code fails every listed mint.

## Evidence

- [_verifyMint](https://etherscan.io/address/0xe4638b681b9f5b4ae99cd783329bde66a50914b5#code) recovers the pass with ecrecover and requires the phase's stored signer.
- [setSigner and setPhase](https://etherscan.io/address/0xe4638b681b9f5b4ae99cd783329bde66a50914b5#code) let the admin set a phase signer and reopen that phase.

## Reviewer notes

### Mechanism

ogMint, whitelistMint and waitlistMint (SF.sol 79-128) each require their phase and call _verifyMint (130-143), which requires Signature.verify(maxAmount, msg.sender, signature) == signer[phase] (line 139). Signature.verify (Signature.sol 9-20) hashes (target, amount) with the eth_sign prefix and calls ecrecover directly. At block 26,438,999 phase() is 0 (CLOSED) and signer(1..3) are all zero, so no listed mint can run now. setSigner (206-211) and setPhase (226-235, which requires a non-zero signer for a listed phase) are DEFAULT_ADMIN_ROLE only; 0x4e2b32230c0c0388e35790257b0c89e40e3ac6c5 holds that role, has no code and nonce 28, so it can reopen. 150 of 2,500 tokens are minted and the contract is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: Signature.verify calls ecrecover directly and _verifyMint compares the result only (line 139).
- Ruled out: the path closed for good: the live admin can call setSigner and setPhase (checks admin, admin-code, admin-nonce).
- Ruled out: a rated issue: no signature is checked later on chain after another party acted on it, and no fixed gas is given to the precompile; the admin's public mint (phase PUBLIC) and airdrop need no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
