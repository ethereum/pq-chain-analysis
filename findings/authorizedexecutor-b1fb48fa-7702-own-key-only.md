---
id: authorizedexecutor-b1fb48fa-7702-own-key-only
format: 2
title: AuthorizedExecutor account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xb1fb48fa998ad4886320073f9cf1544c55d77dec'
  name: AuthorizedExecutor
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x438f67c2aa7ff150352295dcb190c19fb6672ad5#code
  proxy_of: null
  copies: 346
  family: '0x4438d1261794d566fbb21191c7311e6a1f62995cdd886031dacc5a0bdf05292a'
  upgradeable: null
  admin: null
value:
  usd: 349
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
  code: '0xb1fb48fa998ad4886320073f9cf1544c55d77dec'
  is: delegation
  target: '0x438f67c2aa7ff150352295dcb190c19fb6672ad5'
  says: the account's code is an EIP-7702 delegation to 0x438f67c2
  for:
  - what
  - justification
  - evidence-2
- id: nonce
  nonce: '0xb1fb48fa998ad4886320073f9cf1544c55d77dec'
  is: 137
  says: the account's nonce is 137
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb1fb48fa998ad4886320073f9cf1544c55d77dec'
  is: '113371449900906788'
  says: the account holds 0.1134 ETH
  for:
  - evidence-2
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb1fb48fa998ad4886320073f9cf1544c55d77dec'
  is: '189304727'
  says: the account holds 189 USDT
  for:
  - evidence-2
- id: name
  source: '0x438f67c2aa7ff150352295dcb190c19fb6672ad5'
  file: AuthorizedExecutor.sol
  has: contract AuthorizedExecutor layout at 971071161051111109711410597116 is AuthorizedCallVerifier {
  says: the verified logic is AuthorizedExecutor
  for:
  - name
  - what
  line: 16
- id: call
  source: '0x438f67c2aa7ff150352295dcb190c19fb6672ad5'
  file: AuthorizedExecutor.sol
  has: verifyAuthorizedCallSignature(call, signature);
  says: execute checks the call's signature
  for:
  - evidence-1
  - what
  line: 34
- id: own
  source: '0x438f67c2aa7ff150352295dcb190c19fb6672ad5'
  file: AuthorizedCallVerifier.sol
  has: if (recoveredAddress != address(this)) revert InvalidSigner();
  says: the signature must recover to the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 51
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
  note: "tools/verify_card.py, another model, from --prepare: execute checks a signature (AuthorizedExecutor.sol:34) that must recover to address(this) (AuthorizedCallVerifier.sol:51)"
  claims: "23a494d1a5a674e614a2275fa772b2f5e5712a86a5ae03ff94e1dffececc333b"
related: []
---

## What happens

This account runs AuthorizedExecutor through an EIP-7702 delegation, which keeps working. A call runs only with a signature that recovers to the account itself. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0x438f67c2aa7ff150352295dcb190c19fb6672ad5#code) runs a call only when ecrecover returns the account's own address; no owner, stored key or unsigned path moves anything else.
- The [account](https://etherscan.io/address/0xb1fb48fa998ad4886320073f9cf1544c55d77dec) delegates to this logic, has nonce 137 and holds 0.1134 ETH and 189 USDT.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to AuthorizedExecutor 0x438f67c2aa7ff150352295dcb190c19fb6672ad5 (verified). execute (lines 32-40) runs a call only after verifyAuthorizedCallSignature, which reverts unless ecrecover returns address(this) (AuthorizedCallVerifier line 51). No other function moves value. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 12 new accounts delegating to 0x438f67c2aa7ff150352295dcb190c19fb6672ad5; type-4 authorizations since 2026-10-20 show 19 accounts delegating to it at the block, and this one holds the most.
- Ruled out: another key, owner or module: every signed path compares the recovered address with address(this) only.
- Ruled out (#722): another key or owner: the logic stores only a nonce; its fallback and receive do nothing.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #557, row 35 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): execute is the only path that moves value and needs a recovery equal to address(this); the account holds ETH and USDT.
- 2026-12-24: copies 12 -> 346, every account on the delegate at block 26,590,000 (#3670).
