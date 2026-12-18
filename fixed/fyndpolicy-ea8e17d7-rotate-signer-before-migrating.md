---
id: fyndpolicy-ea8e17d7-rotate-signer-before-migrating
format: 2
title: "FyndPolicy grants stop until the controller signing key rotates"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if the controller's account takes real code; the owner can set another."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xea8e17d7709143ebcb08158fe3a70c755c23c778"
  name: "FyndPolicy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xea8e17d7709143ebcb08158fe3a70c755c23c778#code
  proxy_of:
  copies: 1
  family: "0x31415895c4be5b49fc00292e251bfc7e1cfcc5fc5b40ab56efbc90d3e91624c5"
  upgradeable: "no"
  admin: "0xb101b2b0aa02b7167d238b98dc1b0b0404a760e8"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Rotate the controller key with set_controller before the controller's account takes real code."
evidence_level: "source"
checks:
- id: grant-recover
  source: "0xea8e17d7709143ebcb08158fe3a70c755c23c778"
  file: contracts/policies/FyndPolicy.vy
  line: 184
  has: "assert ecdsa._recover_sig(digest, signature) == self.controller, \"signature\""
  says: a grant must recover to the stored controller over its EIP-712 digest
  for: [what, evidence-1]
- id: ecdsa-only
  source: "0xea8e17d7709143ebcb08158fe3a70c755c23c778"
  file: .venv/lib/python3.12/site-packages/snekmate/utils/ecdsa.vy
  line: 134
  has: "signer: address = ecrecover(hash, v, r, s)"
  says: the library recovers the signer with the ecrecover precompile
  for: [what, evidence-1]
- id: no-1271
  bytecode: "0xea8e17d7709143ebcb08158fe3a70c755c23c778"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [what, evidence-1]
- id: no-1271-legacy
  bytecode: "0xea8e17d7709143ebcb08158fe3a70c755c23c778"
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for: [what, evidence-1]
- id: controller-set
  source: "0xea8e17d7709143ebcb08158fe3a70c755c23c778"
  file: contracts/policies/FyndPolicy.vy
  lines: [291, 294]
  has: "def set_controller(controller: address):"
  says: the owner replaces the controller, which is Fynd's signing key
  for: [what, justification, action, evidence-1, evidence-2]
- id: owner
  call: "0xea8e17d7709143ebcb08158fe3a70c755c23c778"
  fn: owner()(address)
  is: "0xb101b2b0aa02b7167d238b98dc1b0b0404a760e8"
  says: the owner that can rotate the controller is set
  for: [justification, action]
- id: owner-active
  nonce: "0xb101b2b0aa02b7167d238b98dc1b0b0404a760e8"
  min: 1
  says: the owner has sent transactions
  for: [justification, action]
- id: renounce-exported
  source: "0xea8e17d7709143ebcb08158fe3a70c755c23c778"
  file: contracts/policies/FyndPolicy.vy
  line: 44
  has: "ownable.renounce_ownership,"
  says: the owner can renounce ownership, which would end rotation
  for: [notes]
- id: controller
  call: "0xea8e17d7709143ebcb08158fe3a70c755c23c778"
  fn: controller()(address)
  is: "0x4f2826f91f74c315aac59eb091c4178f913d0312"
  says: the stored controller key
  for: [notes]
- id: controller-code
  code: "0x4f2826f91f74c315aac59eb091c4178f913d0312"
  is: empty
  says: the controller has no code at the block
  for: [notes]
- id: controller-nonce
  nonce: "0x4f2826f91f74c315aac59eb091c4178f913d0312"
  is: 0
  says: the controller has never sent a transaction
  for: [notes]
- id: not-killed
  call: "0xea8e17d7709143ebcb08158fe3a70c755c23c778"
  fn: is_killed()(bool)
  is: false
  says: "guard: the policy is not killed, so submit_grant can arm a grant"
  for: [what]
