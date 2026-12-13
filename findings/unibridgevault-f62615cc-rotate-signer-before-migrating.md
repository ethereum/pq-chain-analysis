---
id: unibridgevault-f62615cc-rotate-signer-before-migrating
format: 2
title: "Bridged withdrawals stop if the approver's account takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the approver's account takes real code; the owner can rotate the approver."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf62615ccf1069bf31d9790b9a90432c9378b5b68"
  name: "UniBridgeVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf62615ccf1069bf31d9790b9a90432c9378b5b68#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x9af0232d757ee335a692a5348a9570582bd14426"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Set a fresh approver with setApprover before the current signer's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0xf62615ccf1069bf31d9790b9a90432c9378b5b68"
  file: "project/contracts/Unibridgevault.sol"
  line: 66
  has: "require(ECDSA.recover(digest, signature) == approver, \"bad approval\");"
  says: "a withdrawal needs the stored approver's signature"
  for: [what, evidence-1]
- id: setter
  source: "0xf62615ccf1069bf31d9790b9a90432c9378b5b68"
  file: "project/contracts/Unibridgevault.sol"
  line: 73
  has: "function setApprover(address approver_) external onlyOwner {"
  says: "the owner rotates the approver"
  for: [justification, action]
- id: approver
  call: "0xf62615ccf1069bf31d9790b9a90432c9378b5b68"
  fn: "approver()(address)"
  is: "0x9af0232d757ee335a692a5348a9570582bd14426"
  says: "the approver is 0x9af0...4426"
  for: [evidence-2]
- id: approver-code
  code: "0x9af0232d757ee335a692a5348a9570582bd14426"
  is: "delegation"
  says: "the approver is an EIP-7702 delegation, which still recovers"
  for: [what]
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw requires ECDSA.recover == stored approver (Unibridgevault.sol:66); setApprover is onlyOwner (73); approver 0x9af0 is a 7702 delegation; no other signed-path replacement for users."
  claims: "d39548058952a79cfe08c9de3a0ee8df7644b266e4beae2b31c0bab0604368d7"
related: []
---

## What happens

This vault releases bridged USDC only with a withdrawal approval signed by its approver, recovered with ECDSA. The approver is an EIP-7702 account, which still recovers; if it takes real code instead, withdrawals stop until the owner sets another approver.

## Evidence

- [withdraw](https://etherscan.io/address/0xf62615ccf1069bf31d9790b9a90432c9378b5b68#code) recovers the approval digest and requires the stored approver.
- [setApprover](https://etherscan.io/address/0xf62615ccf1069bf31d9790b9a90432c9378b5b68#code) is the owner's.

## Reviewer notes

### Mechanism

withdraw (53-71) checks the pause flag, builds the EIP-712 digest over recipient, amount, ref and deadline, and requires ECDSA.recover(digest, signature) == approver (66) before releasing the tokens. setApprover (73) is onlyOwner. The approver is an EIP-7702 delegated account at the block (0xef0100...), which EIP-8151 still recovers; an account with real code would not.

### Checks

- Header facts at block 26,590,000; row 27 of the post-snapshot rows (#465, task #1436).
- The approver is an EIP-7702 account (code 0xef0100..., nonce 14); the vault holds nothing.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #1436, rows 501-600).
