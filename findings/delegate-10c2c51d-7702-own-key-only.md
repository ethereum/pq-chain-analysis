---
id: delegate-10c2c51d-7702-own-key-only
format: 2
title: Delegate account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x10c2c51d1e1f4c8afef00a5958f852fad0c9024f'
  name: Delegate
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x5884bff4876c979271e65d2fea8d0cf3bf6e6ccc#code
  proxy_of: null
  copies: 185
  family: '0xa47d976c71f983eaaf26bbf15b68d09409fa72f167b4cd783b5a48ac959f5af3'
  upgradeable: null
  admin: null
value:
  usd: 125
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
  code: '0x10c2c51d1e1f4c8afef00a5958f852fad0c9024f'
  is: delegation
  target: '0x5884bff4876c979271e65d2fea8d0cf3bf6e6ccc'
  says: the account's code is an EIP-7702 delegation to 0x5884bff4
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x10c2c51d1e1f4c8afef00a5958f852fad0c9024f'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x10c2c51d1e1f4c8afef00a5958f852fad0c9024f'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x10c2c51d1e1f4c8afef00a5958f852fad0c9024f'
  is: '124768677'
  says: the account holds 125 USDC
  for:
  - evidence-3
- id: name
  source: '0x5884bff4876c979271e65d2fea8d0cf3bf6e6ccc'
  file: Delegate.sol
  has: contract Delegate {
  says: the verified logic is Delegate
  for:
  - name
  - what
  line: 24
- id: own
  source: '0x5884bff4876c979271e65d2fea8d0cf3bf6e6ccc'
  file: Delegate.sol
  has: if (recovered != address(this)) {
  says: a signed intent must recover to the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 115
- id: self
  source: '0x5884bff4876c979271e65d2fea8d0cf3bf6e6ccc'
  file: Delegate.sol
  has: 'if (msg.sender != address(this)) revert InvalidAuthority({actual: msg.sender, expected: address(this)});'
  says: the unsigned batch runs only when the account calls itself
  for:
  - evidence-2
  - what
  line: 191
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
  note: "tools/verify_card.py, another model, from --prepare: execute(intent) requires ECDSA recovery == address(this) over all batch hashes (Delegate.sol:114-115); selfExecute self-only (line 191); 125 USDC confirmed"
  claims: "047c5e87e8dd8e6116e39fa6e199c03a00db16c33afe33fc561c44e0246a26f8"
related: []
---

## What happens

This account runs Delegate through an EIP-7702 delegation, which keeps working. A call runs only with a signature that recovers to the account itself, or when it calls itself. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0x5884bff4876c979271e65d2fea8d0cf3bf6e6ccc#code) runs signed intents only when ECDSA recovers the account's own address.
- Its [unsigned batch](https://etherscan.io/address/0x5884bff4876c979271e65d2fea8d0cf3bf6e6ccc#code) runs only when the account calls itself; no owner or stored key exists.
- The [account](https://etherscan.io/address/0x10c2c51d1e1f4c8afef00a5958f852fad0c9024f) delegates to this logic, has nonce 1 and holds 0 ETH and 125 USDC.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to Delegate 0x5884bff4876c979271e65d2fea8d0cf3bf6e6ccc (verified). execute(intent) requires every intent's signature to recover to address(this) (lines 114-116); selfExecute requires msg.sender == address(this) (line 191). As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 3 new accounts delegating to 0x5884bff4876c979271e65d2fea8d0cf3bf6e6ccc; type-4 authorizations since 2026-10-20 show 119 accounts delegating to it at the block, and this one holds the most.
- Ruled out: another key, owner or module: every signed path compares the recovered address with address(this) only.
- Ruled out: other entry points. The selectors are execute (own-key signature), normalizeIntentAndComputeHash (pure, computes a hash only), selfExecute (msg.sender == address(this) only), isChainBatchProcessed (view), fallback and receive (accept funds, no auth); none bypasses the own-key or self check.
- In use: it holds 125 USDC.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: confirmed on a second reading (#722): every value-moving path needs the own key or a call from the account itself; it holds USDC.
- 2026-12-09: judged from the verified source (task #557, row 47 of the post-snapshot proxy rows of #524).
- 2026-12-24: copies 3 -> 185, every account on the delegate at block 26,438,999 (#3670).
