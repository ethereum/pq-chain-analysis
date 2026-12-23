---
id: unibridgevault-abd636b0-rotate-signer-before-migrating
format: 2
title: UniBridgeVault's signed payouts stop if its approver takes code
status: confirmed
severity: INFORMATIONAL
justification: The approver's key also owns the vault and pays users directly with withdrawFor, so a migration locks nothing.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xabd636b03fc1f8e14f44366886512a34d81d94b8"
  name: "UniBridgeVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xabd636b03fc1f8e14f44366886512a34d81d94b8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x9af0232d757ee335a692a5348a9570582bd14426"
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Rotate the approver before its account takes code, or pay withdrawals with withdrawFor.
evidence_level: source
checks:
- id: recover
  source: "0xabd636b03fc1f8e14f44366886512a34d81d94b8"
  file: project/contracts/Unibridgevault.sol
  line: 103
  has: "ECDSA.recover(digest, signature) == approver"
  says: every withdrawal is recovered with ECDSA and must match the stored approver
  for: [what, evidence-1, justification]
- id: approver
  call: "0xabd636b03fc1f8e14f44366886512a34d81d94b8"
  fn: approver()(address)
  is: "0x9af0232d757ee335a692a5348a9570582bd14426"
  says: the stored approver at the block
  for: [what, evidence-1]
- id: approver-code
  code: "0x9af0232d757ee335a692a5348a9570582bd14426"
  is: delegation
  says: the approver's account is an EIP-7702 delegation, which still recovers under EIP-8151
  for: [what, justification]
- id: owner
  call: "0xabd636b03fc1f8e14f44366886512a34d81d94b8"
  fn: owner()(address)
  is: "0x9af0232d757ee335a692a5348a9570582bd14426"
  says: the approver is also the owner, so the key that signs payouts can also pay directly
  for: [what, justification, notes]
- id: live
  call: "0xabd636b03fc1f8e14f44366886512a34d81d94b8"
  fn: paused()(bool)
  is: false
  says: the vault is not paused, so the signed path is open
  for: [what, notes]
  for: [what]
- id: rotate
  source: "0xabd636b03fc1f8e14f44366886512a34d81d94b8"
  file: project/contracts/Unibridgevault.sol
  line: 162
  has: "function setApprover(address approver_) external onlyOwner"
  says: the owner replaces the approver at once
  for: [action, justification]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L9
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: direct-pay
  source: "0xabd636b03fc1f8e14f44366886512a34d81d94b8"
  file: project/contracts/Unibridgevault.sol
  lines: [129, 131]
  has: function withdrawFor(address token, address user, uint256 amount) external onlyOwner nonReentrant
  says: the owner pays a listed token to a user by a direct call, the same payout a signed withdrawal makes
  for: [what, evidence-2, justification, action]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a262bb-b3d0-77d0-994e-34ffee468924, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw requires recover == approver (line 103); approver == owner, whose withdrawFor (129-131) pays a user directly: PQ-19, nothing locked"
  claims: "ccc9d0fc605ab278dd7137c444a293faa466afd0fd62a3aa128d809700fc80f0"
related: []
---

## What happens

This custodial bridge vault pays deposits out against a signature from its stored approver. The approver is also the owner, which can pay users directly with withdrawFor. If that account takes real code, signed payouts stop, but the owner's direct payouts and rotation keep working.

## Evidence

- The [verified source](https://etherscan.io/address/0xabd636b03fc1f8e14f44366886512a34d81d94b8#code) recovers each withdrawal with ECDSA and requires the stored `approver`.
- `approver()` and `owner()` are the same account at the block, whose owner-only [`withdrawFor`](https://etherscan.io/address/0xabd636b03fc1f8e14f44366886512a34d81d94b8#code) pays a user directly.

## Reviewer notes

### Mechanism

`withdraw` (lines 81-108) requires not paused, a listed token, the deadline, the amount range and an unused `ref`, then `ECDSA.recover(digest, signature) == approver`, and transfers to the recipient. `withdrawFor` (lines 129-141, onlyOwner) transfers a listed token to a user directly, and `setApprover` (line 162) re-keys. At the block the approver and the owner are one EIP-7702-delegated account, so the key that signs payouts can make the same payout by a direct call; an owner with real code still calls. The signed path is the relayed shortcut a migrated approver loses.

### Checks

- eth_getCode at block 26,590,000: 7,193 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0x9af0232d757ee335a692a5348a9570582bd14426
- Sourcify/Blockscout for 0xabd636b03fc1f8e14f44366886512a34d81d94b8: verified, name UniBridgeVault
- value at block 26,590,000: 0.00 ETH + 1 priced token = $1
- approver() and owner() at block 26,590,000: the same 0x9af0232d…; its code is the 23-byte EIP-7702 designator
  0xef0100… for delegate 0x000000005c84f8fd50b21cac312528a64437030e
- paused() at block 26,590,000: false

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from verified source (task #536, rows 401 to 500).
- 2026-12-11: second reading from source and bytecode (task #1637).
