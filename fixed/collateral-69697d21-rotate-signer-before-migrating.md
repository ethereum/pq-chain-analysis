---
id: collateral-69697d21-rotate-signer-before-migrating
format: 2
title: Collateral's admin changes stop if its only admin's account takes code
status: confirmed
severity: INFORMATIONAL
justification: Team changes need the single admin's signature; the admin can add another key first, and assets move without it.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x69697d217bfdc930950d45637256574c206a08b7"
  name: "Collateral"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x69697d217bfdc930950d45637256574c206a08b7#code
  proxy_of: "0x7781cad37bd00c3004cc44ae709229662723b467"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x21ebc2f23a91fd7eb8406cdce2fd653de280b5fc"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Add a second admin or transfer the team before the admin's account takes code without an ERC-1271 answer.
evidence_level: source
checks:
- id: checker
  source: "0x7781cad37bd00c3004cc44ae709229662723b467"
  file: Collateral.sol
  line: 598
  has: bool ok = SignatureChecker.isValidSignatureNow(
  says: every admin signature is checked against the stored admins with OpenZeppelin's SignatureChecker
  for: [what, evidence-1]
- id: ecdsa-first
  source: "0x7781cad37bd00c3004cc44ae709229662723b467"
  file: SignatureChecker.sol
  lines: [27, 28]
  has: (error == ECDSA.RecoverError.NoError && recovered == signer) ||
  says: the bundled 4.9 SignatureChecker tries ECDSA first and asks the admin through ERC-1271 only after that fails
  for: [what, justification, notes]
- id: team
  source: "0x7781cad37bd00c3004cc44ae709229662723b467"
  file: Collateral.sol
  line: 442
  has: function transferTeam(
  says: transferTeam, addAdmin, removeAdmin and updateAdminThreshold all need admin signatures
  for: [what, action]
- id: withdraw-direct
  source: "0x7781cad37bd00c3004cc44ae709229662723b467"
  file: Collateral.sol
  line: 375
  has: function withdrawERC20Asset(
  says: the coordinator withdraws assets directly, without admin signatures
  for: [justification, notes]
- id: admin0
  call: "0x69697d217bfdc930950d45637256574c206a08b7"
  fn: admins(uint256)(address)
  args: ["0"]
  is: "0x5a8ae4e0d02619f5414d49209af5ea516b04a511"
  says: the first admin at the block
  for: [what, evidence-2]
- id: one-admin
  call: "0x69697d217bfdc930950d45637256574c206a08b7"
  fn: admins(uint256)(address)
  args: ["1"]
  reverts: true
  says: there is no second admin
  for: [what, evidence-2, justification]
- id: threshold
  call: "0x69697d217bfdc930950d45637256574c206a08b7"
  fn: adminThreshold()(uint8)
  is: "1"
  says: one admin signature is enough
  for: [notes]
- id: admin-code
  code: "0x5a8ae4e0d02619f5414d49209af5ea516b04a511"
  is: delegation
  says: the admin is an EIP-7702-delegated account, which still recovers under EIP-8151
  for: [justification, notes]
- id: factory
  call: "0x69697d217bfdc930950d45637256574c206a08b7"
  fn: factory()(address)
  is: "0xd767483a943b2bd140bae282dac783a37cf80e76"
  says: the factory whose coordinator may withdraw
  for: [notes]
- id: coordinator
  call: "0xd767483a943b2bd140bae282dac783a37cf80e76"
  fn: coordinator()(address)
  is: "0x5a8ae4e0d02619f5414d49209af5ea516b04a511"
  says: the factory's coordinator is the same account as the admin
  for: [notes, justification]
- id: beacon-owner
  code: "0x21ebc2f23a91fd7eb8406cdce2fd653de280b5fc"
  is: empty
  says: the beacon's owner, who can upgrade the implementation, is a plain key
  for: [notes]
- id: beacon-slot
  storage: "0x69697d217bfdc930950d45637256574c206a08b7"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: "0x000000000000000000000000054c45861f9fc92ca47bcdd40b7d0af9395d44a9"
  says: the proxy's beacon slot points at beacon 0x054c4586
  for: [notes]
- id: beacon-impl
  call: "0x054c45861f9fc92ca47bcdd40b7d0af9395d44a9"
  fn: implementation()(address)
  is: "0x7781cad37bd00c3004cc44ae709229662723b467"
  says: the beacon's implementation is the Collateral code this card cites
  for: [notes]
- id: beacon-owner-live
  call: "0x054c45861f9fc92ca47bcdd40b7d0af9395d44a9"
  fn: owner()(address)
  is: "0x21ebc2f23a91fd7eb8406cdce2fd653de280b5fc"
  says: the beacon's owner() at the block, the account that can upgrade the implementation
  for: [notes]
- id: usdt-balance
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0x69697d217bfdc930950d45637256574c206a08b7"]
  is: "0"
  says: the proxy's USDT balance at the block
  for: [notes]
- id: eth-balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x69697d217bfdc930950d45637256574c206a08b7"]
  is: "0"
  says: the proxy holds no ETH
  for: [notes]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L423
  says: the post-snapshot bytecode sweep found the implementation comparing an ecrecover result with a stored address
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
- who: "casparschwa:T-01a262bb-a804-7019-8993-34a5de3c62ed, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25fd0-9680, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-ran ok at block 26,590,000: one 7702 admin behind ECDSA-first checks, coordinator withdrawal bypass read, beacon wiring and zero balances confirmed"
  claims: "3706961e84085d9a39c5a6935292be9d2db6d15c2ff7998bcadffa91b936c53b"
related: []
---

## What happens

A collateral contract behind a beacon proxy changes its admin team only on admin signatures, checked with ECDSA first. It has one admin, an EIP-7702 account. If that account takes real code that does not answer ERC-1271, no admin change can pass. Withdrawals do not depend on it.

## Evidence

- The [verified code](https://etherscan.io/address/0x7781cad37bd00c3004cc44ae709229662723b467#code) checks admin signatures with OpenZeppelin 4.9's SignatureChecker, ECDSA before ERC-1271.
- The only admin is 0x5a8ae4e0…a511, an EIP-7702 account, with threshold 1, at block 26,590,000 ([the proxy](https://etherscan.io/address/0x69697d217bfdc930950d45637256574c206a08b7)).

## Reviewer notes

### Mechanism

The beacon proxy runs Collateral 0x7781cad3. _verifyAdminSignatures (line 555) checks each signature against every stored admin with SignatureChecker.isValidSignatureNow (line 598); the bundled 4.9 version accepts a matching ECDSA recovery first and calls the admin's isValidSignature only when that fails. transferTeam, addAdmin, removeAdmin and updateAdminThreshold need those signatures, and verifyWithdrawAdminSignatures (onlyCoordinator) checks them for withdrawals the coordinator asks about. withdrawERC20Asset and withdrawNativeAsset are gated only on the factory's coordinator, which is the same account as the admin. Under EIP-8151 an admin account with real code fails the ECDSA branch; only an ERC-1271 answer from its new code keeps it working.

### Checks

- One admin, threshold 1, an EIP-7702-delegated account, which still signs today. The coordinator is that same account, so assets move without signatures.
- Ruled out: a locked balance. The withdrawals the coordinator calls take no signature.
- The proxy's beacon slot points at beacon 0x054c4586; its implementation() is the Collateral code this card cites and its owner() is 0x21ebc2f2, a plain key (checked 2026-12-11).
- Holdings at block 26,590,000: 0 ETH and no priced tokens, $0. XATU shows one incoming token, USDT: 2 transfers totaling 45,505 USDT; the balance is 0 at the block (checked 2026-12-11).

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000, moved from the implementation entry collateral-7781cad3 (#1553).
- 2026-12-11: checked by parithosh:01a25fd0-9680 (GLM): beacon wiring re-read through the proxy's beacon slot, implementation and owner; holdings enumerated from transfers and read at the block — 0 ETH, 0 USDT.
- 2026-12-28: re-read for issue #6132: admin signature path re-confirmed (SignatureChecker, EIP-7702-delegated admin still recovers). Holds.
