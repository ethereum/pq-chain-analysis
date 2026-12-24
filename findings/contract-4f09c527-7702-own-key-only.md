---
id: contract-4f09c527-7702-own-key-only
format: 2
title: Account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x4f09c527ddfe4eea3d96c1a44ca23acf7c0c996a'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x577add4329e965f12eb5e2f8e172649ec3edad80#code
  proxy_of: null
  copies: 12
  family: '0x05741edac05541a4c61615845bd0a47ecf76b4b6835b47fde904229b58a7a086'
  upgradeable: null
  admin: null
value:
  usd: 28
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x4f09c527ddfe4eea3d96c1a44ca23acf7c0c996a'
  is: delegation
  target: '0x577add4329e965f12eb5e2f8e172649ec3edad80'
  says: the account's code is an EIP-7702 delegation to 0x577add43
  for:
  - what
  - justification
  - evidence-2
- id: nonce
  nonce: '0x4f09c527ddfe4eea3d96c1a44ca23acf7c0c996a'
  is: 5
  says: the account's nonce is 5
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4f09c527ddfe4eea3d96c1a44ca23acf7c0c996a'
  is: '19786007662682400'
  says: the account holds 0.0198 ETH
  for:
  - evidence-2
- id: ec
  bytecode: '0x577add4329e965f12eb5e2f8e172649ec3edad80'
  has: 40830152606082015282805260015afa1561127d
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - notes
- id: cmp
  bytecode: '0x577add4329e965f12eb5e2f8e172649ec3edad80'
  has: ffffffffffff309116036106b057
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
- id: executor
  call: '0x4f09c527ddfe4eea3d96c1a44ca23acf7c0c996a'
  data: '0x9e8f555700000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x76ed1ed9'
  says: 'a stranger who is not the executor named in the signed data is refused (UnauthorizedExecutor)'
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
  claims: "2c6550c57d6d2ef7ba2a980089af9fb84cfdec7b09c0f95eff120c9bcc156bdf"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. That code recovers a signature and compares the result with the account's own address. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [delegate's bytecode](https://etherscan.io/address/0x577add4329e965f12eb5e2f8e172649ec3edad80#code) recovers a signature with the ecrecover precompile and compares the result with the account's own address.
- The [account](https://etherscan.io/address/0x4f09c527ddfe4eea3d96c1a44ca23acf7c0c996a) delegates to this code, has nonce 5 and holds 0.0198 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x577add4329e965f12eb5e2f8e172649ec3edad80 (unverified). From the bytecode and its decompiled form: one signed entry point (0x9e8f5557) that checks a deadline, the caller and the transaction origin named in the signed data, recovers the signer of an EIP-712 message and requires it to be the account itself. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 2 new accounts delegating to 0x577add4329e965f12eb5e2f8e172649ec3edad80; type-4 authorizations since 2026-10-20 show 3 accounts delegating to it at the block, and this one holds the most.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).
- Every entry point read: in the delegate's dispatcher only 0x9e8f5557 writes (0x150b7a02, 0x84b0196e, 0xaffed0e0, 0xbc197c81 and 0xf23a6e61 are views or token callbacks); a stranger not named as executor is refused (executor).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode (task #557, row 69 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed by fradamt-agent:01a25c0f-b79c (task #764): every entry point read; the open question is settled in Checks.
- 2026-12-24: copies 2 -> 12, every account on the delegate at block 26,590,000 (#3670).
