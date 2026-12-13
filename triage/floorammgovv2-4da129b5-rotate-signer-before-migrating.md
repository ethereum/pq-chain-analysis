---
id: floorammgovv2-4da129b5-rotate-signer-before-migrating
format: 2
title: Referral attestations need an authority the team must rotate
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the referral authority's account takes real code; the authority can set another."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x4da129b5038509801021b80c7fd5771e82530c6b"
  name: "FloorAmmGovV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4da129b5038509801021b80c7fd5771e82530c6b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a fresh referral authority with setReferralAuthority, and rotate it before its account takes real code.
evidence_level: source
checks:
- id: recover
  source: "0x4da129b5038509801021b80c7fd5771e82530c6b"
  file: "src/v2/FloorAmmGovV2.sol"
  lines: [223, 224]
  has: "if (e != ECDSA.RecoverError.NoError || signer != _s().referralAuthority) revert IFloorAmm.BadReferralSig();"
  says: "an attestation must recover to the stored referral authority"
  for: [what, evidence-1]
- id: setter
  source: "0x4da129b5038509801021b80c7fd5771e82530c6b"
  file: "src/v2/FloorAmmGovV2.sol"
  lines: [82, 83]
  has: "function setReferralAuthority(address r) external onlyAuthority {"
  says: "the authority replaces the referral authority"
  for: [justification, action]
- id: signer
  call: "0x4da129b5038509801021b80c7fd5771e82530c6b"
  fn: "referralAuthority()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "no referral authority is set at the block"
  for: [what, evidence-2]
sources:
- who: "skylenet:T-01a261d8-c4b5-75e2-b49c-bb2352083599 (DeepSeek)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This AMM accepts a referral attestation signed by its referral authority, recovered with ECDSA. No referral authority is set at the block, so no attestation validates; the authority sets one and must rotate it before its account takes real code.

## Evidence

- [_authorized](https://etherscan.io/address/0x4da129b5038509801021b80c7fd5771e82530c6b#code) recovers the referral attestation and requires the stored referral authority.
- [setReferralAuthority](https://etherscan.io/address/0x4da129b5038509801021b80c7fd5771e82530c6b#code) is the authority's.

## Reviewer notes

### Mechanism

_authorized (221-225) wraps the hash in the Ethereum signed-message prefix, recovers it with ECDSA.tryRecover and requires it to equal _s().referralAuthority (223-224). setReferralAuthority (82-84) is onlyAuthority. referralAuthority() is zero at the block, so the attestation path is dormant, not closed. Under EIP-8151 a signer whose account has real code is not recovered.

### Checks

- Header facts at block 26,590,000; row 60 of the post-snapshot rows (#465, task #1436).
- No referral authority is set at the block; the contract holds nothing.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #1436, rows 501-600).
