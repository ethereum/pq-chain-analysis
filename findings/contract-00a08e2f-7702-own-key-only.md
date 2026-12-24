---
id: contract-00a08e2f-7702-own-key-only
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
  address: '0x00a08e2f1850574ecf7ab9095d0991ca42742ff4'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x8af0e573e5ffadfb0aaaf8703a573b46d68b2fa1#code
  proxy_of: null
  copies: 14
  family: '0x21d9799576f8e0911ae30ed9632890baf14c5b89dba90a34af41e2ed75097791'
  upgradeable: null
  admin: null
value:
  usd: 1449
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
  code: '0x00a08e2f1850574ecf7ab9095d0991ca42742ff4'
  is: delegation
  target: '0x8af0e573e5ffadfb0aaaf8703a573b46d68b2fa1'
  says: the account's code is an EIP-7702 delegation to 0x8af0e573
  for:
  - what
  - justification
  - evidence-2
- id: nonce
  nonce: '0x00a08e2f1850574ecf7ab9095d0991ca42742ff4'
  is: 2
  says: the account's nonce is 2
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x00a08e2f1850574ecf7ab9095d0991ca42742ff4'
  is: '0'
  says: the account holds 0 ETH
  for: &id001
  - evidence-2
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x00a08e2f1850574ecf7ab9095d0991ca42742ff4'
  is: '1450300000'
  says: the account holds 1,450 USDT
  for: *id001
- id: ec
  bytecode: '0x8af0e573e5ffadfb0aaaf8703a573b46d68b2fa1'
  has: 20604051602081039080840390855afa
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - notes
- id: self
  bytecode: '0x8af0e573e5ffadfb0aaaf8703a573b46d68b2fa1'
  has: 5b3061024b6102448561
  says: the signed function puts ADDRESS on the stack before recovering
  for:
  - what
  - evidence-1
- id: cmp
  bytecode: '0x8af0e573e5ffadfb0aaaf8703a573b46d68b2fa1'
  has: 5b6001600160a01b03161461027257
  says: after recovery the signer is compared with that address; a mismatch reverts with 0x8baa579f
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
sources:
- who: skylenet:T-01a25beb-24ce-715d-b647-980772a81fba (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delegate compares recovered signer with the account's own address; as real code ecrecover returns nothing and EIP-3607 blocks sending. Claims match checks."
  claims: "83838fa3f5cbbdfdb9e38258efea2b0a0ea6c8a70cda6f9a9d289006967bc2a9"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. That code recovers a signature and accepts it only from the account's own address. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [delegate's bytecode](https://etherscan.io/address/0x8af0e573e5ffadfb0aaaf8703a573b46d68b2fa1#code) recovers a signature and reverts with InvalidSignature unless the signer is the account's own address.
- The [account](https://etherscan.io/address/0x00a08e2f1850574ecf7ab9095d0991ca42742ff4) delegates to this code, has nonce 2 and holds 0 ETH and 1,450 USDT.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x8af0e573e5ffadfb0aaaf8703a573b46d68b2fa1 (unverified). Functions 0x1d189b57 (signed), isNonceUsed and invalidateNonce. The signed path pushes ADDRESS (0x237), hashes the call, recovers the signer (precompile at 0x864, a zero signer reverts) and reverts with InvalidSignature (0x8baa579f) unless it equals ADDRESS (0x24b). As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 15 new accounts delegating to 0x8af0e573e5ffadfb0aaaf8703a573b46d68b2fa1; type-4 authorizations since 2026-10-20 show 21 accounts delegating to it at the block, and this one holds the most.
- Ruled out: another signer: the only ecrecover call site is reached from this check.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode (task #557, row 25 of the post-snapshot proxy rows of #524).
- 2026-12-24: copies 15 -> 14, every account on the delegate at block 26,438,999 (#3670).
