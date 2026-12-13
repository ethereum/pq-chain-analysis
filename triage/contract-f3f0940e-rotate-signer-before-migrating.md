---
id: contract-f3f0940e-rotate-signer-before-migrating
format: 2
title: Sale router's signed path is closed with its stored signer unset
status: candidate
severity: INFORMATIONAL
justification: The stored signer and the owner are both unset at the block, so no signature is checked and nothing breaks by migration.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf3f0940e6e1e8b30dcf3c2df2713e0d9f42ac44a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf3f0940e6e1e8b30dcf3c2df2713e0d9f42ac44a#code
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
action:
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: "0xf3f0940e6e1e8b30dcf3c2df2713e0d9f42ac44a"
  has: 60015afa
  says: the code calls the ecrecover precompile at address 0x01 through one shared helper (one occurrence)
  for: [what, evidence-1]
- id: signer-getter
  selector: "0xf3f0940e6e1e8b30dcf3c2df2713e0d9f42ac44a"
  fn: saleSigner()
  says: the code has a saleSigner() getter (selector from the sweep's decoded dispatch table)
  for: [what]
- id: set-signer
  selector: "0xf3f0940e6e1e8b30dcf3c2df2713e0d9f42ac44a"
  fn: setSaleSigner(address)
  says: the code has a function that sets the sale signer
  for: [evidence-2, notes]
- id: signer
  call: "0xf3f0940e6e1e8b30dcf3c2df2713e0d9f42ac44a"
  fn: saleSigner()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: the stored sale signer is unset at the block
  for: [what, evidence-2, justification]
- id: owner
  call: "0xf3f0940e6e1e8b30dcf3c2df2713e0d9f42ac44a"
  fn: owner()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: the owner is unset at the block
  for: [justification, notes]
- id: pending-owner
  call: "0xf3f0940e6e1e8b30dcf3c2df2713e0d9f42ac44a"
  fn: pendingOwner()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: no ownership transfer is pending
  for: [notes]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L4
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

This unverified sale router recovers a signature with ECDSA and compares it with a stored sale signer. The signer
and the owner are unset at the block, so the signed path is closed today; if a signer is ever set, its holder must
rotate it before migrating.

## Evidence

- The [code](https://etherscan.io/address/0xf3f0940e6e1e8b30dcf3c2df2713e0d9f42ac44a#code) calls the ecrecover
  precompile through a shared helper and has `saleSigner()` and `setSaleSigner(address)`.
- `saleSigner()` and `owner()` return the zero address at block 26,590,000: the signed path is closed. ([the account](https://etherscan.io/address/0xf3f0940e6e1e8b30dcf3c2df2713e0d9f42ac44a))

## Reviewer notes

### Mechanism

The dispatch table decodes to `retired(address)`, `unpause()`, `setOperator(address,bool)`, `setSaleSigner(address)`,
`endpoint()`, `isOperator(address)`, `localEid()`, `acceptOwnership()`, `saleSigner()`, `owner()`, `moduleFor(bytes4)`,
`disableRoute(bytes32)`, `pendingOwner()`, `getRoute(bytes32)` and `helpers()`, plus nine selectors no signature
database names. One shared helper recovers with the ecrecover precompile (byte pattern 60015af4) and is reached from
five call sites; the sweep's rule saw a comparison against a value read from storage (its eq_storage guess). The
signer and owner live in OpenZeppelin-style namespaced storage slots (immutable slot constants ending in 0x…0800 and
0x…0814); both read zero.

### Checks

- eth_getCode at block 26,590,000: 13,905 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xf3f0940e6e1e8b30dcf3c2df2713e0d9f42ac44a: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- saleSigner(), owner() and pendingOwner() each read the zero address at block 26,590,000, re-read by block hash and at
  the neighbouring blocks 26,589,998 and 26,590,002: the same
- deployment transaction 0x57a6e5cc1a7955d5dbffb06a362e6b02ccde9ce4c4a2e2f177097c0f28877ecf (block 26,589,855): direct
  creation with no constructor arguments, solc 0.8.30
- storage slots 0 to 3 at block 26,590,000: all zero

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode (task #536, rows 401 to 500).
- 2026-12-11: second reading from source and bytecode (task #1637).

### Questions

- Which address in use runs this code (#1565)? Its owner, pending owner and sale signer are zero, and no known function sets the owner, so at this address the signed path cannot open unless an unnamed selector does.
