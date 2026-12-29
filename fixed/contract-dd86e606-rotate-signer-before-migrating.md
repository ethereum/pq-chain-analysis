---
id: contract-dd86e606-rotate-signer-before-migrating
format: 2
title: Bonds exchange's signed exchanges are closed while it is uninitialized
status: confirmed
severity: INFORMATIONAL
justification: The signer is unset at the block, so no exchange runs; once set, the owner can replace it with setSigner first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xdd86e6060aa8e5f05fa7c1ae81bd7cd23fa8a0fb"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xdd86e6060aa8e5f05fa7c1ae81bd7cd23fa8a0fb#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Once the exchange is set up, have the owner replace the signer with setSigner before the signer's account migrates.
evidence_level: bytecode
checks:
- id: unset
  call: "0xdd86e6060aa8e5f05fa7c1ae81bd7cd23fa8a0fb"
  fn: signer()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: the signer is unset at the block, as is the owner, so initialize has not run
  for: [what, evidence-2, justification]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L477
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: exchange-shape
  selector: '0xdd86e6060aa8e5f05fa7c1ae81bd7cd23fa8a0fb'
  fn: exchange(address,uint256[],uint256,uint256,bytes)
  says: the code is an LP bonds exchange whose exchange takes a signature
  for: [what, evidence-1]
- id: signer-compare
  bytecode: '0xdd86e6060aa8e5f05fa7c1ae81bd7cd23fa8a0fb'
  has: '60cc546001600160a01b03908116911603'
  says: exchange compares the recovered signer with slot 0xcc, the value signer() returns, and reverts Invalid signature otherwise
  for: [what, evidence-1]
- id: set-signer-owner-only
  call: '0xdd86e6060aa8e5f05fa7c1ae81bd7cd23fa8a0fb'
  fn: setSigner(address)()
  args: ['0x000000000000000000000000000000000000beef']
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can replace the signer
  for: [justification, action]
- id: owner-unset
  call: '0xdd86e6060aa8e5f05fa7c1ae81bd7cd23fa8a0fb'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the owner is unset too, so nobody can set a signer before initialize runs
  for: [what, evidence-2]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: exchange compares the recovered signer with slot 0xcc (signer-compare); signer and owner are zero at the block, so the path is closed; setSigner is owner-only"
  claims: "172f4713f4ab66c11b6a50d856ba5026aa375fee4a93025da8ce159e7fec8225"
related: []
---

## What happens

An unverified LP bonds exchange accepts exchange orders signed by a stored signer, recovered with ecrecover. At the block it is uninitialized: the signer and the owner are unset, so no exchange can pass. Once set up, a signer whose account takes real code stops exchanges until the owner replaces it.

## Evidence

- The [code](https://etherscan.io/address/0xdd86e6060aa8e5f05fa7c1ae81bd7cd23fa8a0fb#code) carries `exchange(address,uint256[],uint256,uint256,bytes)`, `signer()`, `setSigner(address)` and `initialize(address,address)`, and compares the recovered signer with the stored one.
- `signer()` and `owner()` read the zero address at block 26,590,000 ([the account](https://etherscan.io/address/0xdd86e6060aa8e5f05fa7c1ae81bd7cd23fa8a0fb)).

## Reviewer notes

### Mechanism

exchange (0x624cf032) takes a base position, token ids, two numbers and a signature: it checks the position's config and sync state, recovers the signature with ecrecover and requires the signer stored in slot 0xcc (LPBondsExchange: Invalid signature otherwise), then moves the tokens. setSigner (0x6c19e783) is owner-only (Ownable). initialize(address,address) sets the multiSig and the signer once; until it runs both are zero, so no recovered signature can match and the path is closed. Under EIP-8151, once a signer is set, its account taking real code stops exchanges until the owner sets another signer.

### Checks

- eth_getCode at block 26,590,000: 5,858 bytes; no EIP-7702 designator; not a proxy; Sourcify and Blockscout hold no verified source.
- paused() reads false; value $0.
- The consumer and the compared slot come from the bytecode, run on a local interpreter; setSigner's guard is run on the node.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode and calls (task #536, rows 421 to 500).
- 2026-12-12: checked by casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1 (task #2006): the consumer is exchange, not a mint, and the owner rotates the signer with setSigner; the wrong mint selector dropped; question closed, as who initializes it is not a check.
- 2026-12-28: re-read for issue #6132: setSigner is owner-only (check set-signer-owner-only) and the owner is unset (check owner-unset), so any caller is refused until initialize runs; genuinely closed for now, not a gated-setter gap, exactly as this card already states. Holds.
