---
id: moistupgradeableaccount-41ca3b5f-rotate-signer-before-migrating
format: 2
title: Upgradeable account's owner signature path is closed while uninitialized
status: candidate
severity: INFORMATIONAL
justification: The owner is unset at the block, so nothing is checked, and the owner re-keys through the UUPS upgrade it controls.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x41ca3b5f3c613ab6178880a8f7c8d518f03451d0"
  name: MoistUpgradeableAccount
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x41ca3b5f3c613ab6178880a8f7c8d518f03451d0#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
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
evidence_level: source
checks:
- id: name
  source: "0x41ca3b5f3c613ab6178880a8f7c8d518f03451d0"
  file: MoistUpgradeableAccount.sol
  line: 20
  has: contract MoistUpgradeableAccount is IERC1822Proxiable
  says: the verified contract names itself MoistUpgradeableAccount, a UUPS account
  for: [name]
- id: recover
  source: "0x41ca3b5f3c613ab6178880a8f7c8d518f03451d0"
  file: MoistUpgradeableAccount.sol
  line: 172
  has: _recover(hash, signature) == current
  says: the account's ERC-1271 answer requires an ECDSA signature recovering to the stored owner, else asks a contract owner through ERC-1271
  for: [what, evidence-1]
- id: init
  source: "0x41ca3b5f3c613ab6178880a8f7c8d518f03451d0"
  file: MoistUpgradeableAccount.sol
  line: 62
  has: initializeAccount(address initialOwner, bytes32 salt, address account)
  says: each account instance fixes its owner at initialization
  for: [what, justification]
- id: owner
  call: "0x41ca3b5f3c613ab6178880a8f7c8d518f03451d0"
  fn: owner()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: the owner is unset at the block, so no account instance lives at this address
  for: [what, evidence-2, justification]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L476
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

A verified UUPS account implementation answers ERC-1271 checks with an ECDSA recovery against the owner fixed at each account's initialization. This deployment's owner reads zero at the block, so no live account sits here, nothing is checked, and nothing breaks by migration.

## Evidence

- The [verified code](https://etherscan.io/address/0x41ca3b5f3c613ab6178880a8f7c8d518f03451d0#code) requires the recovered signer to equal the stored owner for a plain-key owner, or forwards to a contract owner's ERC-1271.
- `owner()` reads the zero address at block 26,590,000 ([the account](https://etherscan.io/address/0x41ca3b5f3c613ab6178880a8f7c8d518f03451d0)).

## Reviewer notes

### Mechanism

MoistUpgradeableAccount is a UUPS implementation (ERC-1822 checked, upgradeToAndCall owner-only) that per-instance stores an owner (initializeAccount with a salt, factory-provisioned): the account's ERC-1271 answer recovers with the ecrecover precompile and compares with the stored owner (the sweep's eq_storage), or forwards to a contract owner. The stored owner cannot be changed except by the owner-driven upgrade, so a migration re-key runs through the same authority. At the block this address is the bare implementation with owner zero.

### Checks

- Sourcify full match; the EIP-1967 slot reads zero at the block
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from verified source (task #536, rows 421 to 500).

### Questions

- Whether any proxy of this implementation initializes later, and who holds those owner keys.
