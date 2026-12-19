---
id: peniwalletorders-966bc8cb-rotate-signer-before-migrating
format: 2
title: Fill ledger's permits stop verifying if its fill authority takes code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the fill authority's account takes real code, and the owner re-keys it without a migration.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x966bc8cb316248e46bd6de7c09bc9774c5f4e8be"
  name: PeniwalletOrders
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x966bc8cb316248e46bd6de7c09bc9774c5f4e8be#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x43c2a3469d64da4695920eb78d62581811b0d14a"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new fillAuthority before replacing its account's code; the owner can do it at once.
evidence_level: source
checks:
- id: name
  source: "0x966bc8cb316248e46bd6de7c09bc9774c5f4e8be"
  file: PeniwalletOrders.sol
  line: 93
  has: contract PeniwalletOrders is IPeniwalletOrders
  says: the verified contract names itself PeniwalletOrders
  for: [name]
- id: recover
  source: "0x966bc8cb316248e46bd6de7c09bc9774c5f4e8be"
  file: PeniwalletOrders.sol
  line: 733
  has: _recover(permitDigest, fill.permit) != authority
  says: a fill permit must recover to the stored fill authority, read live from storage before the check
  for: [what, evidence-1]
- id: rekey
  source: "0x966bc8cb316248e46bd6de7c09bc9774c5f4e8be"
  file: PeniwalletOrders.sol
  lines: [422, 425]
  has: fillAuthority = newFillAuthority
  says: the ledger owner alone replaces the fill authority, and the cancel authority beside it; zero switches the path off
  for: [action, justification]
- id: fill-auth
  call: "0x966bc8cb316248e46bd6de7c09bc9774c5f4e8be"
  fn: fillAuthority()(address)
  is: "0xe864372037b3ac2ac8d128cece146917a45d2eaf"
  says: the stored fill authority at the block
  for: [what, evidence-2]
- id: fill-auth-code
  code: "0xe864372037b3ac2ac8d128cece146917a45d2eaf"
  is: empty
  says: the fill authority's account is a plain key today, so it still signs
  for: [justification]
- id: cancel-auth
  call: "0x966bc8cb316248e46bd6de7c09bc9774c5f4e8be"
  fn: cancelAuthority()(address)
  is: "0x2410848e00597638123ef06472971102f2bcccae"
  says: the stored cancel authority at the block
  for: [what, notes]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L454
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: self-submit
  source: "0x966bc8cb316248e46bd6de7c09bc9774c5f4e8be"
  file: PeniwalletOrders.sol
  lines: [266, 270]
  has: if (tx.origin != msg.sender) revert SelfSubmitNotOrigin();
  says: only a fill the account sends itself skips the permit; a relayed fill needs it
  for: [what, notes]
- id: owner-code
  code: "0x43c2a3469d64da4695920eb78d62581811b0d14a"
  is: empty
  says: the owner is a plain key that calls setFillAuthority directly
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
  note: "tools/verify_card.py, another model, from --prepare: relayed fills require recover == fillAuthority (PeniwalletOrders.sol:733); self-submitted fills are the account's own act; setFillAuthority owner-only"
  claims: "8dda1b99df3eb2141bba04fb1ab05141a7b06e2d1f77741a2663466bb16fe458"
- who: "casparschwa:T-01a262bb-b3d0-77d0-994e-34ffee468924, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: relayed fills require recover == fillAuthority (PeniwalletOrders.sol:733); self-submitted fills are the account's own act; setFillAuthority owner-only"
  claims: "b59fef32e9fc1f87f2f3e78b9e442463266cf5f3007e6f3b3c29872cc46fe4b1"
related: []
---

## What happens

A verified fill ledger records relayed wallet-order fills only with a permit that must recover to the stored fill authority, a plain key. If that key's account takes real code, relayed fills stop until the owner sets a new authority; an account can still fill its own order itself.

## Evidence

- The [verified code](https://etherscan.io/address/0x966bc8cb316248e46bd6de7c09bc9774c5f4e8be#code) recovers fill permits with its own 65-byte recover and reverts FillNotPermitted unless the signer equals the stored fill authority.
- `fillAuthority()` reads 0xe8643720…2eaf and `cancelAuthority()` reads 0x2410848e…ccae, both plain keys, at block 26,590,000 ([the account](https://etherscan.io/address/0x966bc8cb316248e46bd6de7c09bc9774c5f4e8be)).

## Reviewer notes

### Mechanism

recordFill (lines 226-280) is called by the order's account, checks the account's own order signature, then either a self-submitted claim (tx.origin is the account) or a fill permit from the stored `fillAuthority` (lines 709-735). The self-submitted route is the account's own transaction, not the authority's act: the authority cannot record a fill itself, since the caller must be the order's account, so relayed fills have no direct twin. setFillAuthority (lines 422-425) is owner-only. Cancellations keep their own path (cancelAuthority or the account).

### Checks

- fillAuthority and cancelAuthority (both empty code) and the owner's code (empty) read at block 26,590,000.
- Verified on Sourcify and Blockscout (contracts/orders/PeniwalletOrders.sol); value 0.00 ETH + 0 priced tokens = $0.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode; re-judged from verified source the same day when Blockscout verified the contract (task #536, rows 421 to 500).
- 2026-12-11: confirmed from verified source and reads at block 26,590,000 (task #1554).
