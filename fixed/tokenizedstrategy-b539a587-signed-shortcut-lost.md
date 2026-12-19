---
id: tokenizedstrategy-b539a587-signed-shortcut-lost
format: 2
title: "Yearn strategy shares' permits stop for holders whose accounts take real code"
status: confirmed
severity: "INFORMATIONAL"
justification: "A holder's permit signature stops recovering once its account takes code; approve stays."
category: "migration-notice"
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xb539a58707f0737a889130bba48dbc74f732de9b"
  name: "TokenizedStrategy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb539a58707f0737a889130bba48dbc74f732de9b#code
  proxy_of: "0xc6d5f878d8d865cbbf5ad69f3a501dcf5cc78632"
  copies: 1
  family: "0x98c39ab2c45051de39e4eb7bac2785d87822378d4ec0d07528e85cfa846c5a08"
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Holders whose accounts take real code approve with a direct call instead of a permit signature."
evidence_level: "source"
checks:
- id: permit-recover
  source: "0xc6d5f878d8d865cbbf5ad69f3a501dcf5cc78632"
  file: contracts/tokenized-strategy/TokenizedStrategy.sol
  line: 1981
  has: "address recoveredAddress = ecrecover("
  says: the permit requires ecrecover to return the holder
  for: [what, evidence-1]
- id: permit-foreign
  call: "0xb539a58707f0737a889130bba48dbc74f732de9b"
  data: "0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000773593ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000110000000000000000000000000000000000000000000000000000000000000022"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "ERC20: INVALID_SIGNER"
  says: a permit with a foreign signature is refused
  for: [what, justification]
- id: approve
  call: "0xb539a58707f0737a889130bba48dbc74f732de9b"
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
  claims: "0941a256b1647fbaf74348cb0d79799f26c6c0fe3d157e8c0aab58647eb5fae7"
---

## What happens

This TokenizedStrategy token's permit lets a holder approve a spender with an ECDSA signature instead of a transaction. A holder whose account takes real code can no longer sign one; it can still approve directly.

## Evidence

- [permit](https://etherscan.io/address/0xc6d5f878d8d865cbbf5ad69f3a501dcf5cc78632#code) recovers with ecrecover and requires the holder.
- [The probe](https://etherscan.io/address/0xb539a58707f0737a889130bba48dbc74f732de9b#code) at the block: a foreign signature reverts ERC20: INVALID_SIGNER; approve succeeds.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of Yearn's TokenizedStrategy, the shared implementation of v3 strategy shares. Its permit (TokenizedStrategy.sol, line 1967) builds the EIP-712 digest and recovers it with ecrecover (line 1981), requiring the holder (reverts ERC20: INVALID_SIGNER on a foreign signature). approve sets the caller's allowance directly. Under EIP-8151 a holder whose account takes real code loses the permit; deposits, withdrawals and transfers take no signature.

### Checks

- Header facts at block 26,590,000; row 279 of the post-snapshot proxy rows (#524, task #559), family `0x98c39ab2`, 1 address of the sweep run this code.


### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #559).