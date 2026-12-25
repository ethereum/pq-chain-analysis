---
id: payfromdelegate-dda4ceaa-7702-own-key-only
format: 2
title: PayfromDelegate account's signatures stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xdda4ceaaec0a690199c087bb21cc3be9943cefe7'
  name: PayfromDelegate
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x49202decb3be7b3cc14d9f83cc7bf270f33e8277#code
  proxy_of: null
  copies: 3
  family: '0xa22e947e0f6fb37244b7495eca4e3a6edefbf8275d9b818b1be2d839aae0ebba'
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
evidence_level: source
checks:
- id: deleg
  code: '0xdda4ceaaec0a690199c087bb21cc3be9943cefe7'
  is: delegation
  target: '0x49202decb3be7b3cc14d9f83cc7bf270f33e8277'
  says: the account's code is an EIP-7702 delegation to 0x49202dec
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0xdda4ceaaec0a690199c087bb21cc3be9943cefe7'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdda4ceaaec0a690199c087bb21cc3be9943cefe7'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: name
  source: '0x49202decb3be7b3cc14d9f83cc7bf270f33e8277'
  file: PayfromDelegate.sol
  has: contract PayfromDelegate {
  says: the verified logic is PayfromDelegate
  for:
  - name
  - what
  line: 6
- id: own
  source: '0x49202decb3be7b3cc14d9f83cc7bf270f33e8277'
  file: PayfromDelegate.sol
  has: if (digest.recover(signature) != address(this))
  says: a batch runs only with a signature that recovers to the account itself
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
  - action
  line: 40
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
- id: nonce90
  nonce: '0xdda4ceaaec0a690199c087bb21cc3be9943cefe7'
  at: 25942000
  is: 0
  says: the account's nonce was 0, 90 days before the block
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: executeOps, the only value path, requires the digest to recover to address(this) (PayfromDelegate.sol:40); no other entry point; delegation, nonce and balance checks ok"
  claims: "6e4928d190998abc118eabb4cf3dc0cc227706f5109faff472caf210b098d7e0"
related: []
---

## What happens

This account runs PayfromDelegate through an EIP-7702 delegation, which keeps working. A batch runs only with a signature that recovers to the account itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [verified logic](https://etherscan.io/address/0x49202decb3be7b3cc14d9f83cc7bf270f33e8277#code) runs a batch only when ECDSA recovers the account's own address.
- The [logic](https://etherscan.io/address/0x49202decb3be7b3cc14d9f83cc7bf270f33e8277#code) has no owner, stored key or unsigned path: only the account's own signature moves what it holds.
- The [account](https://etherscan.io/address/0xdda4ceaaec0a690199c087bb21cc3be9943cefe7) delegates to this logic, has nonce 1 and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to PayfromDelegate 0x49202decb3be7b3cc14d9f83cc7bf270f33e8277 (verified). executeOps (lines 27-56) runs a batch only when the digest's recovered signer equals address(this) (line 40); it is the only function that moves value. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending; it holds nothing priced, so the loss is its signatures.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 2 new accounts delegating to 0x49202decb3be7b3cc14d9f83cc7bf270f33e8277; type-4 authorizations since 2026-10-20 show 3 accounts delegating to it at the block, and this one holds the most.
- Ruled out: another key, owner or module: every signed path compares the recovered address with address(this) only.
- Ruled out: other entry points. The selectors are executeOps (own-key signature bound to address(this), chainid, calls, the internal nonce and the deadline) and receive (accepts funds, no auth); none bypasses the own-key check.
- In use: the nonce moved from 0 to 1 between 90 days before the block and the block (checks nonce90, nonce).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: confirmed on a second reading (#722): executeOps is the only path that moves value and needs the own key; the account's nonce moved in the last 90 days.
- 2026-12-09: judged from the verified source (task #557, row 15 of the post-snapshot proxy rows of #524).
- 2026-12-24: copies 2 -> 3, every account on the delegate at block 26,590,000 (#3670).
