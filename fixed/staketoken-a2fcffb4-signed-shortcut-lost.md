---
id: staketoken-a2fcffb4-signed-shortcut-lost
format: 2
title: "StakeToken permit deposits stop for depositors whose accounts take code"
status: confirmed
severity: "INFORMATIONAL"
justification: "depositWithPermit pulls the underlying's permit; a depositor whose account takes code can approve directly."
category: "migration-notice"
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xa2fcffb428f9bb65d6aabd5265b81281094d761f"
  name: "StakeToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa2fcffb428f9bb65d6aabd5265b81281094d761f#code
  proxy_of: "0x31dab552b64a75609a92f26c4a597bc04222fc3c"
  copies: 1
  family: "0x66623314836a5a63015443aa6d5cdf6792f30598ad887828f18ce138129dd9b3"
  upgradeable: "yes"
  admin: "0x58b316b99993d31abf98adba69f113065325fe7a"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Depositors whose accounts take real code approve the vault directly and call deposit instead of depositWithPermit."
evidence_level: "bytecode"
checks:
- id: permit-flow
  source: "0x31dab552b64a75609a92f26c4a597bc04222fc3c"
  file: src/contracts/stakeToken/StakeToken.sol
  lines: [71, 78]
  has: "function depositWithPermit("
  says: depositWithPermit pulls the underlying's permit for the depositor
  for: [what, evidence-1]
- id: permit-foreign
  call: "0xa2fcffb428f9bb65d6aabd5265b81281094d761f"
  data: "0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000773593ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000110000000000000000000000000000000000000000000000000000000000000022"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xf645eedf"
  says: a permit with a foreign signature is refused
  for: [what, justification]
- id: approve
  call: "0xa2fcffb428f9bb65d6aabd5265b81281094d761f"
  data: "0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: approve sets the caller's own allowance without a signature
  for: [evidence-2, action]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25b90-7e03-75cb-81d4-1962b0139171"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the checks re-run at block 26590000 agree with the card and the header facts match the node"
  claims: "b49623f4a2cb99421f356130467b7fe5b25796a903790d8eee426f8da4c38695"
---

## What happens

This StakeToken token's permit lets a holder approve a spender with an ECDSA signature instead of a transaction. A holder whose account takes real code can no longer sign one; it can still approve directly.

## Evidence

- [depositWithPermit](https://etherscan.io/address/0x31dab552b64a75609a92f26c4a597bc04222fc3c#code) calls the underlying's permit at line 78; the vault recovers nothing itself.
- [The probe](https://etherscan.io/address/0xa2fcffb428f9bb65d6aabd5265b81281094d761f#code) at the block: a permit with a foreign signature reverts; approve succeeds.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of Aave's StakeToken, an ERC-4626 vault over a permitted asset. depositWithPermit and cooldownWithPermit (StakeToken.sol, lines 71, 93) call IERC20Permit(asset()).permit (line 78), so the depositor's signature is recovered by the underlying token's code and must return the depositor; the vault itself recovers nothing. Under EIP-8151 a depositor whose account takes real code can no longer sign that permit; approve plus the plain deposit is the direct path, and withdrawals take no signature.

### Checks

- Header facts at block 26,590,000; row 260 of the post-snapshot proxy rows (#524, task #559), family `0x66623314`, 1 address of the sweep run this code.


### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #559).