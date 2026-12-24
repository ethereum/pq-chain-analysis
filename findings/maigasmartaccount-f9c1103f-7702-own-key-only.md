---
id: maigasmartaccount-f9c1103f-7702-own-key-only
format: 2
title: MaigaSmartAccount account's signatures stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xf9c1103fbcfa84d195e892aa6373b3b4fbb26ef1'
  name: MaigaSmartAccount
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x114d1acf57133235acfb46d4d802c3edbedc36d0#code
  proxy_of: null
  copies: 18
  family: '0xca3a4e2f70c0fd2df5f1d771a07e9d82a6ec81f7e4f902322a43dcacb9706776'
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
  code: '0xf9c1103fbcfa84d195e892aa6373b3b4fbb26ef1'
  is: delegation
  target: '0x114d1acf57133235acfb46d4d802c3edbedc36d0'
  says: the account's code is an EIP-7702 delegation to 0x114d1acf
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0xf9c1103fbcfa84d195e892aa6373b3b4fbb26ef1'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf9c1103fbcfa84d195e892aa6373b3b4fbb26ef1'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: name
  source: '0x114d1acf57133235acfb46d4d802c3edbedc36d0'
  file: MaigaSmartAccount.sol
  has: contract MaigaSmartAccount is ERC721Holder, ERC1155Holder {
  says: the verified logic is MaigaSmartAccount
  for:
  - name
  - what
  line: 9
- id: own
  source: '0x114d1acf57133235acfb46d4d802c3edbedc36d0'
  file: MaigaSmartAccount.sol
  has: if (ethSignedHash.recover(signature) != address(this)) {
  says: a call runs only with a signature that recovers to the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 84
- id: single
  source: '0x114d1acf57133235acfb46d4d802c3edbedc36d0'
  file: MaigaSmartAccount.sol
  has: _validateSignature(hash, signature);
  says: execute checks that signature
  for:
  - evidence-1
  - what
  line: 35
- id: batch
  source: '0x114d1acf57133235acfb46d4d802c3edbedc36d0'
  file: MaigaSmartAccount.sol
  has: _validateSignature(hash, signature);
  says: executeBatch checks that signature
  for:
  - evidence-2
  - what
  line: 70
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
  nonce: '0xf9c1103fbcfa84d195e892aa6373b3b4fbb26ef1'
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
  note: "tools/verify_card.py, another model, from --prepare: execute and executeBatch both require recovery == address(this) (MaigaSmartAccount.sol:84); no owner or unsigned path; holds 0 ETH"
  claims: "1e6863fd50531ed0cf79de1eca7c8bac5fc0f2dd0e98bb48a69a05cee9207ba6"
related: []
---

## What happens

This account runs MaigaSmartAccount through an EIP-7702 delegation, which keeps working. Its calls run only with a signature that recovers to the account itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [verified logic](https://etherscan.io/address/0x114d1acf57133235acfb46d4d802c3edbedc36d0#code) runs a call only when ECDSA recovers the account's own address.
- Its [batch path](https://etherscan.io/address/0x114d1acf57133235acfb46d4d802c3edbedc36d0#code) uses the same check; no owner, stored key or unsigned path exists.
- The [account](https://etherscan.io/address/0xf9c1103fbcfa84d195e892aa6373b3b4fbb26ef1) delegates to this logic, has nonce 1 and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to MaigaSmartAccount 0x114d1acf57133235acfb46d4d802c3edbedc36d0 (verified). execute and executeBatch (lines 18-80) call _validateSignature, which reverts unless the eth-signed hash recovers to address(this) (line 84). No other function moves value. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending; it holds nothing priced, so the loss is its signatures.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 2 new accounts delegating to 0x114d1acf57133235acfb46d4d802c3edbedc36d0; type-4 authorizations since 2026-10-20 show 5 accounts delegating to it at the block, and this one holds the most.
- Ruled out: another key, owner or module: every signed path compares the recovered address with address(this) only.
- Ruled out: other entry points. The selectors are execute and executeBatch (own-key signature bound to chainid, address(this), nonce, target, value and data) and receive (accepts funds, no auth); none bypasses the own-key check.
- In use: the nonce moved from 0 to 1 between 90 days before the block and the block (checks nonce90, nonce).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: confirmed on a second reading (#722): every call needs the own key over a hash bound to the account, chainid and nonce; the account's nonce moved in the last 90 days.
- 2026-12-09: judged from the verified source (task #557, row 32 of the post-snapshot proxy rows of #524).
- 2026-12-24: copies 2 -> 18, every account on the delegate at block 26,590,000 (#3670).
