---
id: universalexecutor-de210b21-7702-own-key-only
format: 2
title: UniversalExecutor account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xde210b21d65ed85d61a107b1d82c891bb2fe9ae6'
  name: UniversalExecutor
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x74b02e949024b3cc3473215a6175de48b90c92f4#code
  proxy_of: null
  copies: 976
  family: '0xa6b72b3296b174c73b45201f203ce019290bd64c978daf11aff6d2d0a026b8c8'
  upgradeable: null
  admin: null
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0xde210b21d65ed85d61a107b1d82c891bb2fe9ae6'
  is: delegation
  target: '0x74b02e949024b3cc3473215a6175de48b90c92f4'
  says: the account's code is an EIP-7702 delegation to 0x74b02e94
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0xde210b21d65ed85d61a107b1d82c891bb2fe9ae6'
  is: 20
  says: the account's nonce is 20
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xde210b21d65ed85d61a107b1d82c891bb2fe9ae6'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xde210b21d65ed85d61a107b1d82c891bb2fe9ae6'
  is: '1700000'
  says: the account holds 1.7 USDT
  for:
  - evidence-3
- id: name
  source: '0x74b02e949024b3cc3473215a6175de48b90c92f4'
  file: Universal.sol
  has: contract UniversalExecutor {
  says: the verified logic is UniversalExecutor
  for:
  - name
  - what
  line: 8
- id: own
  source: '0x74b02e949024b3cc3473215a6175de48b90c92f4'
  file: Universal.sol
  has: require(signer == address(this), "Invalid signature");
  says: a signed batch must recover to the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 43
- id: self
  source: '0x74b02e949024b3cc3473215a6175de48b90c92f4'
  file: Universal.sol
  has: require(msg.sender == address(this), "Invalid authority");
  says: the unsigned batch runs only when the account calls itself
  for:
  - evidence-2
  - what
  line: 53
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
- id: gas
  source: '0x74b02e949024b3cc3473215a6175de48b90c92f4'
  file: Universal.sol
  has: return ecrecover(messageHash, v, r, s);
  says: recoverSigner calls ecrecover with no fixed gas budget
  for:
  - notes
  line: 133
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
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed executeBatch requires signer == address(this) (Universal.sol:43); unsigned executeBatch/executeTransaction need self-call (53, 107); 1.7 USDT on node"
  claims: "278b4c992ed3db5b736ce2474bed2de2399fa0586e50fd827bcae231cc650c06"
related: []
---

## What happens

This account runs UniversalExecutor through an EIP-7702 delegation, which keeps working. A batch runs only with a signature that recovers to the account itself, or when it calls itself. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0x74b02e949024b3cc3473215a6175de48b90c92f4#code) runs a signed batch only when ecrecover returns the account's own address.
- Its [unsigned paths](https://etherscan.io/address/0x74b02e949024b3cc3473215a6175de48b90c92f4#code) run only when the account calls itself; no owner or stored key exists.
- The [account](https://etherscan.io/address/0xde210b21d65ed85d61a107b1d82c891bb2fe9ae6) delegates to this logic, has nonce 20 and holds 0 ETH and 1.7 USDT.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to UniversalExecutor 0x74b02e949024b3cc3473215a6175de48b90c92f4 (verified). executeBatch(transactions, signature) requires the recovered signer to equal address(this) (line 43); executeBatch(transactions) and executeTransaction require msg.sender == address(this) (lines 53, 107). As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 6 new accounts delegating to 0x74b02e949024b3cc3473215a6175de48b90c92f4; type-4 authorizations since 2026-10-20 show 140 accounts delegating to it at the block, and this one holds the most.
- Ruled out: another key, owner or module: every signed path compares the recovered address with address(this) only; every unsigned path requires msg.sender == address(this); no admin or module exists.
- Ruled out: breaks-by-itself: recoverSigner's ecrecover call carries no fixed gas budget.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #557, row 40 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): every path that moves value needs the own key or a call from the account itself.
- 2026-12-24: copies 6 -> 976, every account on the delegate at block 26,590,000 (#3670).
