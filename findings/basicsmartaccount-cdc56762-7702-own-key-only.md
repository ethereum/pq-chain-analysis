---
id: basicsmartaccount-cdc56762-7702-own-key-only
format: 2
title: Account's funds lock if it takes BasicSmartAccount logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcdc567626b01fc0f4c579829283e7869dea17ca3'
  name: BasicSmartAccount
  code: verified
  code_url: https://etherscan.io/address/0x7785a22facd31db653ba4928f1d5b81d093f0b2f#code
  copies: 19637
  family: '0x9ad0972f8c0c10033de62351e6b7c57140e8b36400bbd608abc59ccb80575549'
value:
  usd: 8338454
  whose: users
  basis: held
activity:
  txs_90d: 218
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0xcdc567626b01fc0f4c579829283e7869dea17ca3'
  is: delegation
  target: '0x7785a22facd31db653ba4928f1d5b81d093f0b2f'
  says: the account's code is an EIP-7702 delegation to the verified BasicSmartAccount logic
  for:
  - action
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0xcdc567626b01fc0f4c579829283e7869dea17ca3'
  is: 1863
  says: 'the account has sent 1,863 transactions: an EOA in use'
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcdc567626b01fc0f4c579829283e7869dea17ca3'
  is: '472658580664287758633'
  says: the account holds 472.66 ETH
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcdc567626b01fc0f4c579829283e7869dea17ca3'
  is: '5279073246867'
  says: the account holds 5,279,073 USDC
  for:
  - evidence-3
- id: bnonce
  call: '0xcdc567626b01fc0f4c579829283e7869dea17ca3'
  fn: getNonce()(uint256)
  is: '19'
  says: 19 signed batches have run through the logic at this account
  for:
  - evidence-3
- id: tx
  tx: '0x300f21b6e631275eb29fa27e0f75dfcc0c3f2b7ab8ca33a5e4b3834cad74717f'
  to: '0xcdc567626b01fc0f4c579829283e7869dea17ca3'
  ok: true
  says: a relayer's handleOps call to the account, signed by the account, succeeded
  for:
  - evidence-3
