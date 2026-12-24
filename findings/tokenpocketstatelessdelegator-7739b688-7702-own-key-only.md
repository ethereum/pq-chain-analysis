---
id: tokenpocketstatelessdelegator-7739b688-7702-own-key-only
format: 2
title: TokenPocket account's funds lock if it takes its wallet logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7739b68829057e7f56e7764f229b93ab52cdf32c'
  name: TokenPocketStatelessDelegator
  project: tokenpocket
  code: verified
  code_url: https://etherscan.io/address/0x6c35fbcf24e57e5aa2e3aa2ca82e052499d02cf8#code
  copies: 13990
  family: '0xf6b9c8ace3cfd05d76a8788fc0d7ecab560236ea6e1338ce503404df9b805e63'
value:
  usd: 7554696
  whose: users
  basis: held
activity:
  txs_90d: 4
impact: funds-locked
action: Tell TokenPocket account holders to keep the EIP-7702 delegation, or move to logic with another key, before
  taking real code.
evidence_level: source
checks:
- id: deleg
  code: '0x7739b68829057e7f56e7764f229b93ab52cdf32c'
  is: delegation
  target: '0x6c35fbcf24e57e5aa2e3aa2ca82e052499d02cf8'
  says: the account's code is an EIP-7702 delegation to the verified TokenPocketStatelessDelegator logic
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0x7739b68829057e7f56e7764f229b93ab52cdf32c'
  is: 8
  says: 'the account has a nonce of 8: it is an EOA in use'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7739b68829057e7f56e7764f229b93ab52cdf32c'
  is: '1196327241165970550218'
  says: the account holds 1,196.33 ETH
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7739b68829057e7f56e7764f229b93ab52cdf32c'
  is: '5401206210154'
  says: the account holds 5,401,206.21 USDT
  for:
  - evidence-3
