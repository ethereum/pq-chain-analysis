---
id: contract-029002cc-rotate-signer-before-migrating
format: 2
title: Claim registry's signed claims verify against a role-set authority
status: candidate
severity: INFORMATIONAL
justification: Claims recover against a stored authority behind access control, re-keyable before any migration.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x029002cc66bab5963153d3ba68970d338bae8a0e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x029002cc66bab5963153d3ba68970d338bae8a0e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action:
evidence_level: bytecode
checks:
- id: claim-shape
  selector: "0x029002cc66bab5963153d3ba68970d338bae8a0e"
  fn: claim(bytes32,address,uint256,bytes)
  says: the code takes claims over a claim digest (CLAIM_TYPEHASH, claimDigest(bytes32,address,uint256)) with envelopes and whitelisted tokens
  for: [what]
- id: upgrade-shape
  selector: "0x029002cc66bab5963153d3ba68970d338bae8a0e"
  fn: proxiableUUID()
  says: the contract is a UUPS implementation behind access control (grantRole, getRoleAdmin)
  for: [upgradeable]
- id: state
  call: "0x029002cc66bab5963153d3ba68970d338bae8a0e"
  fn: paused()(bool)
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the registry is unpaused at the block
  for: [what, evidence-2]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L492
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

An unverified claim registry with access control and a UUPS upgrade path takes signed claims over claim digests (whitelisted tokens, envelopes, pausable). The recovered claim signer is compared with a stored value (the sweep's flag), most plausibly a role-set authority.

## Evidence

- The [code](https://etherscan.io/address/0x029002cc66bab5963153d3ba68970d338bae8a0e#code) carries `claim(bytes32,address,uint256,bytes)`, `claimDigest`, `CLAIM_TYPEHASH()`, `getEnvelope` and a UUPS upgrade interface.
- `paused()` reads false at block 26,590,000 ([the account](https://etherscan.io/address/0x029002cc66bab5963153d3ba68970d338bae8a0e)).

## Reviewer notes

### Mechanism

The dispatch decodes to an AccessControl + UUPS claim registry: claims bind an id, recipient and amount in a typed digest, carry envelopes (getEnvelope), and settle in whitelisted tokens. The ecrecover site sits behind the sweep's eq_storage flag; the recovered signer's match target (a role address or a per-claim authority) is not decoded from bytecode. Under EIP-8151 the authority's account with real code stops claims until the role set re-keys; the contract upgrades by UUPS.

### Checks

- eth_getCode at block 26,590,000: 19,630 bytes; no EIP-7702 designator; the EIP-1967 slot reads zero at the block (an implementation, not behind a live proxy)
- Sourcify and Blockscout hold no verified source
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode and calls (task #536, rows 421 to 500).

### Questions

- Which stored value the claim signature must match (a role address or per-claim data), and whether any claim ran at the block.
