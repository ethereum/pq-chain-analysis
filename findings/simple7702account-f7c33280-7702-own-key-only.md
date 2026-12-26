---
id: simple7702account-f7c33280-7702-own-key-only
format: 2
title: Simple7702Account account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xf7c332800316e358b283d548b46e47abde293999'
  name: Simple7702Account
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x4cd241e8d1510e30b2076397afc7508ae59c66c9#code
  proxy_of: null
  copies: 524
  family: '0xeadc54d776b3a81850d2819c6f36dc02eb57b0f80c3e61b36691270b8b72d24b'
  upgradeable: null
  admin: null
value:
  usd: 22602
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
  code: '0xf7c332800316e358b283d548b46e47abde293999'
  is: delegation
  target: '0x4cd241e8d1510e30b2076397afc7508ae59c66c9'
  says: the account's code is an EIP-7702 delegation to 0x4cd241e8
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0xf7c332800316e358b283d548b46e47abde293999'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf7c332800316e358b283d548b46e47abde293999'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf7c332800316e358b283d548b46e47abde293999'
  is: '22603780986'
  says: the account holds 22,604 USDC
  for:
  - evidence-3
- id: name
  source: '0x4cd241e8d1510e30b2076397afc7508ae59c66c9'
  file: Simple7702Account.sol
  has: contract Simple7702Account is BaseAccount, IERC165, IERC1271, ERC1155Holder, ERC721Holder {
  says: the verified logic is Simple7702Account
  for:
  - name
  - what
  line: 16
- id: own
  source: '0x4cd241e8d1510e30b2076397afc7508ae59c66c9'
  file: Simple7702Account.sol
  has: return ECDSA.recover(hash, signature) == address(this);
  says: a signature is valid only when ECDSA recovers the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 40
- id: uop
  source: '0x4cd241e8d1510e30b2076397afc7508ae59c66c9'
  file: Simple7702Account.sol
  has: 'return _checkSignature(userOpHash, userOp.signature) ? SIG_VALIDATION_SUCCESS : SIG_VALIDATION_FAILED;'
  says: user operations are validated with that own-key check
  for:
  - evidence-1
  - what
  line: 32
- id: erc1271
  source: '0x4cd241e8d1510e30b2076397afc7508ae59c66c9'
  file: Simple7702Account.sol
  has: 'return _checkSignature(hash, signature) ? this.isValidSignature.selector : bytes4(0xffffffff);'
  says: the ERC-1271 answer uses the same own-key check
  for:
  - evidence-1
  - what
  line: 36
- id: self
  source: '0x4cd241e8d1510e30b2076397afc7508ae59c66c9'
  file: Simple7702Account.sol
  has: msg.sender == address(this) ||
  says: execute runs only for the account itself or the EntryPoint
  for:
  - evidence-2
  - what
  lines:
  - 45
  - 46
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
- id: epval
  source: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  file: contracts/core/EntryPoint.sol
  line: 583
  has: abi.encodeCall(IAccount.validateUserOp
  says: the EntryPoint asks the account's validateUserOp before it runs an operation
  for:
  - what
  - evidence-2
  - notes
- id: epsig
  source: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  file: contracts/core/EntryPoint.sol
  line: 699
  has: revert FailedOp(opIndex, "AA24 signature error");
  says: the EntryPoint rejects an operation whose validation reports a failed signature
  for:
  - what
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: _checkSignature recovers only address(this) (Simple7702Account.sol:40) for userOps and ERC-1271; execute only self or EntryPoint (45-46); 22,604 USDC on node"
  claims: "43b3a55a6c7aec7de46a3ed02be7f8c10e07df93da889782833ce23b6194efc0"
related: []
---

## What happens

This account runs Simple7702Account through an EIP-7702 delegation, which keeps working. It accepts user operations and ERC-1271 requests only when they recover to the account itself. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0x4cd241e8d1510e30b2076397afc7508ae59c66c9#code) validates user operations and ERC-1271 requests only when ECDSA recovers the account itself.
- Its [execute](https://etherscan.io/address/0x4cd241e8d1510e30b2076397afc7508ae59c66c9#code) runs only for the account itself or the EntryPoint; no owner or stored key stands beside the own key.
- The [account](https://etherscan.io/address/0xf7c332800316e358b283d548b46e47abde293999) delegates to this logic, has nonce 1 and holds 0 ETH and 22,604 USDC.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to Simple7702Account 0x4cd241e8d1510e30b2076397afc7508ae59c66c9 (verified). _checkSignature (line 40) returns ECDSA.recover(hash, signature) == address(this); user operations (line 32) and isValidSignature (line 36) use it, and execute and executeBatch require msg.sender to be the account or the EntryPoint (45-46). No owner, stored key or module stands beside the own key. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 143 new accounts delegating to 0x4cd241e8d1510e30b2076397afc7508ae59c66c9; type-4 authorizations since 2026-10-20 show 391 accounts delegating to it at the block, and this one holds the most.
- Ruled out: another key, owner or module: _checkSignature compares with address(this) only.
- Ruled out: breaks-by-itself: OpenZeppelin ECDSA.recover forwards all gas to the precompile.
- Ruled out: an EntryPoint path without the own key: EntryPoint 0x4337...f108 (the account's own entryPoint()) calls validateUserOp (EntryPoint.sol line 583) and rejects an operation whose signature check fails (line 699).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #557, row 39 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): the EntryPoint path validates with the own key only.
- 2026-12-24: copies 143 -> 524, every account on the delegate at block 26,590,000 (#3670).
