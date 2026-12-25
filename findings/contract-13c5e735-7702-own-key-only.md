---
id: contract-13c5e735-7702-own-key-only
format: 2
title: Account's funds lock if it takes RewardyDualEntryAccountV3 logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x13c5e7359885cacaced63dfdd45a4c999f613c40'
  code: verified
  code_url: https://etherscan.io/address/0x3cf32d4d57e91e0a1c3658884040889dafbe5103#code
  copies: 405
  family: '0xf89ccc4b2b6bc4d66571744cd67461578dee4f6ae421048188a291827a2e835a'
value:
  usd: 1942
  whose: users
  basis: held
activity:
  txs_90d: 4
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0x13c5e7359885cacaced63dfdd45a4c999f613c40'
  is: delegation
  target: '0x3cf32d4d57e91e0a1c3658884040889dafbe5103'
  says: the account's code is an EIP-7702 delegation to the verified RewardyDualEntryAccountV3 logic
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x13c5e7359885cacaced63dfdd45a4c999f613c40'
  is: 22
  says: 'the account has sent 22 transactions: an EOA in use'
  for:
  - evidence-3
  - whose
- id: selftx
  tx: '0x7d234ccbbec74e449f2ef59f0e9f4decab2105f9c373972e8767f625b5349067'
  to: '0x111111125421ca6dc452d289314280a0f8842a65'
  ok: true
  says: the account itself sent a swap to the 1inch router, which succeeded
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x13c5e7359885cacaced63dfdd45a4c999f613c40'
  is: '219801679528790823'
  says: the account holds 0.22 ETH
  for:
  - evidence-3
- id: xaut
  call: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  fn: balanceOf(address)(uint256)
  args:
  - '0x13c5e7359885cacaced63dfdd45a4c999f613c40'
  is: '223738'
  says: the account holds 0.223738 XAUt (6 decimals)
  for:
  - evidence-3
- id: contract
  source: '0x3cf32d4d57e91e0a1c3658884040889dafbe5103'
  file: contracts/rwd.dual.entry.account.v3.sol
  line: 22
  has: contract RewardyDualEntryAccountV3 {
  says: the verified logic is RewardyDualEntryAccountV3
  for:
  - what
- id: ownkey
  source: '0x3cf32d4d57e91e0a1c3658884040889dafbe5103'
  file: contracts/rwd.dual.entry.account.v3.sol
  lines:
  - 341
  - 347
  has: recovered != address(this)
  says: a signed batch reverts unless the signature recovers to the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ownkey4337
  source: '0x3cf32d4d57e91e0a1c3658884040889dafbe5103'
  file: contracts/rwd.dual.entry.account.v3.sol
  lines:
  - 280
  - 285
  has: recovered != address(this));
  says: a user operation fails validation unless the signature recovers to the account itself
  for:
  - evidence-1
  - what
- id: own1271
  source: '0x3cf32d4d57e91e0a1c3658884040889dafbe5103'
  file: contracts/rwd.dual.entry.account.v3.sol
  line: 520
  has: 'return recovered == address(this) ? EIP1271_SUCCESS : EIP1271_FAILED;'
  says: the ERC-1271 answer succeeds only for the account's own key
  for:
  - evidence-2
  - what
- id: onlyep
  source: '0x3cf32d4d57e91e0a1c3658884040889dafbe5103'
  file: contracts/rwd.dual.entry.account.v3.sol
  lines:
  - 123
  - 124
  has: if (msg.sender != address(ENTRY_POINT)) revert OnlyEntryPoint();
  says: execute and executeBatch run only for the EntryPoint, after validateUserOp
  for:
  - evidence-2
  - what
- id: storage
  source: '0x3cf32d4d57e91e0a1c3658884040889dafbe5103'
  file: contracts/rwd.dual.entry.account.v3.sol
  lines:
  - 65
  - 69
  has: uint256 nonce4337;
  says: the storage holds two nonces and a lock, no key
  for:
  - action
  - evidence-2
  - what
- id: plain
  call: '0x13c5e7359885cacaced63dfdd45a4c999f613c40'
  fn: executeWithAuthorization((address,uint256,bytes)[],uint256,bytes)()
  args:
  - []
  - '99999999999'
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x8baa579f'
  says: a batch without the account's signature reverts InvalidSignature
  for:
  - evidence-1
