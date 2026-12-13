---
id: zerodustshop-6bd47b01-rotate-signer-before-migrating
format: 2
title: Shop's signed orders stop verifying if its signer takes code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner re-keys the signer without a migration.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x6bd47b0150d104a902cf285b7d513bbaa17504fb"
  name: ZeroDustShop
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6bd47b0150d104a902cf285b7d513bbaa17504fb#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa119f30c8aa80b26bf17c5e553a1f4c18a648333"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new signer with setSigner before replacing the signer account's code; the owner can do it at once.
evidence_level: source
checks:
- id: name
  source: "0x6bd47b0150d104a902cf285b7d513bbaa17504fb"
  file: ZeroDustShop.sol
  line: 16
  has: contract ZeroDustShop
  says: the verified contract names itself ZeroDustShop
  for: [name]
- id: recover
  source: "0x6bd47b0150d104a902cf285b7d513bbaa17504fb"
  file: ZeroDustShop.sol
  line: 234
  has: _recover(digest(o), signature) != signer
  says: buying needs an order signature over the order digest that recovers to the stored signer
  for: [what, evidence-1]
- id: rekey
  source: "0x6bd47b0150d104a902cf285b7d513bbaa17504fb"
  file: ZeroDustShop.sol
  lines: [184, 187]
  has: signer = signer_
  says: the owner alone replaces the signer, refusing the zero address
  for: [action, justification]
- id: signer
  call: "0x6bd47b0150d104a902cf285b7d513bbaa17504fb"
  fn: signer()(address)
  is: "0x91ea55bf9433823452a426243c8c1bde74f7385b"
  says: the stored signer at the block
  for: [what, evidence-2]
- id: signer-code
  code: "0x91ea55bf9433823452a426243c8c1bde74f7385b"
  is: empty
  says: the signer's account is a plain key today, so it still signs
  for: [justification]
- id: not-paused
  call: "0x6bd47b0150d104a902cf285b7d513bbaa17504fb"
  fn: paused()(bool)
  is: false
  says: the shop is not paused at the block
  for: [what, notes]
- id: signed-buy
  tx: "0xc6e4b70f63635e78c7c5427a90311148ee53178492ff6965502814987166aab7"
  to: "0xdb9b1e94b5b69df7e401ddbede43491141047db3"
  ok: true
  says: a transaction whose call to the shop's buyWithEth ran a signed order succeeded at block 26,515,294
  for: [what, notes]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L498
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
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover requires the order signature to equal signer, rekey owner-only; step 6: live, paused() false and a signed buyWithEth ran at 26,515,294"
  claims: "9bfe5b23deeb9cd36e11bc02795f6e901de288a21db717ed981dfcb763e2aca2"
related: []
---

## What happens

A verified shop sells tokens against signed orders that must recover to the stored signer, a plain key. It is not paused, and a signed order ran on 2026-11-28. When the signer's account takes real code, orders stop until the owner re-keys with setSigner.

## Evidence

- The [verified code](https://etherscan.io/address/0x6bd47b0150d104a902cf285b7d513bbaa17504fb#code) reverts BadSignature unless `_recover(digest(o), signature)` equals `signer`; only the owner's setSigner re-keys it.
- `signer()` reads 0x91ea55bf…385b, a plain key, at block 26,590,000 ([the account](https://etherscan.io/address/0x6bd47b0150d104a902cf285b7d513bbaa17504fb)).

## Reviewer notes

### Mechanism

ZeroDustShop sells accepted tokens (constructor-set list) for payment to a treasury: each order carries an EIP-712 digest over its terms, recovered with the ecrecover precompile and compared with the stored `signer` (the sweep's eq_storage). The owner pauses, changes the signer, the treasury and the token list; the deployer keeps no rights. Both the owner and the signer are plain keys at the block. Under EIP-8151 the signer's account taking real code stops orders until re-keyed.

### Checks

- Sourcify full match; paused() reads false at the block
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- The signed path is live at the block: paused() is false, and each order is bounded only by its own deadline, its buyer and an accepted token; buyWithEth succeeded at block 26,515,294.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from verified source (task #536, rows 421 to 500).
- 2026-12-11: checked by parithosh:01a257b2-46d3 (task #1614): not paused, a signed order ran; confirmed.