- id: name
  source: '0x6c35fbcf24e57e5aa2e3aa2ca82e052499d02cf8'
  file: src/TokenPocketStatelessDelegator.sol
  line: 7
  has: contract TokenPocketStatelessDelegator is Simple7702Account, Simple7710Delegation {
  says: the verified logic is TokenPocket's stateless delegator
  for:
  - action
  - name
  - what
- id: own
  source: '0x6c35fbcf24e57e5aa2e3aa2ca82e052499d02cf8'
  file: lib/account-abstraction/contracts/accounts/Simple7702Account.sol
  line: 40
  has: return ECDSA.recover(hash, signature) == address(this);
  says: a signature is valid only when ECDSA recovers the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: uop
  source: '0x6c35fbcf24e57e5aa2e3aa2ca82e052499d02cf8'
  file: lib/account-abstraction/contracts/accounts/Simple7702Account.sol
  line: 32
  has: 'return _checkSignature(userOpHash, userOp.signature) ? SIG_VALIDATION_SUCCESS : SIG_VALIDATION_FAILED;'
  says: user operations are validated by the own-key check
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0x6c35fbcf24e57e5aa2e3aa2ca82e052499d02cf8'
  file: lib/account-abstraction/contracts/accounts/Simple7702Account.sol
  line: 36
  has: 'return _checkSignature(hash, signature) ? this.isValidSignature.selector : bytes4(0xffffffff);'
  says: ERC-1271 replies come from the own-key check
  for:
  - evidence-1
  - what
- id: self
  source: '0x6c35fbcf24e57e5aa2e3aa2ca82e052499d02cf8'
  file: lib/account-abstraction/contracts/accounts/Simple7702Account.sol
  lines:
  - 43
  - 48
  has: msg.sender == address(entryPoint()),
  says: execute, executeBatch and executeBatchAndSkipFailures accept only calls from the account itself or the EntryPoint
  for:
  - evidence-2
  - what
- id: ep
  call: '0x7739b68829057e7f56e7764f229b93ab52cdf32c'
  fn: entryPoint()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: the EntryPoint the account trusts is EntryPoint v0.8
  for:
  - evidence-2
- id: exec7710
  source: '0x6c35fbcf24e57e5aa2e3aa2ca82e052499d02cf8'
  file: src/7710/Simple7710Delegation.sol
  line: 35
  has: if (msg.sender != delegationManager) revert NotDelegationManager();
  says: executeFromExecutor runs calls only for the DelegationManager
  for:
  - evidence-2
  - what
- id: dmcall
  call: '0x7739b68829057e7f56e7764f229b93ab52cdf32c'
  fn: delegationManager()(address)
  is: '0xdb9b1e94b5b69df7e401ddbede43491141047db3'
  says: the DelegationManager this logic trusts is 0xdb9b...7db3
  for:
  - evidence-2
- id: dm1271
  source: '0xdb9b1e94b5b69df7e401ddbede43491141047db3'
  file: src/DelegationManager.sol
  lines:
  - 164
  - 180
  has: bytes32 result_ = IERC1271(delegation_.delegator).isValidSignature(typedDataHash_, delegation_.signature);
  says: the DelegationManager checks a delegator that has code through its ERC-1271 reply
  for:
  - evidence-2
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
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-7739b688, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts.label: drop ''deployed by TokenPocket: Deployer  2'' from the header: 0x7739…f32c is a
    key-held account (7702 delegation code, nonce 8) that no deployer created and that created no contract itself;
    the label belongs to other code. Everything else on the card holds. (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Live EOA (nonce 8; 1,196.3 ETH and 5.40M USDT) delegated by EIP-7702 to TokenPocket''s verified
    TokenPocketStatelessDelegator 0x6c35...2cf8 (Simple7702Account + Simple7710Delegation, no storage). Every path
    accepts only the account''s own key: _checkSignature (Simple7702Account line 40) requires ECDSA.recover == address(this)
    and backs user operations (line 32) and ERC-1271 replies (line 36); execute* run only for self or EntryPoint
    v0.8; executeFromExecutor only for MetaMask''s DelegationManager 0xdb9b...7db3, which asks a delegator with
    code by ERC-1271 (lines 164-180), i.e. the same own-key check. Re-rated LOW -> INFORMATIONAL PQ-20 migration
    notice (breaks only if the account takes this logic as real code; the delegation keeps working), impact liveness
    -> funds-locked (no signature can pass and EIP-3607 stops it sending). Action: keep the delegation or move to
    logic with another key before taking real code. Refuter agreed on every part but facts.label; reader''s correction:
    dropped the explorer label ''deployed by TokenPocket: Deployer 2'', which describes other code (this address
    is a key-held account that deployed nothing), resubmitted ACCEPTED.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (13,991 to 13,990) and family changed: the accounts on the delegate at the card's block by XATU's code changes, 300 at random read on the node."
  claims: "5e6c1a78125e2e28098b1df9082008469bd72d7f8e0d491d72f19c6894dec326"
related: []
---

## What happens

This account runs TokenPocket's wallet logic through an EIP-7702 delegation, which keeps working. User operations, ERC-1271 replies and the delegations it signs count only if they recover to the account itself. As real code, this logic could not sign, and EIP-3607 blocks it from sending: funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0x6c35fbcf24e57e5aa2e3aa2ca82e052499d02cf8#code) accepts a signature only when ECDSA recovers the account's own address; no stored key stands beside it.
- It executes calls only for itself, the EntryPoint and the [DelegationManager](https://etherscan.io/address/0xdb9b1e94b5b69df7e401ddbede43491141047db3#code), which asks the account by ERC-1271.
- The [account](https://etherscan.io/address/0x7739b68829057e7f56e7764f229b93ab52cdf32c) delegates to this logic and holds 1,196.3 ETH and 5.40 million USDT.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 8) whose code is the EIP-7702 indicator to TokenPocketStatelessDelegator 0x6c35...2cf8 (verified, version 1.1.0, no storage; its DelegationManager is an immutable). It extends Simple7702Account: _checkSignature (line 40) is true only when ECDSA.recover of the hash equals address(this). validateUserOp uses it (line 32, called only by EntryPoint v0.8 0x4337...f108), and isValidSignature answers from it (line 36). execute, executeBatch and executeBatchAndSkipFailures pass _requireForExecute (lines 43-48): a call from the account itself or from the EntryPoint after validation. executeFromExecutor (Simple7710Delegation line 35) accepts only the DelegationManager 0xdb9b...7db3, whose redeemDelegations checks a delegator with code through isValidSignature (lines 164-180), so the account's own check again; an empty permission context executes on the caller itself (line 232), which needs the account to call. Under EIP-8151 the delegated account still recovers. If it held this logic as real code, ECDSA.recover would return nothing for its own key, so user operations, ERC-1271 replies and its delegations fail, and EIP-3607 stops it from sending its own transactions: ETH and tokens lock.

### Checks

- Header facts: this address alone, at block 26,438,999; 13,990 accounts delegate to this code.
- Ruled out: a stored key or an ERC-1271 fallback in the logic: _checkSignature (line 40) compares only with address(this), and the logic keeps no owner or signer.
- Ruled out: the DelegationManager as a second key: it validates delegations by the account's own signature (ERC-1271 when the account has code, lines 164-180); its owner can only pause or unpause redemptions (lines 74-83).
- Ruled out: unused-implementation: this address is a live account (nonce 8, 1,196.3 ETH, 5.40 million USDT), not the logic; the other 13,990 accounts delegating to this logic are their own rows and are not described here.
- Ruled out: breaks-by-itself, gas: the recovery is OpenZeppelin ECDSA.recover, a precompile call that forwards all gas; no fixed amount.
- Ruled out: breaks-by-itself, replay 0xca4949f1...b7361 (handleOps with several operations, account 0xf810...c0e8 of this logic): under EIP-8151 alone the top call succeeds but differs from the receipt (+6,900 gas). This logic recovers only in validation, where a failure would revert handleOps, so the difference lies elsewhere; not cited, the reader may link a separate finding.
- Ruled out: replay 0x1c5124b7...8ddcd (account 0xabb3...4202 of this logic): succeeds under EIP-8151 alone and reverts with the logic as real code at that account; not cited because its inner calls were not read and it is another account.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 13,991 -> 13,990, every account on the delegate at block 26,438,999 (#3670).