- id: selfexec
  call: '0x13c5e7359885cacaced63dfdd45a4c999f613c40'
  fn: execute(address,uint256,bytes)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0'
  - 0x
  from: '0x13c5e7359885cacaced63dfdd45a4c999f613c40'
  reverts_with: '0xbd07c551'
  says: 'even the account itself cannot call execute: it reverts OnlyEntryPoint'
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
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
- who: r-13c5e735, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account delegating to RewardyDualEntryAccountV3: every signed path accepts only the
    account''s own key, so its 0.22 ETH and XAUt lock if it takes this logic as real code. INFORMATIONAL PQ-20 notice.
    The family replay of another account is not cited. Refuter agreed.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every signed path (lines 280-285, 341-347, 520) recovers only to address(this), execute is EntryPoint-only, storage holds no key; delegation and balances re-read ok."
  claims: "1065cf809dfd77b084da6b857ebe0133f283f5b019a9f7a3fa627a01e82daa55"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 405, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "aa6af432dfcf8b6f1e272fbf80f391db3ab8e27eae56c044b7c276995116b6bd"
related: []
---

## What happens

This account runs RewardyDualEntryAccountV3 logic by an EIP-7702 delegation, which keeps working. Every signed path accepts only the account's own key, and the logic stores no other. As real code it could not sign, and EIP-3607 stops it sending: funds lock.

## Evidence

- [executeWithAuthorization and validateUserOp](https://etherscan.io/address/0x3cf32d4d57e91e0a1c3658884040889dafbe5103#code) accept a signature only when it recovers to the account itself.
- The [logic](https://etherscan.io/address/0x3cf32d4d57e91e0a1c3658884040889dafbe5103#code) stores only nonces and a lock; execute needs the EntryPoint, and its ERC-1271 answer needs the same key.
- The [account](https://etherscan.io/address/0x13c5e7359885cacaced63dfdd45a4c999f613c40) delegates to it, holds 0.22 ETH and 0.22 XAUt, and has sent 22 transactions.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 22) whose code is the EIP-7702 indicator to RewardyDualEntryAccountV3 at 0x3cf3...5103 (verified, not a proxy). executeWithAuthorization and executeWithFee are callable by anyone; _verifyAndExecute builds an EIP-712 digest over the calls, fee, stored nonce and deadline, and reverts InvalidSignature unless ECDSA.tryRecover returns address(this) (line 345). validateUserOp (EntryPoint only) marks the operation failed unless the recovery returns address(this) (lines 284-285); execute and executeBatch run only for the EntryPoint (onlyEP, lines 123-124), so they too need that signature. isValidSignature answers success only when the recovery returns address(this) (line 520). The storage struct holds two nonces and a reentrancy flag (lines 65-69); the immutables are the EntryPoint and a pause beacon, neither a key. Under EIP-8151 the delegation keeps recovering. If the account took this logic as real code, every recovery of its key would return nothing, so no batch, user operation or ERC-1271 answer could pass, and EIP-3607 would stop it from sending: its ETH and tokens would be locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 405 accounts delegate to this code.
- Ruled out: erc1271: isValidSignature exists but itself requires the account's own ECDSA key (line 520); a test call with a non-matching signature returns 0xffffffff.
- Ruled out: direct-path: execute called from the account itself reverts OnlyEntryPoint (0xbd07c551); executeWithAuthorization from another caller with a wrong signature reverts InvalidSignature (0x8baa579f). No function runs calls on the caller's word alone.
- Ruled out: a stored key, guardian or co-signer: the storage struct (lines 65-69) holds only nonce, locked and nonce4337; the immutables are the EntryPoint and the pause beacon.
- Ruled out: path-closed: isPaused() returns false at the block; the beacon is fail-open (lines 151-163), and the account still sends its own transactions as an EOA (a 1inch swap from it on 2026-11-17 succeeded).
- Ruled out: breaks-by-itself / fixed-gas-recovery: OpenZeppelin tryRecover uses the ecrecover builtin, which forwards the remaining gas. The family's only replay (0xab34...5e29) is another account's (0x9b18...6cb3): it succeeds under EIP-8151 alone and reverts only with the logic as real code at that account; not cited for this address.
- Ruled out: unused-implementation: this address is a live account (nonce 22, one user operation run, its own swaps), not the logic; the other 406 accounts running this code are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 407 -> 405, every account on the delegate at block 26,438,999 (#3670).
