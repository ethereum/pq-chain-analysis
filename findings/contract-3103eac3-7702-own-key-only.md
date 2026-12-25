---
id: contract-3103eac3-7702-own-key-only
format: 2
title: Wallet7702 account's own-key logic stops if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3103eac3008efe93975bf3ee5ca46c8376f792a3'
  code: verified
  code_url: https://etherscan.io/address/0xb9bc78efbbd78170f51f0672310fea8e3b7e25c0#code
  copies: 2
  family: '0xd527a5b437a8166c2010c5c4d72f7ee0bf9e37acd2a847dadefefbfbd9ac61eb'
value:
  usd: 1211
  whose: users
  basis: held
activity:
  txs_90d: 8
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the ETH and USDC out, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x3103eac3008efe93975bf3ee5ca46c8376f792a3'
  is: delegation
  target: '0xb9bc78efbbd78170f51f0672310fea8e3b7e25c0'
  says: the account's code is an EIP-7702 delegation to 0xb9bc78ef
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x3103eac3008efe93975bf3ee5ca46c8376f792a3'
  is: 15
  says: the account's nonce is 15
  for:
  - evidence-2
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3103eac3008efe93975bf3ee5ca46c8376f792a3'
  is: '30310555319347472'
  says: the account holds about 0.0303 ETH
  for:
  - evidence-2
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3103eac3008efe93975bf3ee5ca46c8376f792a3'
  is: '1156894708'
  says: the account holds about 1,157 USDC
  for:
  - evidence-2
  - what
- id: name
  source: '0xb9bc78efbbd78170f51f0672310fea8e3b7e25c0'
  file: src/Wallet7702.sol
  line: 13
  has: contract Wallet7702 is ERC7821 {
  says: the verified logic is Wallet7702
  for:
  - what
- id: auth
  source: '0xb9bc78efbbd78170f51f0672310fea8e3b7e25c0'
  file: src/Wallet7702.sol
  line: 59
  has: if (msg.sender != address(this) && (msg.sender != RECOVERER || address(this) != SELF)) {
  says: a batch runs only for the account itself, or the recoverer on the deployment alone
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0xb9bc78efbbd78170f51f0672310fea8e3b7e25c0'
  file: src/Wallet7702.sol
  line: 176
  has: ECDSA.tryRecoverCalldata(hash, signature) == address(this)
  says: the ERC-1271 answer is yes only for a signature that recovers the account itself
  for:
  - evidence-1
  - justification
  - what
- id: entry
  source: '0xb9bc78efbbd78170f51f0672310fea8e3b7e25c0'
  file: dependencies/solady-0.1.26/src/accounts/ERC7821.sol
  line: 101
  has: _execute(mode, executionData, calls, opData);
  says: execute reaches the gated _execute
  for:
  - evidence-1
  - what
- id: batch
  source: '0xb9bc78efbbd78170f51f0672310fea8e3b7e25c0'
  file: dependencies/solady-0.1.26/src/accounts/ERC7821.sol
  line: 166
  has: execute(mode, batch);
  says: batch-of-batches calls execute again, so it meets the same gate
  for:
  - what
- id: owner-acct
  call: '0x3103eac3008efe93975bf3ee5ca46c8376f792a3'
  fn: owner()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: 'in the account the recoverer has no say: owner() is zero'
  for:
  - notes
- id: owner-impl
  call: '0xb9bc78efbbd78170f51f0672310fea8e3b7e25c0'
  fn: owner()(address)
  args: []
  is: '0xC00941753fDEA2afFd85AD75095fAba2D1Cf3661'
  says: on the deployment itself the recoverer is owner
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3103eac3, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Wallet7702 account''s own-key logic stops if it moves to real code. This account runs Wallet7702
    through an EIP-7702 delegation, which keeps working. The wallet runs a batch only when the account itself calls
    it, and its ERC-1271 answer is yes only for the account''s own key. As real code the account could not sign
    or send, locking its ETH and USDC. Filed INFORMATIONAL PQ-20 (7702-own-key-only), impact funds-locked, whose
    None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Wallet7702 gates execute to msg.sender==address(this) (line 59) and ERC-1271 to a recovery equal to address(this) (line 176); the account delegates to it, so only the own key works."
  claims: "c9af74da0df03086be7fd7c4b36b764379996d109b91e838cca70471d12ff637"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 2, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "b8a71ba7b259c79558adec32d80cc6a5350a7f472be205c27939a7d0ff661a86"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only value.whose is new: the account is an EOA whose nonce is 15 and whose batches and signatures need its own key, so what it holds is that holder's."
  claims: "1713c17630478d6f61df20844e17136e34356b16b2d4eee8789228843621ab42"
related: []
---

## What happens

This account runs Wallet7702 through an EIP-7702 delegation, which keeps working. The wallet runs a batch only when the account itself calls it, and its ERC-1271 answer is yes only for the account's own key. As real code the account could not sign or send, locking its ETH and USDC.

## Evidence

- [Wallet7702](https://etherscan.io/address/0xb9bc78efbbd78170f51f0672310fea8e3b7e25c0#code) runs a batch only for the account itself, and answers ERC-1271 yes only for the account's own key.
- The [account](https://etherscan.io/address/0x3103eac3008efe93975bf3ee5ca46c8376f792a3) delegates to it, has nonce 15 and holds 0.0303 ETH and about 1,157 USDC.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to Wallet7702 0xb9bc78ef (verified, Solady 0.1.26 ERC7821). execute (ERC7821.sol) reaches _execute, which Wallet7702 overrides (line 58): it reverts unless msg.sender is the account itself, or the hard-coded recoverer on the deployment only (address(this) == SELF), so for a delegating account only the account itself may run a batch. Batch-of-batches re-enters execute, so it passes the same gate. isValidSignature (line 175) answers yes only when Solady's tryRecoverCalldata, which calls ecrecover with all gas, returns the account itself. No stored key, no admin, no other signature path. As a delegation the account recovers under EIP-8151; as real code its own address recovers nothing and EIP-3607 stops its transactions, so ETH and USDC would be locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 accounts delegate to this code.
- Ruled out: a stored key or admin that could sign for the account: the wallet has no storage (the recoverer acts only on the deployment, where address(this) == SELF).
- Ruled out: a fixed gas amount for ecrecover: Solady passes all gas, so nothing breaks by the gas change itself.
- Ruled out: another path to move value: every entry runs through _execute, and batch-of-batches calls execute again.
- Ruled out: the account's use: its nonce is 15 and a transaction to it ran in block 26,438,949, so it is in use.
- Ruled out: two other addresses run the same code; each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 3 -> 2, every account on the delegate at block 26,438,999 (#3670).
- 2026-12-24: `value.whose` filled: the account is a plain key holder's, which only that key can move (#3670).
