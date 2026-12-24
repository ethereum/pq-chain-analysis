---
id: puffie7702delegatev1-de421d37-7702-own-key-only
format: 2
title: Puffie7702DelegateV1 account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xde421d376e373ab048d5409300ff16298e034bd6'
  name: Puffie7702DelegateV1
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xa09d0df9bbe050462c1ab6e7c5fd8b39414276d1#code
  proxy_of: null
  copies: 4
  family: '0x658222615ce4a7f39d9c5f13c5ba3e78f5eaa95480af22af7018e9aab19bf623'
  upgradeable: null
  admin: null
value:
  usd: 3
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
  code: '0xde421d376e373ab048d5409300ff16298e034bd6'
  is: delegation
  target: '0xa09d0df9bbe050462c1ab6e7c5fd8b39414276d1'
  says: the account's code is an EIP-7702 delegation to 0xa09d0df9
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0xde421d376e373ab048d5409300ff16298e034bd6'
  is: 41
  says: the account's nonce is 41
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xde421d376e373ab048d5409300ff16298e034bd6'
  is: '272323990270815'
  says: the account holds 0.0003 ETH
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xde421d376e373ab048d5409300ff16298e034bd6'
  is: '1220605'
  says: the account holds 1.22 USDT
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xde421d376e373ab048d5409300ff16298e034bd6'
  is: '1095926'
  says: the account holds 1.1 USDC
  for:
  - evidence-3
- id: name
  source: '0xa09d0df9bbe050462c1ab6e7c5fd8b39414276d1'
  file: Puffie7702DelegateV1.sol
  has: contract Puffie7702DelegateV1 {
  says: the verified logic is Puffie7702DelegateV1
  for:
  - name
  - what
  line: 11
- id: own
  source: '0xa09d0df9bbe050462c1ab6e7c5fd8b39414276d1'
  file: Puffie7702DelegateV1.sol
  has: if (_recover(_hashTypedData(structHash), signature) != address(this)) revert InvalidSignature();
  says: an execution needs a signature that recovers to the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 133
- id: sponsor
  source: '0xa09d0df9bbe050462c1ab6e7c5fd8b39414276d1'
  file: Puffie7702DelegateV1.sol
  has: if (msg.sender != sponsor || !puffieSponsorRegistry.isSponsor(sponsor)) revert InvalidSponsor();
  says: only a registered sponsor may submit it
  for:
  - evidence-2
  - what
  line: 110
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
- id: ivt
  source: '0xa09d0df9bbe050462c1ab6e7c5fd8b39414276d1'
  file: Puffie7702DelegateV1.sol
  has: hashes[i] = keccak256(
  says: every call's target, value, data and gasLimit is bound into the signed digest
  for:
  - notes
  lines: [157, 159]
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
  note: "tools/verify_card.py, another model, from --prepare: execute, the only value path, needs a signature recovering to address(this) (Puffie7702DelegateV1.sol:133); the sponsor only submits; holdings match the node"
  claims: "01aac76d74ef9d9ca2a7407b1340832476ff49cabf6c9101ea5d2048e483b93b"
related: []
---

## What happens

This account runs Puffie7702DelegateV1 through an EIP-7702 delegation, which keeps working. Its calls run only when a registered sponsor submits a signature that recovers to the account itself. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0xa09d0df9bbe050462c1ab6e7c5fd8b39414276d1#code) runs calls only when ecrecover returns the account's own address.
- Its [execute](https://etherscan.io/address/0xa09d0df9bbe050462c1ab6e7c5fd8b39414276d1#code) is open only to registered sponsors; no owner or unsigned path exists.
- The [account](https://etherscan.io/address/0xde421d376e373ab048d5409300ff16298e034bd6) delegates to this logic, has nonce 41 and holds 0.0003 ETH, 1.22 USDT and 1.1 USDC.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to Puffie7702DelegateV1 0xa09d0df9bbe050462c1ab6e7c5fd8b39414276d1 (verified). execute (lines 99-150) runs only for a sponsor the registry lists (line 110) and only when the signature recovers to address(this) (line 133); it is the only function that moves value. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 1 new accounts delegating to 0xa09d0df9bbe050462c1ab6e7c5fd8b39414276d1; type-4 authorizations since 2026-10-20 show 2 accounts delegating to it at the block, and this one holds the most.
- Ruled out: another key, owner or module: every signed path compares the recovered address with address(this) only.
- Ruled out: other entry points. The selectors are execute (sponsor-gated and own-key signed, with every call's target, value, data and gasLimit hashed into the EIP-712 digest the sponsor only relays), executionNonce and hashExecution (views), and receive (accepts funds, no auth); none bypasses the own-key check.
- In use: it holds 0.0003 ETH, 1.22 USDT and 1.1 USDC.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: confirmed on a second reading (#722): execute binds every call's terms into the digest the own key must sign; the sponsor only relays. The account holds ETH, USDT and USDC.
- 2026-12-09: judged from the verified source (task #557, row 88 of the post-snapshot proxy rows of #524).
- 2026-12-24: copies 1 -> 4, every account on the delegate at block 26,438,999 (#3670), and this one, which joined later.
