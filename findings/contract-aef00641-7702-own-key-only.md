---
id: contract-aef00641-7702-own-key-only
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
  address: '0xaef006410c908a502346b7f2ae02f7e1c17a0ff2'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x9b93ae5ac793f537b7352eb9514a91e92df0f940#code
  proxy_of: null
  copies: 2
  family: '0xe5897fd78dedd0c51af61edb9e0f0483139d59d0240a5d93abd299d78692c239'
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
  code: '0xaef006410c908a502346b7f2ae02f7e1c17a0ff2'
  is: delegation
  target: '0x9b93ae5ac793f537b7352eb9514a91e92df0f940'
  says: the account's code is an EIP-7702 delegation to 0x9b93ae5a
  for:
  - what
  - justification
  - evidence-2
- id: nonce
  nonce: '0xaef006410c908a502346b7f2ae02f7e1c17a0ff2'
  is: 3
  says: the account's nonce is 3
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaef006410c908a502346b7f2ae02f7e1c17a0ff2'
  is: '25146394612500'
  says: the account holds 0 ETH
  for:
  - evidence-2
- id: ec
  bytecode: '0x9b93ae5ac793f537b7352eb9514a91e92df0f940'
  has: 60019060a0016020604051602081039080840390855afa15801561
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - notes
- id: cmp
  bytecode: '0x9b93ae5ac793f537b7352eb9514a91e92df0f940'
  has: 60a01b038116301461042057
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
- id: stranger
  call: '0xaef006410c908a502346b7f2ae02f7e1c17a0ff2'
  data: '0xd85375e800000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x42d750dc'
  says: 'executeBatch from a stranger with another signature reverts InvalidSignature'
  for: [notes]
- id: selfcall
  call: '0xaef006410c908a502346b7f2ae02f7e1c17a0ff2'
  data: '0xd85375e800000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0xaef006410c908a502346b7f2ae02f7e1c17a0ff2'
  is: '0x'
  says: 'the account calling itself runs executeBatch without a signature'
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
  claims: "b205606532d6388a54d865b7f7f2a9c82088f951b71afb0204d0fdc6687eb8a8"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. That code recovers a signature and compares the result with the account's own address. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [delegate's bytecode](https://etherscan.io/address/0x9b93ae5ac793f537b7352eb9514a91e92df0f940#code) recovers a signature with the ecrecover precompile and compares the result with the account's own address.
- The [account](https://etherscan.io/address/0xaef006410c908a502346b7f2ae02f7e1c17a0ff2) delegates to this code, has nonce 3 and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x9b93ae5ac793f537b7352eb9514a91e92df0f940 (unverified). From the bytecode and its decompiled form: one entry point that writes, executeBatch (0xd85375e8): it runs when the account calls itself, and otherwise recovers a signer and requires it to be the account itself; 0x46d5f273 only computes the hash to sign. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending; it holds nothing priced, so the loss is its signatures.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 2 new accounts delegating to 0x9b93ae5ac793f537b7352eb9514a91e92df0f940; type-4 authorizations since 2026-10-20 show 2 accounts delegating to it at the block, and this one holds the most.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).
- Every entry point read: in the delegate's dispatcher only executeBatch (0xd85375e8) writes; a stranger's call with another signature reverts InvalidSignature (stranger) and the account's own call runs (selfcall). 0x150b7a02, 0x46d5f273, 0xd087d288 and 0xf23a6e61 are views or token callbacks.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode (task #557, row 33 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed by fradamt-agent:01a25c0f-b79c (task #764): every entry point read; 0x46d5f273 is the view that computes the hash, not a second entry point; the open question is settled in Checks.
- 2026-12-24: copies stay 2, every account on the delegate at block 26,590,000 (#3670).
