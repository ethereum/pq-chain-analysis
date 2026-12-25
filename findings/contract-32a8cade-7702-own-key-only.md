---
id: contract-32a8cade-7702-own-key-only
format: 2
title: Rewardy account's funds lock if it takes its account logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the delegation instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x32a8cade86d6dadc612ab8cf5e32f50e255af322'
  project: rewardy
  code: verified
  code_url: https://etherscan.io/address/0x35114db9886642264dd94a3f6f42fd94737bc286#code
  copies: 2
  family: '0xe6c2f7bdab3fe081828110c3370d8875ff49771efccc6ac143d8cc19c9c8ad63'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Tell Rewardy account holders to keep the EIP-7702 delegation, or move their funds out, before taking real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0x32a8cade86d6dadc612ab8cf5e32f50e255af322'
  is: delegation
  target: '0x35114db9886642264dd94a3f6f42fd94737bc286'
  says: the account's code is an EIP-7702 delegation to the verified RewardyDualEntryAccountV2 logic
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x32a8cade86d6dadc612ab8cf5e32f50e255af322'
  is: 1
  says: 'the account has a nonce of 1: it is an EOA'
  for:
  - whose
- id: n4337
  call: '0x32a8cade86d6dadc612ab8cf5e32f50e255af322'
  fn: getNonce4337()(uint256)
  is: '1'
  says: the account has run one user operation through this logic
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x32a8cade86d6dadc612ab8cf5e32f50e255af322'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-2
- id: xaut
  call: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  fn: balanceOf(address)(uint256)
  args:
  - '0x32a8cade86d6dadc612ab8cf5e32f50e255af322'
  is: '147'
  says: the account holds 0.000147 XAUt (6 decimals)
  for:
  - evidence-2
- id: ep
  call: '0x32a8cade86d6dadc612ab8cf5e32f50e255af322'
  fn: entryPoint()(address)
  is: '0x4337084D9E255Ff0702461CF8895CE9E3b5Ff108'
  says: the logic's EntryPoint constant
  for:
  - evidence-1
- id: name
  source: '0x35114db9886642264dd94a3f6f42fd94737bc286'
  file: contracts/rwd.smart.account.update.sol
  line: 44
  has: contract RewardyDualEntryAccountV2 {
  says: the verified logic is RewardyDualEntryAccountV2
  for:
  - what
- id: team
  source: '0x35114db9886642264dd94a3f6f42fd94737bc286'
  file: contracts/rwd.smart.account.update.sol
  line: 431
  has: Rewardy clients MUST block non-
  says: the verified source names Rewardy's clients as the ones that sign for it
  for:
  - action
  - project
- id: self7702
  source: '0x35114db9886642264dd94a3f6f42fd94737bc286'
  file: contracts/rwd.smart.account.update.sol
  lines:
  - 297
  - 303
  has: if (err != ECDSA.RecoverError.NoError || recovered != address(this)) {
  says: signed calls revert unless the signature recovers to the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self4337
  source: '0x35114db9886642264dd94a3f6f42fd94737bc286'
  file: contracts/rwd.smart.account.update.sol
  lines:
  - 230
  - 237
  has: if (err != ECDSA.RecoverError.NoError || recovered != address(this)) {
  says: a user operation fails validation unless its signature recovers to the account itself
  for:
  - action
  - evidence-1
  - what
- id: onlyep
  source: '0x35114db9886642264dd94a3f6f42fd94737bc286'
  file: contracts/rwd.smart.account.update.sol
  line: 119
  has: if (msg.sender != address(ENTRY_POINT)) revert OnlyEntryPoint();
  says: execute and executeBatch run only for the EntryPoint
  for:
  - evidence-1
- id: self1271
  source: '0x35114db9886642264dd94a3f6f42fd94737bc286'
  file: contracts/rwd.smart.account.update.sol
  line: 444
  has: 'return recovered == address(this) ? EIP1271_SUCCESS : EIP1271_FAILED;'
  says: the account's ERC-1271 reply accepts only its own key
  for:
  - what
- id: ecdsa
  source: '0x35114db9886642264dd94a3f6f42fd94737bc286'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover recovers the signer with ecrecover
  for:
  - evidence-1
  - what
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
- who: r-32a8cade, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL PQ-20: an EIP-7702 account delegated to Rewardy''s logic, whose signed paths
    accept only the account''s own key. Author and refuter agree; verify_card accepted.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed calls (line 301), user operations (230-235, execute onlyEP 119) and isValidSignature (444) accept only address(this); no other key stored; delegation and XAUt balance hold"
  claims: "af5cd214c86bb5dbf4c9130e943e90ee7009e074c733b1254b0f1b94338c76a3"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 2, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "03efe049a68811b14b488eb8fad6b6f1ec2a44ec13bea8f77076c59cb1db38f9"
related: []
---

## What happens

This account runs Rewardy's account logic through an EIP-7702 delegation, which keeps working. The logic accepts signatures of the account's own key only, and holds no other key. As real code it could not sign for itself, and EIP-3607 stops it sending: funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0x35114db9886642264dd94a3f6f42fd94737bc286#code) runs signed calls and user operations only when the signature recovers to the account itself.
- The [account](https://etherscan.io/address/0x32a8cade86d6dadc612ab8cf5e32f50e255af322) delegates to this logic and holds 0.000147 XAUt and no ETH.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 1) whose code is the EIP-7702 indicator to RewardyDualEntryAccountV2 0x3511...c286. executeWithAuthorization and executeWithFee call _verifyAndExecute, which recovers an EIP-712 digest with OpenZeppelin ECDSA.tryRecover (plain ecrecover, all gas) and reverts unless the result is address(this) (line 301). The ERC-4337 path: execute and executeBatch are onlyEP (line 119); the EntryPoint (0x4337...f108) calls them only after validateUserOp, which fails unless the signature recovers to address(this) (lines 230-235). isValidSignature answers ERC-1271 only for a signature of address(this) (line 444). No storage holds another key, and no function runs calls for the account's own msg.sender. As a delegation it keeps recovering under EIP-8151. If the account took this logic as real code, its own key would recover nothing and EIP-3607 would stop it sending, so nothing could move what it holds.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 accounts delegate to this code.
- Ruled out: erc1271: the logic never asks another contract; its own isValidSignature recovers to address(this) only (line 444).
- Ruled out: direct-path: no function runs calls for a caller without a signature; execute and executeBatch are EntryPoint-only and the EntryPoint needs validateUserOp to pass (lines 119, 230-235).
- Ruled out: unused-implementation: this is a live account (EOA nonce 1, 4337 counter 1), not the logic contract 0x35114db9...; the other addresses running this code are their own rows.
- Ruled out: breaks-by-itself: ECDSA.tryRecover calls ecrecover with all gas; the dossier lists no replays and no fixed gas amount.
- Ruled out: the old rating LOW: a key holder that must move its own account to real code first is a migration notice, INFORMATIONAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 3 -> 2, every account on the delegate at block 26,438,999 (#3670).
