---
id: tunedorvault-a2259a3a-rotate-signer-before-migrating
format: 2
title: Deposit vault's signed vouchers stop if its signer takes code
status: confirmed
severity: INFORMATIONAL
justification: Voucher claims need the signer's ECDSA key, but the signer keeps direct credit calls, so nothing locks.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xa2259a3aa7e2da3ccf67234b76fd12963d47524d"
  name: TunedorVault
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa2259a3aa7e2da3ccf67234b76fd12963d47524d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb44c90db167a36df09892b53f144262010c3810c"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Rotate the signer key before its account takes code, or credit owed balances by direct calls.
evidence_level: source
checks:
- id: name
  source: "0xa2259a3aa7e2da3ccf67234b76fd12963d47524d"
  file: TunedorVault.sol
  line: 38
  has: contract TunedorVault
  says: the verified contract names itself TunedorVault
  for: [name]
- id: recover
  source: "0xa2259a3aa7e2da3ccf67234b76fd12963d47524d"
  file: TunedorVault.sol
  line: 236
  has: _recover(hashVoucher(msg.sender, deadline, entries), sig) == signer
  says: a voucher claim needs a signature over the caller, deadline and entries recovering to the stored signer
  for: [what, evidence-1]
- id: rekey
  source: "0xa2259a3aa7e2da3ccf67234b76fd12963d47524d"
  file: TunedorVault.sol
  lines: [89, 93]
  has: signer = newSigner
  says: the owner alone replaces the signer
  for: [action, justification]
- id: signer
  call: "0xa2259a3aa7e2da3ccf67234b76fd12963d47524d"
  fn: signer()(address)
  is: "0x9f341197d5abb17100417706e47deb7ee2e6165f"
  says: the stored signer at the block
  for: [what, evidence-2]
- id: signer-code
  code: "0x9f341197d5abb17100417706e47deb7ee2e6165f"
  is: empty
  says: the signer's account is a plain key today, so it still signs
  for: [justification]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L452
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: direct-credit
  source: "0xa2259a3aa7e2da3ccf67234b76fd12963d47524d"
  file: TunedorVault.sol
  lines: [162, 172]
  has: onlySigner whenNotPaused
  says: the signer moves pot balances to owed balances by direct calls, the same act a voucher does
  for: [what, evidence-1, justification, action]
- id: claim
  source: "0xa2259a3aa7e2da3ccf67234b76fd12963d47524d"
  file: TunedorVault.sol
  line: 200
  has: function claim() external
  says: anyone owed money claims it by a direct call
  for: [what, notes]
- id: open
  call: "0xa2259a3aa7e2da3ccf67234b76fd12963d47524d"
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for: [what, notes]
- id: owner-code
  code: "0xb44c90db167a36df09892b53f144262010c3810c"
  is: empty
  says: the owner is a plain key that calls setSigner directly
  for: [justification, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: claimWithVoucher recovers to signer (TunedorVault.sol:236) while credit/creditMany/refund (162-172) do the same moves by the signer's direct call: PQ-19"
  claims: "8591a3079d1d332c54f4b39817468c16ad595b222fd3849497183c2ce4ce5b73"
related: []
---

## What happens

A verified deposit-pot vault pays users through vouchers signed by its backend signer, a plain key. If that key's account takes real code, voucher claims stop, but the signer can still credit balances by direct calls, which users then claim. Nothing is locked.

## Evidence

- The [verified code](https://etherscan.io/address/0xa2259a3aa7e2da3ccf67234b76fd12963d47524d#code) reverts "bad voucher" unless the recovered signer is the stored `signer`, whose credit, creditMany and refund calls do the same moves.
- `signer()` reads 0x9f341197…165f, a plain key, at block 26,590,000 ([the account](https://etherscan.io/address/0xa2259a3aa7e2da3ccf67234b76fd12963d47524d)).

## Reviewer notes

### Mechanism

claimWithVoucher (lines 232-250) checks a voucher over the caller, deadline and pot entries that recovers to the stored `signer`, moves each entry from a pot to the caller's owed balance and pays it out. credit, creditMany and refund (lines 162-172, onlySigner) make the same pot-to-owed moves when the signer calls them, and claim (line 200) pays any owed balance; the contract's header calls these the signer's fallback path. A signer with real code keeps those direct calls and loses only the one-transaction voucher flow. setSigner (lines 89-93, owner) re-keys.

### Checks

- signer and its code (empty), paused (false), claimsPaused (false) and the owner's code (empty) read at block 26,590,000.
- Sourcify exact match; value 0.00 ETH + 0 priced tokens = $0.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from verified source (task #536, rows 421 to 500).
- 2026-12-11: PQ-17 to PQ-19: the signer moves pot balances by direct calls too (credit, creditMany, refund); confirmed from verified source and reads at block 26,590,000 (task #1554).
