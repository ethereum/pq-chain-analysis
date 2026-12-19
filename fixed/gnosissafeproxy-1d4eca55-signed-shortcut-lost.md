---
id: gnosissafeproxy-1d4eca55-signed-shortcut-lost
format: 2
title: Safe owners lose their ECDSA path when their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: An owner with real code loses only its ECDSA signature; it can still approve on-chain.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x1d4eca55db4487fd9d7c10c4c2ae4ae83c426dad"
  name: "GnosisSafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1d4eca55db4487fd9d7c10c4c2ae4ae83c426dad#code
  proxy_of: "0xad37470f6a759ad8192ac4308de78413fbcd96c5"
  copies: 2
  family: "0x1ac0927f020d29d5080918a15b53f3b63cc412cc42d4225bb6d3554b2dda95e0"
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
action: Swap an owner out with swapOwner, or have it approve on-chain, before that owner's account moves to code.
evidence_level: source
checks:
- id: singleton
  storage: "0x1d4eca55db4487fd9d7c10c4c2ae4ae83c426dad"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000ad37470f6a759ad8192ac4308de78413fbcd96c5"
  says: slot 0 holds the Safe L2 singleton the proxy serves
  for: [proxy_of, what]
- id: ecrecover-branches
  source: "0xad37470f6a759ad8192ac4308de78413fbcd96c5"
  file: lib/safe-smart-account/contracts/Safe.sol
  lines: [325, 329]
  has: currentOwner = ecrecover
  says: checkSignatures recovers owner signatures with ecrecover in its eth_sign and default branches
  for: [what, evidence-1, justification]
- id: erc1271-branch
  source: "0xad37470f6a759ad8192ac4308de78413fbcd96c5"
  file: lib/safe-smart-account/contracts/Safe.sol
  lines: [315, 315]
  has: isValidSignature
  says: the v=0 branch asks the owner's contract through ERC-1271, so migrated code that answers it keeps signing
  for: [what, justification]
- id: approve-hash
  source: "0xad37470f6a759ad8192ac4308de78413fbcd96c5"
  file: lib/safe-smart-account/contracts/Safe.sol
  lines: [316, 321]
  has: approvedHashes
  says: the v=1 branch counts an on-chain approval, kept by approveHash
  for: [what, justification, action]
- id: swap-owner
  source: "0xad37470f6a759ad8192ac4308de78413fbcd96c5"
  file: lib/safe-smart-account/contracts/base/OwnerManager.sol
  lines: [99, 99]
  has: function swapOwner
  says: swapOwner replaces an owner, authorized to the Safe itself
  for: [action, evidence-2]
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
  note: "tools/verify_card.py, another model, from --prepare: what holds: checkSignatures recovers owners with ecrecover (ecrecover-branches) but also takes on-chain approvals (approve-hash) and ERC-1271 (erc1271-branch); swapOwner can replace an owner (swap-owner)"
  claims: "81075be44c6e031d4dc5ebbacb6fec75de51d06dc2f39189df5e15dad23720f0"
related: []
---

## What happens

This Safe proxy runs the Safe L2 singleton 0xad37470f6a759ad8192ac4308de78413fbcd96c5. Owners approve by ECDSA signature, on-chain approval or the contract-signature branch. An owner whose account takes real code no longer counts by ECDSA; it keeps approveHash and signs if its code answers ERC-1271.

## Evidence

- [checkSignatures](https://etherscan.io/address/0xad37470f6a759ad8192ac4308de78413fbcd96c5#code) recovers ECDSA owner signatures with ecrecover; it also takes on-chain approvals (v=1) and ERC-1271 (v=0).
- [swapOwner](https://etherscan.io/address/0xad37470f6a759ad8192ac4308de78413fbcd96c5#code) replaces an owner through a call the Safe itself authorizes.

## Reviewer notes

### Mechanism

The address is a Safe-style proxy whose slot 0 holds the Safe L2 singleton 0xad37470f6a759ad8192ac4308de78413fbcd96c5 (the same code family as the filed gnosissafe cards). checkSignatures (Safe.sol 257-333) reads the owners' 65-byte entries: v=0 asks the owner's contract through ERC-1271 (line 315), v=1 counts an on-chain approval kept by approveHash (316-321, 342), and any other v recovers with ecrecover (325, 329); every recovered address must be a stored owner (331). Under EIP-8151 an owner whose account has real code stops recovering in the ecrecover branches, so its off-chain ECDSA signature stops counting; approveHash keeps a direct path, and code that answers ERC-1271 keeps signing. Same shape as the confirmed gnosissafe-0a4fd9eb-signed-shortcut-lost card.

### Checks

- Header facts: the family counts 2 addresses running this implementation at block 26,590,000; this one is the first row in file order and holds nothing.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
