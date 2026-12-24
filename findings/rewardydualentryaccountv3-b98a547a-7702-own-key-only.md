---
id: rewardydualentryaccountv3-b98a547a-7702-own-key-only
format: 2
title: RewardyDualEntryAccountV3 account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xb98a547a8806693313de017829631a3f27682de8'
  name: RewardyDualEntryAccountV3
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x3cf32d4d57e91e0a1c3658884040889dafbe5103#code
  proxy_of: null
  copies: 405
  family: '0xf89ccc4b2b6bc4d66571744cd67461578dee4f6ae421048188a291827a2e835a'
  upgradeable: null
  admin: null
value:
  usd: 4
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
  code: '0xb98a547a8806693313de017829631a3f27682de8'
  is: delegation
  target: '0x3cf32d4d57e91e0a1c3658884040889dafbe5103'
  says: the account's code is an EIP-7702 delegation to 0x3cf32d4d
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0xb98a547a8806693313de017829631a3f27682de8'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb98a547a8806693313de017829631a3f27682de8'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: xaut
  call: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb98a547a8806693313de017829631a3f27682de8'
  is: '1035'
  says: the account holds 0.001 XAUt
  for:
  - evidence-3
- id: name
  source: '0x3cf32d4d57e91e0a1c3658884040889dafbe5103'
  file: rwd.dual.entry.account.v3.sol
  has: contract RewardyDualEntryAccountV3 {
  says: the verified logic is RewardyDualEntryAccountV3
  for:
  - name
  - what
  line: 22
- id: uop
  source: '0x3cf32d4d57e91e0a1c3658884040889dafbe5103'
  file: rwd.dual.entry.account.v3.sol
  has: recovered != address(this));
  says: user operations count only when they recover to the account itself
  for:
  - evidence-1
  - what
  line: 285
- id: own
  source: '0x3cf32d4d57e91e0a1c3658884040889dafbe5103'
  file: rwd.dual.entry.account.v3.sol
  has: if (err != ECDSA.RecoverError.NoError || recovered != address(this)) {
  says: direct signed calls must recover to the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 345
- id: erc1271
  source: '0x3cf32d4d57e91e0a1c3658884040889dafbe5103'
  file: rwd.dual.entry.account.v3.sol
  has: 'return recovered == address(this) ? EIP1271_SUCCESS : EIP1271_FAILED;'
  says: its ERC-1271 answer accepts only the account's own key
  for:
  - evidence-2
  - what
  line: 520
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
  - notes
- id: epsig
  source: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  file: contracts/core/EntryPoint.sol
  line: 699
  has: revert FailedOp(opIndex, "AA24 signature error");
  says: the EntryPoint rejects an operation whose validation reports a failed signature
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
  note: "tools/verify_card.py, another model, from --prepare: userOps, executeWithAuthorization/Fee and ERC-1271 all require recovery to address(this) (rwd lines 285, 345, 520); execute/executeBatch EntryPoint-only; node facts ok"
  claims: "40c8a0a23af8bda0e844ad94c8a01665f21ba9ed86e7cfc8fd661c0e7007b1bc"
related: []
---

## What happens

This account runs RewardyDualEntryAccountV3 through an EIP-7702 delegation, which keeps working. Its user operations, signed calls and ERC-1271 answers count only for the account's own key. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0x3cf32d4d57e91e0a1c3658884040889dafbe5103#code) runs user operations and signed calls only when ECDSA recovers the account itself.
- Its [ERC-1271 answer](https://etherscan.io/address/0x3cf32d4d57e91e0a1c3658884040889dafbe5103#code) accepts only the account's own key; no owner or stored key exists.
- The [account](https://etherscan.io/address/0xb98a547a8806693313de017829631a3f27682de8) delegates to this logic, has nonce 1 and holds 0 ETH and 0.001 XAUt.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to RewardyDualEntryAccountV3 0x3cf32d4d57e91e0a1c3658884040889dafbe5103 (verified). validateUserOp accepts a user operation only when it recovers to address(this) (line 285); executeWithAuthorization and executeWithFee go through _verifyAndExecute, which requires the same (line 345); execute and executeBatch run only for the EntryPoint (line 124); isValidSignature compares with address(this) (line 520). As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 13 new accounts delegating to 0x3cf32d4d57e91e0a1c3658884040889dafbe5103; type-4 authorizations since 2026-10-20 show 74 accounts delegating to it at the block, and this one holds the most.
- Ruled out: another key, owner or module: every signed path compares the recovered address with address(this) only.
- Ruled out: an EntryPoint path without the own key: EntryPoint 0x4337...f108 (the account's own ENTRY_POINT) calls validateUserOp (EntryPoint.sol line 583) and rejects an operation whose validation fails (line 699); execute and executeBatch run only after that, gated onlyEP.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #557, row 1 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): the EntryPoint path validates with the own key only.
- 2026-12-24: copies 13 -> 405, every account on the delegate at block 26,438,999 (#3670).
