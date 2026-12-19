---
id: cowshed-fa300090-signed-shortcut-lost
format: 2
title: COWShed user loses signed hooks if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the user moves its account to real code; the admin can still run hooks directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xfa30009052b6071c8f0d643f9ab30e0dbe40cc2b"
  name: "COWShed"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa2704cf562ad418bf0453f4b662ebf6a2489ed88#code
  proxy_of: "0xa2704cf562ad418bf0453f4b662ebf6a2489ed88"
  copies: 1
  family: "0x00486febac841665851d60a1027d629419d2a3e706f189a5b5868220759528e5"
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Run hooks through trustedExecuteHooks directly, or make the user's new code answer ERC-1271.
evidence_level: source
checks:
- id: auth-src
  source: "0xa2704cf562ad418bf0453f4b662ebf6a2489ed88"
  file: src/LibAuthenticatedHooks.sol
  lines: [26, 47]
  has: "address recovered = ECDSA.recover(toSign, v, r, s);"
  says: executeHooks checks the user with ERC-1271 when the user has code, else with ecrecover
  for: [what, evidence-1, justification]
- id: trusted-src
  source: "0xa2704cf562ad418bf0453f4b662ebf6a2489ed88"
  file: src/COWShed.sol
  lines: [67, 70]
  has: "function trustedExecuteHooks(Call[] calldata calls) external onlyTrustedExecutor {"
  says: the trusted executor runs the same calls directly, with no signature
  for: [justification, action, evidence-2]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-19
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: executeHooks checks the user with ERC-1271 when it has code, else ecrecover (auth-src); trustedExecuteHooks runs the same calls directly (trusted-src)"
  claims: "4d6647e9d4d40c196357fb1c0a52bdc9b80342380a54cb5fcdc867be38e9433d"
related: []
---

## What happens

This COWShed proxy runs a user's hooks through executeHooks only with a signature: by ERC-1271 if the user has code, else by ECDSA. If the user's account takes real code answering no ERC-1271, signed hooks stop; the admin can still run the same calls directly, with no signature.

## Evidence

- [authenticateHooks](https://etherscan.io/address/0xa2704cf562ad418bf0453f4b662ebf6a2489ed88#code) checks a user with code through ERC-1271 first, and ECDSA only for a user with none.
- [trustedExecuteHooks](https://etherscan.io/address/0xa2704cf562ad418bf0453f4b662ebf6a2489ed88#code) lets the proxy's admin run the same calls directly.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of COWShed 0xa2704cf562ad418bf0453f4b662ebf6a2489ed88. executeHooks (src/COWShed.sol line 55) authenticates the admin's hook batch through LibAuthenticatedHooks.authenticateHooks (src/LibAuthenticatedHooks.sol lines 26-49): a user with code is asked through ERC-1271, a user without code is recovered with ECDSA.recover against the named user. trustedExecuteHooks (line 67) runs the same calls from the trusted executor with no signature. A user whose account takes real code answering no ERC-1271 loses the signed path and keeps the direct one; nothing is locked. Same design as the filed cowshed-012d7570 (an earlier COWShed deployment).

### Checks

- Header facts: this address alone, at block 26,590,000; it holds nothing.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
