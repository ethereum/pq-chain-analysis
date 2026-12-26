---
id: basiceoabatchexecutor-447a09bf-7702-own-key-only
format: 2
title: BasicEOABatchExecutor account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x447a09bfe895c069068fbbf9372c71ecb114df55'
  name: BasicEOABatchExecutor
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x00000000bebedb7c30ee418158e26e31a5a8f3e2#code
  proxy_of: null
  copies: 9
  family: '0x43c27e6a126707b16e9796afbb5ae7fc5696ed3972dbea9cde589b8ff490b95f'
  upgradeable: null
  admin: null
value:
  usd: 83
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
  code: '0x447a09bfe895c069068fbbf9372c71ecb114df55'
  is: delegation
  target: '0x00000000bebedb7c30ee418158e26e31a5a8f3e2'
  says: the account's code is an EIP-7702 delegation to 0x00000000
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x447a09bfe895c069068fbbf9372c71ecb114df55'
  is: 14
  says: the account's nonce is 14
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x447a09bfe895c069068fbbf9372c71ecb114df55'
  is: '58523692059443305'
  says: the account holds 0.0585 ETH
  for:
  - evidence-3
- id: name
  source: '0x00000000bebedb7c30ee418158e26e31a5a8f3e2'
  file: BasicEOABatchExecutor.sol
  has: contract BasicEOABatchExecutor is ERC7821 {
  says: the verified logic is BasicEOABatchExecutor
  for:
  - name
  - what
  line: 9
- id: self
  source: '0x00000000bebedb7c30ee418158e26e31a5a8f3e2'
  file: 'lib/solady/src/accounts/ERC7821.sol'
  has: require(msg.sender == address(this));
  says: a batch with no opData runs only when the account calls itself
  for:
  - evidence-2
  - what
  line: 127
- id: own
  source: '0x00000000bebedb7c30ee418158e26e31a5a8f3e2'
  file: BasicEOABatchExecutor.sol
  has: bool success = ECDSA.recoverCalldata(hash, signature) == address(this);
  says: its ERC-1271 answer is yes only for a signature by the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 23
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
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature recovers only address(this) (BasicEOABatchExecutor.sol:23); ERC7821 execute needs msg.sender==this, opData reverts (ERC7821.sol:127); delegation, balance confirmed"
  claims: "7690dcd35fd0b741465c545d6749db7e56cba9b4728505c874808287cb05a9fa"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (1 to 9) and family changed: every account on the delegate at the card's block by XATU's code changes, each read on the node; the note naming the old count follows it."
  claims: "661e4a875c443f1b0b018c7857715f6bcbda1b3bceb4dfa3e811db9fb258ef38"
related: []
---

## What happens

This account runs BasicEOABatchExecutor through an EIP-7702 delegation, which keeps working. It answers ERC-1271 only for its own key, and runs a batch only when it calls itself. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0x00000000bebedb7c30ee418158e26e31a5a8f3e2#code) answers ERC-1271 requests only for signatures that recover the account itself.
- Its [batch execute](https://etherscan.io/address/0x00000000bebedb7c30ee418158e26e31a5a8f3e2#code) runs only when the account calls itself; no owner or stored key exists.
- The [account](https://etherscan.io/address/0x447a09bfe895c069068fbbf9372c71ecb114df55) delegates to this logic, has nonce 14 and holds 0.0585 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to BasicEOABatchExecutor 0x00000000bebedb7c30ee418158e26e31a5a8f3e2 (verified). isValidSignature (lines 17-30) answers yes only when ECDSA recovers address(this) (line 23). Its ERC7821 execute runs a batch only when the account calls itself; any opData reverts. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 1 new accounts delegating to 0x00000000bebedb7c30ee418158e26e31a5a8f3e2; XATU's code changes show 9 accounts on it at the block, and this one holds the most ETH.
- Ruled out: another key, owner or module: every signed path compares the recovered address with address(this) only.
- Ruled out (#722): an entry point or opData signer: the ERC7821 execute reverts on any opData and runs only when msg.sender is the account.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #557, row 30 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): execute runs only for the account itself and isValidSignature recovers address(this) only; the account holds ETH.
- 2026-12-24: copies 1 -> 9, every account on the delegate at block 26,590,000 (#3670).