- id: contract
  source: '0x7785a22facd31db653ba4928f1d5b81d093f0b2f'
  file: BasicSmartAccount.sol
  lines:
  - 7
  - 9
  has: contract BasicSmartAccount {
  says: the verified logic is BasicSmartAccount, meant for EOAs delegating by EIP-7702
  for:
  - name
  - what
- id: ownkey
  source: '0x7785a22facd31db653ba4928f1d5b81d093f0b2f'
  file: BasicSmartAccount.sol
  lines:
  - 110
  - 111
  has: ecrecover(hash, uint8(v), bytes32(r), bytes32(s));
  says: the signature is valid only when ecrecover returns address(this), the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x7785a22facd31db653ba4928f1d5b81d093f0b2f'
  file: BasicSmartAccount.sol
  line: 60
  has: require(_isValidSignature(digest, r, vs), InvalidSignature());
  says: handleOps runs the batch only after the signature check passes
  for:
  - evidence-1
  - what
- id: public
  source: '0x7785a22facd31db653ba4928f1d5b81d093f0b2f'
  file: BasicSmartAccount.sol
  lines:
  - 39
  - 43
  has: ) public payable {
  says: handleOps is public, with no caller check
  for:
  - evidence-1
- id: plain
  call: '0xcdc567626b01fc0f4c579829283e7869dea17ca3'
  fn: handleOps(bytes,uint256,uint256)()
  args:
  - 0x
  - '1'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x8baa579f'
  says: a call without the account's signature reverts InvalidSignature
  for:
  - evidence-1
- id: storage1
  source: '0x7785a22facd31db653ba4928f1d5b81d093f0b2f'
  file: BasicSmartAccount.sol
  line: 6
  has: The only storage is a nonce to prevent replay attacks.
  says: the logic keeps no key, only a nonce
  for:
  - action
  - evidence-2
  - what
- id: storage2
  source: '0x7785a22facd31db653ba4928f1d5b81d093f0b2f'
  file: BasicSmartAccount.sol
  lines:
  - 10
  - 12
  has: uint256 nonce;
  says: the storage struct holds only the nonce
  for:
  - evidence-2
  - what
- id: no1271
  selector: '0x7785a22facd31db653ba4928f1d5b81d093f0b2f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic answers no ERC-1271 request
  for:
  - evidence-2
  - what
- id: no4337a
  selector: '0x7785a22facd31db653ba4928f1d5b81d093f0b2f'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  absent: true
  says: the logic has no ERC-4337 v0.7 validateUserOp
  for:
  - evidence-2
  - what
- id: no4337b
  selector: '0x7785a22facd31db653ba4928f1d5b81d093f0b2f'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  absent: true
  says: the logic has no ERC-4337 v0.6 validateUserOp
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
- who: r-cdc56762, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Live EOA (nonce 1,863; 472.66 ETH and 5.28M USDC) delegated by EIP-7702 to the verified BasicSmartAccount
    0x7785...: handleOps runs a batch only if ecrecover returns the account itself (lines 110-111); the logic stores
    only a nonce, has no ERC-1271, no user-operation entry and no unsigned batch. Re-rated LOW -> INFORMATIONAL
    PQ-20 migration notice, impact funds-locked. Action: keep the delegation or move to logic with another key first.
    Refuter agreed with no objection; reader read the sheet.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only family changed: the accounts on the delegate at the card's block by XATU's code changes, 300 at random read on the node."
  claims: "1dd6192f5271bf3f0565d73554096af45049a0984d6cb60bcba9ea7a254c4507"
related: []
---

## What happens

This account runs BasicSmartAccount logic through an EIP-7702 delegation, which keeps working. Its signed batches run only if the signature recovers to the account itself, and the logic keeps no other key. As real code it could not sign, and EIP-3607 blocks it from sending: funds lock.

## Evidence

- [handleOps](https://etherscan.io/address/0x7785a22facd31db653ba4928f1d5b81d093f0b2f#code) runs a batch only when ecrecover returns the account's own address; anyone may submit it.
- The [logic](https://etherscan.io/address/0x7785a22facd31db653ba4928f1d5b81d093f0b2f#code) stores only a nonce and answers no ERC-1271 or user-operation request.
- The [account](https://etherscan.io/address/0xcdc567626b01fc0f4c579829283e7869dea17ca3) delegates to it, holds 472.66 ETH and 5.28 million USDC, and has run 19 signed batches.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 1,863) whose code is the EIP-7702 indicator to BasicSmartAccount 0x7785...0b2f (verified, 1,801 bytes, no proxy). The logic has two functions, handleOps(bytes,uint256,uint256) and getNonce(), plus an empty payable fallback and receive. handleOps is public with no caller check: it builds an EIP-712 digest over the packed calls and the account's nonce (stored at a fixed slot, 19 at the block), requires _isValidSignature (line 60), bumps the nonce and runs each call with all gas. _isValidSignature returns address(this) == ecrecover(hash, v, r, s) (lines 110-111), so only the account's own key can authorise a batch. The logic keeps no other key (its only storage is the nonce), has no isValidSignature and no validateUserOp. A plain caller's handleOps reverts InvalidSignature. Today the account also sends its own transactions with its key; a relayer (0xe2fc...af09) submitted signed batches for it. Under EIP-8151 the delegation keeps recovering. If the account took this logic as real code, ecrecover would return nothing for its key, handleOps would always revert, and EIP-3607 would stop it from sending: its ETH and tokens would be locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 19,637 accounts delegate to this code.
- Ruled out: fixed-gas-recovery: the Solidity ecrecover builtin forwards the remaining gas; the family's replay 0x11c3...fb47 succeeds under EIP-8151 alone (another account of the same code).
- Ruled out: breaks-by-itself: the only replay listed is another account's transaction (0x5751...dcf8); it succeeds under EIP-8151 and reverts only with real code at that account; not cited for this address.
- Ruled out: an ERC-1271 or user-operation route: isValidSignature and both validateUserOp selectors are absent from the logic's code.
- Ruled out: a stored key, guardian or co-signer: the only storage is the nonce (lines 6 and 10-12); the unused ENTRY_POINT immutable is never read.
- Ruled out: unused-implementation: this address is a live account (nonce 1,863, 472.66 ETH, 19 signed batches), not the logic; the other 19,636 accounts running this code are their own rows.
- Ruled out: token allowances the EOA granted earlier to spenders were not read (they need logs); they would let those spenders, not the holder, move tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: family keyed by the delegate (#3670).
