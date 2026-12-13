---
id: liquidlanelifiexecutor-fabc35a6-rotate-signer-before-migrating
format: 2
title: LiFi executor's 1271 answers are closed while its authorized callers are unset
status: candidate
severity: INFORMATIONAL
justification: The owner and the authorized callers are unset at the block, so no signature verifies and nothing breaks by migration.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xfabc35a69ef05b5a9233df1fc7dbfaa02c4cf2ff"
  name: LiquidLaneLifiExecutor
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfabc35a69ef05b5a9233df1fc7dbfaa02c4cf2ff#code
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
action: Initialize with authorized callers whose accounts stay plain keys, or re-key with setCallers before any caller migrates.
evidence_level: source
checks:
- id: name
  source: "0xfabc35a69ef05b5a9233df1fc7dbfaa02c4cf2ff"
  file: LiquidLaneLifiExecutor.sol
  line: 25
  has: contract LiquidLaneLifiExecutor is Initializable, OwnableUpgradeable, EIP712Upgradeable, ILiquidLaneLifiExecutor
  says: the verified contract names itself LiquidLaneLifiExecutor
  for: [name]
- id: recover
  source: "0xfabc35a69ef05b5a9233df1fc7dbfaa02c4cf2ff"
  file: LiquidLaneLifiExecutor.sol
  lines: [164, 170]
  has: isValidSignatureNowCalldata(callers[i], digest, signature)
  says: the contract's ERC-1271 answer accepts only signatures of the stored authorized callers, bound to this proxy
  for: [what, evidence-1]
- id: rekey
  source: "0xfabc35a69ef05b5a9233df1fc7dbfaa02c4cf2ff"
  file: LiquidLaneLifiExecutor.sol
  line: 149
  has: function setCallers(address[] calldata newCallers) external onlyOwner
  says: the owner alone sets the authorized caller list
  for: [action, justification]
- id: owner
  call: "0xfabc35a69ef05b5a9233df1fc7dbfaa02c4cf2ff"
  fn: owner()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: the owner is unset at the block, so initialize has not run and the caller list is empty
  for: [what, evidence-2, justification]
- id: upgrade
  source: "0xfabc35a69ef05b5a9233df1fc7dbfaa02c4cf2ff"
  file: LiquidLaneLifiExecutor.sol
  line: 25
  has: Initializable, OwnableUpgradeable, EIP712Upgradeable
  says: the contract is an upgradeable-initializable implementation whose initialize enables its upgrade path
  for: [upgradeable]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L489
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

A verified LiFi executor for the LiquidLane settlement flow answers ERC-1271 checks by trying the signature against each stored authorized caller with OZ SignatureChecker.

## Evidence

- The [verified code](https://etherscan.io/address/0xfabc35a69ef05b5a9233df1fc7dbfaa02c4cf2ff#code) walks the caller list with `isValidSignatureNowCalldata(callers[i], …)` and answers the 1271 magic on a hit; only the owner's setCallers re-keys.
- `owner()` reads the zero address at block 26,590,000 ([the account](https://etherscan.io/address/0xfabc35a69ef05b5a9233df1fc7dbfaa02c4cf2ff)).

## Reviewer notes

### Mechanism

LiquidLaneLifiExecutor (OZ Initializable + UUPS-shaped) executes the LiquidLane intent flow's fills on behalf of a proxy: its isValidSignature binds the digest to this address and accepts only the stored authorized callers (the sweep's eq_storage via OZ SignatureChecker). The callers act as the executor's signing identities toward the settlement contracts. At the block the deployment is uninitialized (owner zero, EIP-1967 slot empty). Under EIP-8151 a caller's account with real code fails the ECDSA half; the owner re-keys with setCallers, and the contract itself upgrades.

### Checks

- Sourcify full match; the EIP-1967 slot reads zero at the block
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from verified source (task #536, rows 421 to 500).

### Questions

- Who will initialize the executor (owner and callers), and which settlement contract will rely on its 1271 answers.
