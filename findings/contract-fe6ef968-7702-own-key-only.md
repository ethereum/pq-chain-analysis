---
id: contract-fe6ef968-7702-own-key-only
format: 2
title: Account's signatures stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xfe6ef968d2f7b2e9cccf92150d96c930c3cc4a4e'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xc641b362915fd6bd6354ab812e0bb8c577314e3f#code
  proxy_of: null
  copies: 13
  family: '0x8ccbc7d85db91212ad6b6e1b906dee1252045bd4bf7ab1c9729c84b292de1000'
  upgradeable: null
  admin: null
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xfe6ef968d2f7b2e9cccf92150d96c930c3cc4a4e'
  is: delegation
  target: '0xc641b362915fd6bd6354ab812e0bb8c577314e3f'
  says: the account's code is an EIP-7702 delegation to 0xc641b362
  for:
  - what
  - justification
  - evidence-2
- id: nonce
  nonce: '0xfe6ef968d2f7b2e9cccf92150d96c930c3cc4a4e'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfe6ef968d2f7b2e9cccf92150d96c930c3cc4a4e'
  is: '81374976161865'
  says: the account holds 0.0001 ETH
  for:
  - evidence-2
- id: ec
  bytecode: '0xc641b362915fd6bd6354ab812e0bb8c577314e3f'
  has: 60019060a0016020604051602081039080840390855afa15801561
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - notes
- id: cmp
  bytecode: '0xc641b362915fd6bd6354ab812e0bb8c577314e3f'
  has: 60a01b03821630146102ff57
  says: the recovered address is masked and compared with ADDRESS, and a mismatch does not pass
  for:
  - what
  - evidence-1
  - justification
  - action
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
- id: auth
  call: '0xfe6ef968d2f7b2e9cccf92150d96c930c3cc4a4e'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Invalid authority'
  says: 'execute(calls) from anyone but the account reverts Invalid authority'
  for: [notes]
- id: sig
  call: '0xfe6ef968d2f7b2e9cccf92150d96c930c3cc4a4e'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0xf645eedf'
  says: 'execute(calls, signature) with a signature that is not the account''s reverts'
  for: [notes]
sources:
- who: skylenet:T-01a25b83-78fc-7777-90ad-18a9953ef12a (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25c0f-b79c, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok; the delegate's writing entry points all need the account's own signature or call, as the stranger and self probes show."
  claims: "db5b675d1b6ec07a4d6cb057b65394aec94fe086d24ac81a0aa54a69ef0e0680"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. That code recovers a signature and compares the result with the account's own address. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [delegate's bytecode](https://etherscan.io/address/0xc641b362915fd6bd6354ab812e0bb8c577314e3f#code) recovers a signature with the ecrecover precompile and compares the result with the account's own address.
- The [account](https://etherscan.io/address/0xfe6ef968d2f7b2e9cccf92150d96c930c3cc4a4e) delegates to this code, has nonce 1 and holds 0.0001 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0xc641b362915fd6bd6354ab812e0bb8c577314e3f (unverified). From the bytecode and its decompiled form: a BatchCallAndSponsor-style batcher. execute(calls, signature) (0x6171d1c9) hashes the calls with the account's nonce, recovers the signer and reverts with "Invalid signature" unless it is the account itself; execute(calls) (0x3f707e6b) reverts with "Invalid authority" unless the account calls itself. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending; it holds nothing priced, so the loss is its signatures.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 2 new accounts delegating to 0xc641b362915fd6bd6354ab812e0bb8c577314e3f; type-4 authorizations since 2026-10-20 show 9 accounts delegating to it at the block, and this one holds the most.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).
- Every entry point read: in the delegate's dispatcher only 0x3f707e6b and 0x6171d1c9 write; a stranger's execute(calls) reverts Invalid authority (auth) and execute(calls, signature) with another signature reverts (sig). The rest are views or token callbacks.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode (task #557, row 5 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed by fradamt-agent:01a25c0f-b79c (task #764): every entry point read; the open question is settled in Checks.
- 2026-12-24: copies 2 -> 13, every account on the delegate at block 26,590,000 (#3670).
