---
id: snpadwithdrawaccount-38cbe9fa-7702-own-key-only
format: 2
title: SNPadWithdrawAccount account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x38cbe9fafda797a1e3727221779674eab0d9d54e'
  name: SNPadWithdrawAccount
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x19506be08bf4829dd14fd4aad716a61776b04fed#code
  proxy_of: null
  copies: 34
  family: '0x6cbf409b167141282bec5655636a364d4041d4ed3379f6c221821af3a9fffcb1'
  upgradeable: null
  admin: null
value:
  usd: 14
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
  code: '0x38cbe9fafda797a1e3727221779674eab0d9d54e'
  is: delegation
  target: '0x19506be08bf4829dd14fd4aad716a61776b04fed'
  says: the account's code is an EIP-7702 delegation to 0x19506be0
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x38cbe9fafda797a1e3727221779674eab0d9d54e'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x38cbe9fafda797a1e3727221779674eab0d9d54e'
  is: '10000000000000000'
  says: the account holds 0.01 ETH
  for:
  - evidence-3
- id: name
  source: '0x19506be08bf4829dd14fd4aad716a61776b04fed'
  file: SNPadWithdrawAccount.sol
  has: contract SNPadWithdrawAccount {
  says: the verified logic is SNPadWithdrawAccount
  for:
  - name
  - what
  line: 34
- id: own
  source: '0x19506be08bf4829dd14fd4aad716a61776b04fed'
  file: SNPadWithdrawAccount.sol
  has: return ecrecover(digest, v, r, s) == address(this);
  says: a signature counts only when ecrecover returns the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 382
- id: erc1271
  source: '0x19506be08bf4829dd14fd4aad716a61776b04fed'
  file: SNPadWithdrawAccount.sol
  has: 'return _signedBySelf(hash, sig) ? ERC1271_MAGIC : ERC1271_INVALID;'
  says: the ERC-1271 answer uses that own-key check
  for:
  - evidence-1
  - what
  line: 221
- id: wd
  source: '0x19506be08bf4829dd14fd4aad716a61776b04fed'
  file: SNPadWithdrawAccount.sol
  has: if (!_signedBySelf(digest, sig)) revert BadSignature();
  says: a withdrawal intent runs only with that own-key signature
  for:
  - evidence-2
  - what
  line: 372
- id: cancel
  source: '0x19506be08bf4829dd14fd4aad716a61776b04fed'
  file: SNPadWithdrawAccount.sol
  has: if (msg.sender != address(this)) revert NotSelf();
  says: cancel answers only the account itself
  for:
  - evidence-2
  - what
  line: 283
- id: cancelsig
  source: '0x19506be08bf4829dd14fd4aad716a61776b04fed'
  file: SNPadWithdrawAccount.sol
  has: if (!_signedBySelf(cancelDigest(digest), sig)) revert BadSignature();
  says: cancelWithSig needs the own-key signature
  for:
  - evidence-2
  - what
  line: 292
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
- who: "fradamt-agent:01a25c0f-b79c, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok; the delegate's writing entry points all need the account's own signature or call, as the stranger and self probes show."
  claims: "256f669028f9d176de232690d05fab6553718b184cbd8afaeb413dde78b241cc"
related: []
---

## What happens

This account runs SNPadWithdrawAccount through an EIP-7702 delegation, which keeps working. Its ERC-1271 answer and its signed withdrawals accept only a signature by the account's own key. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0x19506be08bf4829dd14fd4aad716a61776b04fed#code) accepts a signature only when ecrecover returns the account itself, for ERC-1271 and for withdrawals.
- Its [cancel](https://etherscan.io/address/0x19506be08bf4829dd14fd4aad716a61776b04fed#code) answers only the account itself, and cancelWithSig needs the own-key signature.
- The [account](https://etherscan.io/address/0x38cbe9fafda797a1e3727221779674eab0d9d54e) delegates to this logic, has nonce 1 and holds 0.01 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to SNPadWithdrawAccount 0x19506be08bf4829dd14fd4aad716a61776b04fed (verified). _signedBySelf (line 382) returns ecrecover(digest, v, r, s) == address(this). isValidSignature (line 221), withdraw (through _verify, line 372) and cancelWithSig (line 292) use it; cancel answers only the account itself (line 283). withdraw claims the account's own bridge deposit, swaps it and pays the receiver named in the signed intent; any plain account may submit it. No stored key or owner stands beside the own key. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 3 new accounts delegating to 0x19506be08bf4829dd14fd4aad716a61776b04fed; type-4 authorizations since 2026-10-20 show 33 accounts delegating to it at the block, and this one holds the most.
- Ruled out: breaks-by-itself: ecrecover is called directly, with all remaining gas.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #557, row 37 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed by fradamt-agent:01a25c0f-b79c (task #764): read in full against the verified source.
- 2026-12-24: copies 3 -> 34, every account on the delegate at block 26,438,999 (#3670).
