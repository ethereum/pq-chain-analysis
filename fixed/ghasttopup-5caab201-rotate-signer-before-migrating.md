---
id: ghasttopup-5caab201-rotate-signer-before-migrating
format: 2
title: Top-up contract's refund vouchers stop verifying if its KMS signer takes code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner Safe re-keys the signer without a migration.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x5caab201e547008e9e4089903cccc5e7bfee5015"
  name: GhastTopup
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5caab201e547008e9e4089903cccc5e7bfee5015#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x13df4d6c898edfb3053b428539e7972885991870"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new signer with setSigner before the KMS key's account moves to code.
evidence_level: source
checks:
- id: name
  source: "0x5caab201e547008e9e4089903cccc5e7bfee5015"
  file: GhastTopup.sol
  line: 19
  has: contract GhastTopup is Ownable2Step, Pausable, ReentrancyGuard, EIP712
  says: the verified contract names itself GhastTopup
  for: [name]
- id: recover
  source: "0x5caab201e547008e9e4089903cccc5e7bfee5015"
  file: GhastTopup.sol
  line: 253
  has: ECDSA.recover(refundDigest(v), sig) != signer
  says: a refund voucher must recover to the stored KMS signer, within a window and with single-use refund ids
  for: [what, evidence-1]
- id: rekey
  source: "0x5caab201e547008e9e4089903cccc5e7bfee5015"
  file: GhastTopup.sol
  lines: [146, 149]
  has: signer = newSigner
  says: the owner alone replaces the signer, and address(0) disables all refunds at once
  for: [action, justification]
- id: signer
  call: "0x5caab201e547008e9e4089903cccc5e7bfee5015"
  fn: signer()(address)
  is: "0x7f758a2bfe40e9e052f6cfcba66fc17f3edcbe07"
  says: the stored refund signer at the block
  for: [what, evidence-2]
- id: signer-code
  code: "0x7f758a2bfe40e9e052f6cfcba66fc17f3edcbe07"
  is: empty
  says: the signer's account is a plain key today, so it still signs
  for: [justification]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L443
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: unpausable
  source: "0x5caab201e547008e9e4089903cccc5e7bfee5015"
  file: GhastTopup.sol
  lines: [239, 241]
  has: not gated
  says: refunds are not stopped by pause; only a zero signer stops them
  for: [what, notes]
- id: owner-code
  code: "0x13df4d6c898edfb3053b428539e7972885991870"
  is: contract
  says: the owner is a contract account (a Safe proxy) that calls setSigner directly
  for: [justification, notes]
- id: matured
  source: "0x5caab201e547008e9e4089903cccc5e7bfee5015"
  file: GhastTopup.sol
  lines: [331, 342]
  has: (bool ok,) = treasury.call
  says: what leaves outside a refund is only unlocked balance, paid to the treasury
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: refund requires ECDSA.recover == signer (GhastTopup.sol:253) and is not pausable; setSigner is onlyOwner; signer plain key, owner a Safe contract"
  claims: "3f414d6270f0d57e607df5b0b1d434f65e2acd2a3bc1eb4aaf1918b41e0327cf"
related: []
---

## What happens

A verified top-up contract pays refunds to payers only against vouchers that must recover to the stored refund signer, a plain key. Refunds are open at the block. If that key's account takes real code, refunds stop until the owner sets a new signer; payments then mature to the treasury.

## Evidence

- The [verified code](https://etherscan.io/address/0x5caab201e547008e9e4089903cccc5e7bfee5015#code) reverts SignerDisabled with no signer and otherwise requires `ECDSA.recover(refundDigest(v), sig)` to equal it; only the owner's setSigner re-keys.
- `signer()` reads 0x7f758a2b…be07, a plain key, at block 26,590,000 ([the account](https://etherscan.io/address/0x5caab201e547008e9e4089903cccc5e7bfee5015)).

## Reviewer notes

### Mechanism

refund (lines 241-253) is open to anyone and not gated by pause: within the payment's refund window it requires a single-use voucher that recovers (OZ ECDSA 5.0) to the stored `signer`, then pays the payer back. setSigner (lines 146-149, onlyOwner) replaces it; renouncing ownership is disabled (lines 166-168). The signer has no direct refund function, and sweep and rescue send only unlocked balance to the treasury (lines 331-342), so nothing else refunds a payer.

### Checks

- signer, its code (empty), the owner's code (123 bytes, a Safe proxy) and refundWindow (1,382,400 s, 16 days) read at block 26,590,000.
- Sourcify exact match; value 0.00 ETH + 0 priced tokens = $0.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from verified source (task #536, rows 421 to 500).
- 2026-12-11: confirmed from verified source and reads at block 26,590,000 (task #1554).
