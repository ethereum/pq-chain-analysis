---
id: curveexchangeadaptersbtc-aeade605-signed-shortcut-lost
format: 2
title: Curve sBTC adapter relayed calls stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed path is lost for a user whose account takes real code; direct calls keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaeade605d01fe9a8e9c4b3aa0130a90d62167029'
  name: CurveExchangeAdapterSBTC
  label: 'Curve: sBTC Adapter 3'
  code: verified
  code_url: https://etherscan.io/address/0xaeade605d01fe9a8e9c4b3aa0130a90d62167029#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 3247
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users whose accounts take real code to call the adapter directly instead of through signed relayed
  calls.
evidence_level: source
checks:
- id: exec
  source: '0xaeade605d01fe9a8e9c4b3aa0130a90d62167029'
  file: browser/CurveAdapterSBTCBiconomyFixed.sol
  line: 64
  has: require(verify(userAddress, message, length, nonces[userAddress], getChainID(), sigR, sigS, sigV)
  says: a relayed call runs only when its signature verifies for the named user
  for:
  - what
- id: verify
  source: '0xaeade605d01fe9a8e9c4b3aa0130a90d62167029'
  file: browser/CurveAdapterSBTCBiconomyFixed.sol
  line: 86
  has: return (owner == ecrecover(hash, sigV, sigR, sigS));
  says: the named user must equal the ECDSA-recovered signer
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xaeade605d01fe9a8e9c4b3aa0130a90d62167029'
  file: browser/CurveAdapterSBTCBiconomyFixed.sol
  lines:
  - 113
  - 124
  has: sender = msg.sender;
  says: outside a relayed call the user is the caller, so each function can be called directly
  for:
  - action
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-aeade605, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CurveExchangeAdapterSBTC (verified): relayed calls need the user''s ECDSA signature (plain ecrecover,
    no ERC-1271), and every function they reach takes the caller as the user in a direct call, including both mint
    paths, so a user with real code loses only the relayed shortcut. Re-rated from LOW to INFORMATIONAL PQ-19. Its
    1.8 ETH has no way out today (no code path sends ETH), which the change does not affect. The refuter agreed.'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source checks pass: the relayed path requires the user to equal the ecrecover signer (no ERC-1271), and msgSender falls back to msg.sender, so every act stays open by direct call; PQ-19 migration notice, INFORMATIONAL, liveness, action fit."
  claims: "c890813040e5684922458a3ceeaf557f7c3be9c81c3789bbc8fdb11fda166279"
related: []
---

## What happens

The Curve sBTC adapter accepts relayed calls signed by the user with ECDSA, or the same calls sent directly. A user whose account takes real code loses the relayed path; direct calls and EIP-7702 delegations keep working.

## Evidence

- [verify](https://etherscan.io/address/0xaeade605d01fe9a8e9c4b3aa0130a90d62167029#code) requires the user named in a relayed call to equal the ECDSA-recovered signer; msgSender falls back to the caller for direct calls.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 60-72) requires verify(userAddress, ...) and then calls the contract itself with userAddress appended. verify (lines 80-87) compares userAddress with ecrecover of a personal-sign hash; ecrecover is the Solidity builtin, which forwards all gas. msgSender (lines 113-124) reads the appended address only when the caller is the contract itself, otherwise it returns msg.sender, so every user function (mintThenSwap, mintThenDeposit, recoverStuck, the burn functions) can be called directly by the user.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the source has no isValidSignature call.
- Ruled out: a fixed gas for the recovery: verify uses the builtin ecrecover, which forwards all gas.
- Ruled out: a proxy or upgrade path: the scaffold reads no proxy and the code is not upgradeable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
