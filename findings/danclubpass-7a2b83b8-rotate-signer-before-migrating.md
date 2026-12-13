---
id: danclubpass-7a2b83b8-rotate-signer-before-migrating
format: 2
title: "Pass claims stop if the owner's signing account takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; ownership can move to a fresh key."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x7a2b83b8643a2532f1a8d8881e00c1f0e0dd9d06"
  name: "DanClubPass"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7a2b83b8643a2532f1a8d8881e00c1f0e0dd9d06#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa82946f44af434298b12927250d8bccd71823b6c"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Transfer ownership to a fresh key before the owner's account takes real code; that key signs the vouchers."
evidence_level: source
checks:
- id: recover
  source: "0x7a2b83b8643a2532f1a8d8881e00c1f0e0dd9d06"
  file: "DanClubPass.sol"
  line: 497
  has: "if (signer == address(0) || signer != owner) revert InvalidSignature();"
  says: "a claim voucher must recover to the owner"
  for: [what, evidence-1]
- id: setter
  source: "0x7a2b83b8643a2532f1a8d8881e00c1f0e0dd9d06"
  file: "DanClubPass.sol"
  line: 177
  has: "function transferOwnership(address newOwner) external onlyOwner {"
  says: "the owner hands the role to a new key"
  for: [justification, action]
- id: owner
  call: "0x7a2b83b8643a2532f1a8d8881e00c1f0e0dd9d06"
  fn: "owner()(address)"
  is: "0xa82946f44af434298b12927250d8bccd71823b6c"
  says: "the owner is 0xa829...3b6c"
  for: [evidence-2]
- id: owner-code
  code: "0xa82946f44af434298b12927250d8bccd71823b6c"
  is: "empty"
  says: "the owner is a plain key"
  for: [justification]
sources:
- who: "skylenet:T-01a261d8-c4b5-75e2-b49c-bb2352083599 (DeepSeek)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimWithVoucher requires signer == owner (DanClubPass.sol:497) via ecrecover; transferOwnership/acceptOwnership (177-195) rotates it; owner is a plain key at the block."
  claims: "9bdba69bf8d352e8e5812113f3caff62d8d7c276e461956738b1e022d426a4c8"
related: []
---

## What happens

This membership pass mints against claim vouchers signed by its owner's key, recovered with ecrecover. If the owner's account takes real code, voucher claims stop until ownership moves to a fresh key.

## Evidence

- [claimWithVoucher](https://etherscan.io/address/0x7a2b83b8643a2532f1a8d8881e00c1f0e0dd9d06#code) requires the recovered signer to be the owner.
- [transferOwnership](https://etherscan.io/address/0x7a2b83b8643a2532f1a8d8881e00c1f0e0dd9d06#code) starts a two-step handover to a new key.

## Reviewer notes

### Mechanism

claimWithVoucher (around 481-502) builds the EIP-712 digest over recipient, nonce, deadline and the owner epoch, recovers it with _recoverSigner (934-947) and requires signer == owner (497). Ownership moves in two steps: transferOwnership (177-180) sets pendingOwner. Under EIP-8151 a signer whose account has real code is not recovered.

### Checks

- Header facts at block 26,590,000; row 73 of the post-snapshot rows (#465, task #1436).
- The owner is a plain key with nonce 612; the contract holds nothing.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #1436, rows 501-600).
