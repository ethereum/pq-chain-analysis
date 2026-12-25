---
id: executor-eb6f9a8c-7702-own-key-only
format: 2
title: Account's funds lock if it takes its Executor logic as real code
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
  address: '0xeb6f9a8c9ccc9b5c5d98e23d3fdf6882a15c04bc'
  name: Executor
  code: verified
  code_url: https://etherscan.io/address/0x1768774c969070f8f6f7ad198c7919cdfcb0c282#code
  copies: 163
  family: '0x4044675b8df094c29097d8a99ee7c54318e3341769c19675687672a6a73d73d8'
value:
  usd: 32
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to logic with another key, before taking real code.
evidence_level: source
checks:
- id: deleg
  code: '0xeb6f9a8c9ccc9b5c5d98e23d3fdf6882a15c04bc'
  is: delegation
  target: '0x1768774c969070f8f6f7ad198c7919cdfcb0c282'
  says: the account's code is an EIP-7702 delegation to the verified Executor logic
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xeb6f9a8c9ccc9b5c5d98e23d3fdf6882a15c04bc'
  is: 3
  says: 'the account has nonce 3: it is an EOA in use'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xeb6f9a8c9ccc9b5c5d98e23d3fdf6882a15c04bc'
  is: '325566438607902'
  says: the account holds 0.0003 ETH
  for:
  - evidence-3
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeb6f9a8c9ccc9b5c5d98e23d3fdf6882a15c04bc'
  is: '31847228'
  says: the account holds 31.85 USDC
  for:
  - evidence-3
  - what
- id: gnonce
  call: '0xeb6f9a8c9ccc9b5c5d98e23d3fdf6882a15c04bc'
  fn: getNonce()(uint256)
  is: '1'
  says: the account has used one signed batch
  for:
  - notes
- id: name
  source: '0x1768774c969070f8f6f7ad198c7919cdfcb0c282'
  file: src/Executor.sol
  line: 24
  has: contract Executor is IExecutor, EIP712, Context, SanityChecks, Events {
  says: the verified logic is named Executor
  for:
  - name
  - what
- id: relayed
  source: '0x1768774c969070f8f6f7ad198c7919cdfcb0c282'
  file: src/Executor.sol
  lines:
  - 82
  - 92
  has: _requireValidSigner(_signer);
  says: batchExecuteRelayed passes the recovered signer to the signer check
  for:
  - evidence-1
  - what
- id: recover
  source: '0x1768774c969070f8f6f7ad198c7919cdfcb0c282'
  file: src/Executor.sol
  line: 140
  has: return ECDSA.recover(_digest, _signature.v, _signature.r, _signature.s);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: valid
  source: '0x1768774c969070f8f6f7ad198c7919cdfcb0c282'
  file: src/utils/SanityChecks.sol
  lines:
  - 15
  - 19
  has: if (_signer != address(this)) {
  says: the signer check accepts only the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlyself
  source: '0x1768774c969070f8f6f7ad198c7919cdfcb0c282'
  file: src/Executor.sol
  line: 69
  has: function batchExecute(Call[] calldata _calls) external payable onlySelf {
  says: batchExecute is restricted to the account itself
  for:
  - evidence-2
  - what
- id: self
  source: '0x1768774c969070f8f6f7ad198c7919cdfcb0c282'
  file: src/utils/SanityChecks.sol
  lines:
  - 21
  - 25
  has: if (_caller != address(this)) {
  says: the self-only check requires the caller to be the account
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
- who: r-eb6f9a8c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EIP-7702 account (nonce 3, about $32) delegating to the verified Executor logic: batches run only
    if the signature recovers to address(this), no ERC-1271; as real code it could not sign for itself and EIP-3607
    stops it sending, so funds lock. INFORMATIONAL PQ-20; refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Account delegates (7702) to Executor; signer must equal address(this) (SanityChecks.sol:15-19), batchExecute onlySelf (Executor.sol:69); no key setter; all checks ok."
  claims: "df7551dcefc148aa6db9dc4a9cc1fe824594c9a62574553a77ac2b95dc214664"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 163, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "b40021872a9b9b5c1dff3c69d6c435ed3eff0e79aca7f09d2e07ad771abda20d"
related: []
---

## What happens

This account runs the Executor logic through an EIP-7702 delegation, which keeps working. Relayed batches run only if the signature recovers to the account's own address. As real code it could not sign for itself, and EIP-3607 stops it sending: funds lock.

## Evidence

- The [logic](https://etherscan.io/address/0x1768774c969070f8f6f7ad198c7919cdfcb0c282#code) accepts a relayed batch only when the recovered signer is the account itself.
- [batchExecute](https://etherscan.io/address/0x1768774c969070f8f6f7ad198c7919cdfcb0c282#code) runs only when the account itself calls it: there is no second key.
- The [account](https://etherscan.io/address/0xeb6f9a8c9ccc9b5c5d98e23d3fdf6882a15c04bc) delegates to this logic, has nonce 3 and holds 31.85 USDC and 0.0003 ETH.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 3) whose code is the EIP-7702 indicator to the verified Executor 0x1768...c282. batchExecuteRelayed (Executor.sol 82-101) needs a relayer caller, builds the EIP-712 digest, recovers the signer with ECDSA.recover (line 140) and passes it to _requireValidSigner (SanityChecks.sol 15-19), which accepts only address(this). batchExecute and the fallback are onlySelf (lines 45-48, 69, 258): msg.sender must be the account. The contract stores only a nonce in a namespaced slot, has no key setter and no ERC-1271 function. Under EIP-8151 ecrecover returns nothing once the account has real code, so no relayed batch passes; with real code the account cannot send a transaction (EIP-3607), so it cannot call batchExecute. The account's signed-batch counter is 1; no call to it in the last 90 days (study data, not a check).

### Checks

- Header facts: this address alone, at block 26,438,999; 163 accounts delegate to this code.
- Ruled out: a stored key or an owner setter: the logic keeps only a nonce (Executor.sol 217-221) and compares with address(this) alone (SanityChecks.sol 15-19).
- Ruled out: an ERC-1271 or other path for an account with real code: the source has no isValidSignature, and batchExecute needs msg.sender == address(this) (lines 45-48, 69).
- Ruled out: an implementation that only proxies use: this row is an account delegating to the logic, with nonce 3 and its own funds; the logic address and the other 163 accounts of the family are rows of their own.
- Ruled out: a rated issue beside it: the recovery uses OpenZeppelin ECDSA.recover with all gas, so no fixed gas amount is involved.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 164 -> 163, every account on the delegate at block 26,438,999 (#3670).
