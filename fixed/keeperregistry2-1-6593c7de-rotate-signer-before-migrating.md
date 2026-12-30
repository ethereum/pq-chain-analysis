---
id: keeperregistry2-1-6593c7de-rotate-signer-before-migrating
format: 2
title: Keeper registry signers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if signers move their own accounts to real code; the owner can replace them first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6593c7de001fc8542bb1703532ee1e5aa0d458fd'
  name: KeeperRegistry2_1
  project: chainlink
  code: verified
  code_url: https://etherscan.io/address/0x6593c7de001fc8542bb1703532ee1e5aa0d458fd#code
  copies: 1
  admin: '0xcc4b5b07316be81ed6edb44ca61e4cab28a1950d'
value:
  usd: 172653
  basis: held
activity: {}
impact: liveness
action: Replace a signer with setConfig before that signer's account moves to real code.
evidence_level: source
checks:
- id: c1
  source: '0x6593c7de001fc8542bb1703532ee1e5aa0d458fd'
  file: src/v0.8/automation/v2_1/KeeperRegistryBase2_1.sol
  line: 831
  has: signerAddress = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: Report signatures are verified with secp256k1 ecrecover.
  for:
  - evidence-1
  - what
- id: sig-active
  source: '0x6593c7de001fc8542bb1703532ee1e5aa0d458fd'
  file: src/v0.8/automation/v2_1/KeeperRegistryBase2_1.sol
  has: if (!signer.active) revert OnlyActiveSigners();
  line: 833
  says: Recovered signer must be an active configured signer.
  for:
  - evidence-1
  - what
- id: sig-dup
  source: '0x6593c7de001fc8542bb1703532ee1e5aa0d458fd'
  file: src/v0.8/automation/v2_1/KeeperRegistryBase2_1.sol
  has: revert DuplicateSigners();
  line: 839
  says: Duplicate signers are rejected.
  for:
  - what
- id: perform
  source: '0x6593c7de001fc8542bb1703532ee1e5aa0d458fd'
  file: src/v0.8/automation/v2_1/KeeperRegistryBase2_1.sol
  has: return forwarder.forward(performGas, performData);
  line: 865
  says: Report performData is forwarded to the upkeep.
  for:
  - what
- id: setcfg
  source: '0x6593c7de001fc8542bb1703532ee1e5aa0d458fd'
  file: src/v0.8/automation/v2_1/KeeperRegistry2_1.sol
  has: function setConfigTypeSafe(
  says: setConfigTypeSafe sets signers
  line: 246
  for:
  - action
  - evidence-2
  - what
- id: setcfg-own
  source: '0x6593c7de001fc8542bb1703532ee1e5aa0d458fd'
  file: src/v0.8/automation/v2_1/KeeperRegistry2_1.sol
  has: ) public onlyOwner {
  says: setConfigTypeSafe is owner-only
  lines:
  - 246
  - 253
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x6593c7de001fc8542bb1703532ee1e5aa0d458fd'
  fn: owner()(address)
  is: '0xcc4b5b07316be81ed6edb44ca61e4cab28a1950d'
  says: the owner
  for:
  - evidence-2
  - justification
  - what
- id: owner-safe
  call: '0xcc4b5b07316be81ed6edb44ca61e4cab28a1950d'
  fn: getThreshold()(uint256)
  is: '4'
  says: the owner is a Safe needing four signatures
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6593c7de, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Keeper registry signers must be replaced before moving to real code. This Chainlink Automation
    registry performs upkeeps only on reports signed with ECDSA by its active configured signers. A signer whose
    account moves to real code stops counting; once too few can sign, upkeeps stop until the owner, a 4-of-N Safe,
    sets new signers. Replace a signer with setConfig before that signer''s account moves to real code. INFORMATIONAL
    PQ-17 (confirmed), re-rated from the old unrated entry. Refuter agreed.'
related: []
---

## What happens

This Chainlink Automation registry performs upkeeps only on reports signed with ECDSA by its active configured signers. A signer whose account moves to real code stops counting; once too few can sign, upkeeps stop until the owner, a 4-of-N Safe, sets new signers.

## Evidence

- [_verifyReport](https://etherscan.io/address/0x6593c7de001fc8542bb1703532ee1e5aa0d458fd#code) recovers each signature with ecrecover and requires an active signer.
- [setConfigTypeSafe](https://etherscan.io/address/0x6593c7de001fc8542bb1703532ee1e5aa0d458fd#code) lets only the owner replace signers.

## Reviewer notes

### Mechanism

KeeperRegistryBase2_1 recovers each report signature with ecrecover (line 831), requires an active signer (line 833) and rejects duplicates (line 839), then performs the upkeep (line 865). setConfig calls setConfigTypeSafe (lines 246-253, onlyOwner), which replaces signers and transmitters; the owner is Safe 0xcc4b5b07 with threshold 4. The registry holds LINK of upkeep balances.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: reports are checked with ecrecover only (line 831).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: re-read for issue #6132. Holds.