- id: router
  call: "0xea8e17d7709143ebcb08158fe3a70c755c23c778"
  fn: router()(address)
  is: "0xe41c726421007e133a59365432fe886a73b45126"
  says: "guard: submit_grant's only caller, Fynd's router, is set"
  for: [notes]
- id: router-code
  code: "0xe41c726421007e133a59365432fe886a73b45126"
  is: contract
  says: the router is a contract
  for: [notes]
- id: own-fee
  source: "0xea8e17d7709143ebcb08158fe3a70c755c23c778"
  file: contracts/policies/FyndPolicy.vy
  lines: [226, 234]
  has: "so the pool charges its own fee."
  says: with no armed grant the policy returns 0, so the pool charges its own fee
  for: [what]
- id: twocrypto
  source: "0xea8e17d7709143ebcb08158fe3a70c755c23c778"
  file: contracts/policies/FyndPolicy.vy
  lines: [5, 7]
  has: "Twocrypto policy for Fynd-routed swaps."
  says: the contract is the fee policy of a Twocrypto pool for swaps Fynd routes
  for: [what]
- id: pool
  call: "0xea8e17d7709143ebcb08158fe3a70c755c23c778"
  fn: POOL()(address)
  is: "0x30059cf667721b6738938c7afdafe097511efeba"
  says: the pool named at deployment, the only caller of update_pool_state
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-47ed-75c4-8250-1a50dd6b1c07"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submit_grant (FyndPolicy.vy:184) requires snekmate ecrecover == stored controller, no 1271; owner-only set_controller (291-294) rotates; owner nonce 380; not killed"
  claims: "754bd57d15cce44ffb5e0321412d33dba8d440c60f9a3ffa2a1fad4d35768503"
related: []
---

## What happens

This Vyper fee policy of a Twocrypto pool gives a Fynd-routed swap its granted fee only against a grant signed by the stored controller key. A controller whose account takes real code is no longer recovered, so grants stop until the owner sets another controller; swaps then pay the pool's own fee.

## Evidence

- [submit_grant](https://etherscan.io/address/0xea8e17d7709143ebcb08158fe3a70c755c23c778#code) requires the stored controller's ECDSA signature over the grant; the code never asks the controller's account.
- [set_controller](https://etherscan.io/address/0xea8e17d7709143ebcb08158fe3a70c755c23c778#code) lets the owner replace Fynd's signing key.

## Reviewer notes

### Mechanism

submit_grant is router-only, refuses while the policy is killed, checks the taker, deadline window, coin and nonce, hashes the EIP-712 GRANT_TYPEHASH digest and requires snekmate's ecdsa._recover_sig (ecrecover only) to return the stored controller; the armed grant then sets the fee of one swap in its direction and input range (get_fee), and every other operation pays the pool's own fee. set_controller (ownable._check_owner) writes the controller the next grant must recover. Under EIP-8151 a controller whose account has real code is not recovered, so submit_grant reverts "signature" until rotation; an EIP-7702 delegation still recovers. Rotation lasts only while the owner keeps ownership: renounce_ownership is exported, and after it nobody could replace the controller.

### Checks

- Header facts at block 26,590,000; row 334 of the post-snapshot rows (#465 scan, #527 file, task #535), family `0x31415895`, 1 address of the sweep runs this code.
- Read at the block: controller() is an account with no code and nonce 0 (never sent a transaction, presumed live); owner() is an account with nonce 380; is_killed() is false and router() is a contract, so the signed path is live; POOL() is 0x30059cf667721b6738938c7afdafe097511efeba.
- Ruled out: an ERC-1271 path (neither isValidSignature selector is in the code); a direct twin (no function arms a grant without the controller's signature); an upgrade or other write of the controller (no proxy, no delegatecall in the runtime code, controller written only by _set_controller).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): What happens now names the Twocrypto pool and what a stalled grant costs (the pool's own fee); action now starts with a verb; split the evidence bullet; noted that renounce_ownership is exported; added checks for ECDSA-only recovery, ERC-1271 absence, the controller, the owner, the kill flag and the router.
