---
id: collateralswapexecutorv5-55166003-entry-by-own-signature-only
format: 2
title: Aave collateral swap orders stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Orders need the user's own ECDSA signature; only a user moving to real code loses them, and nothing
  is locked.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x55166003fabbe07a97e66743e696f5e6cb9a300b'
  name: CollateralSwapExecutorV5
  code: verified
  code_url: https://etherscan.io/address/0x55166003fabbe07a97e66743e696f5e6cb9a300b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x25d9bbb4eccbf3a5e6d6bbce9813302e508f321d'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 32
impact: liveness
action: Sign and fill any wanted orders before the user's account takes real code, or deploy a version that asks
  such accounts by ERC-1271.
evidence_level: executed
checks:
- id: ecdsa
  source: '0x55166003fabbe07a97e66743e696f5e6cb9a300b'
  file: src/CollateralSwapExecutorV5.sol
  line: 247
  has: address signer = ecrecover(digest, v, r, s);
  says: the order signature is recovered with ecrecover only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x55166003fabbe07a97e66743e696f5e6cb9a300b'
  file: src/CollateralSwapExecutorV5.sol
  line: 248
  has: if (signer == address(0) || signer != user) revert BadIntentSig(signer, user);
  says: the recovered address must be the order's user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: execute
  source: '0x55166003fabbe07a97e66743e696f5e6cb9a300b'
  file: src/CollateralSwapExecutorV5.sol
  line: 292
  has: _checkSigner(digest, params.intentV, params.intentR, params.intentS, params.intent.user);
  says: execute checks the user's signature before filling
  for:
  - what
- id: batch
  source: '0x55166003fabbe07a97e66743e696f5e6cb9a300b'
  file: src/CollateralSwapExecutorV5.sol
  line: 305
  has: _checkSigner(_digest(_batchHash(b.orders)), b.batchV, b.batchR, b.batchS, i.user);
  says: executeBatch checks the user's signature over the list before filling
  for:
  - what
- id: pull
  source: '0x55166003fabbe07a97e66743e696f5e6cb9a300b'
  file: src/CollateralSwapExecutorV5.sol
  line: 380
  has: _safeTransferFrom(aAssetIn, i.user, address(this), s);
  says: a fill pulls the user's aToken on its allowance
  for:
  - what
  - whose
- id: fixed
  source: '0x55166003fabbe07a97e66743e696f5e6cb9a300b'
  file: src/CollateralSwapExecutorV5.sol
  line: 47
  has: No proxy.
  says: the contract has no proxy, so a change needs a new deployment
  for:
  - action
- id: allow-weth
  call: '0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8'
  fn: allowance(address,address)(uint256)
  args:
  - '0x25d9bbb4eccbf3a5e6d6bbce9813302e508f321d'
  - '0x55166003fabbe07a97e66743e696f5e6cb9a300b'
  is: '100000000000000000000'
  says: the signing user has approved 100 aWETH to this executor
  for:
  - what
  - whose
- id: tx
  tx: '0xa5858a3a2fdb40c52c1a23ed8fc7dc8eb38de88bda06400d30e4ed150ba654bc'
  to: '0x55166003fabbe07a97e66743e696f5e6cb9a300b'
  ok: true
  says: a real fill sent straight to this executor succeeded
  for:
  - evidence-2
- id: owner
  call: '0x55166003fabbe07a97e66743e696f5e6cb9a300b'
  fn: owner()(address)
  is: '0x25d9bbb4eccbf3a5e6d6bbce9813302e508f321d'
  says: the owner is the same account as the signer seen
  for:
  - notes
- id: signer-code
  code: '0x25d9bbb4eccbf3a5e6d6bbce9813302e508f321d'
  is: empty
  says: the signer seen has no code at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-55166003, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-73, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a PQ-21 INFORMATIONAL notice: the executor fills an Aave swap only on the order user''s own
    ECDSA signature (plain ecrecover, no ERC-1271), with no proxy and no upgrade function. Correction by the reader
    after the pre-filing check: the replay checks cited runs that the published replay record lacks, so I dropped
    them; the second Evidence bullet now cites only the real fill, and the EIP-8151 effect rests on the source checks.
    The refuter had agreed on every part.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _checkSigner (src/CollateralSwapExecutorV5.sol:243-249) requires ecrecover == intent.user on execute and executeBatch, no ERC-1271; cited fill succeeded; signer holds ~91.7 aWETH"
  claims: "9137f52a10d77dcfae7126377e7f2292dd4e25146bf47a5ed3fa1b5234c7c2d7"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _checkSigner re-read: execute and executeBatch require ecrecover == intent.user with no ERC-1271 in the source; the cited fill's trace recovers the user, all checks matched"
  claims: "9137f52a10d77dcfae7126377e7f2292dd4e25146bf47a5ed3fa1b5234c7c2d7"
related: []
---

## What happens

This executor swaps a user's Aave collateral between WETH and USDC, pulling the user's aTokens on a standing allowance. The operator fills an order only with the user's own ECDSA signature, so a user whose account takes real code cannot place orders; an EIP-7702 delegation keeps working.

## Evidence

- [_checkSigner](https://etherscan.io/address/0x55166003fabbe07a97e66743e696f5e6cb9a300b#code) recovers the order signature with ecrecover and reverts unless it equals the order's user.
- [A real fill](https://etherscan.io/tx/0xa5858a3a2fdb40c52c1a23ed8fc7dc8eb38de88bda06400d30e4ed150ba654bc) sent straight to this executor succeeded on the order's user's own ECDSA signature.

## Reviewer notes

### Mechanism

execute (lines 287-294) and executeBatch (lines 300-309) are callable by the operator or the owner (line 163). Each builds the EIP-712 digest of the order (or of the signed list) and calls _checkSigner (lines 243-249), which recovers the signer with ecrecover and reverts with BadIntentSig unless it equals intent.user. _fire then flash-borrows the sold asset, swaps it on Uniswap v3, supplies the bought asset to Aave on behalf of the user and pulls the user's aToken on its standing allowance (line 380). No function places or fills an order without that signature, and no ERC-1271 path exists. At the block the owner and the only signer seen are the same externally owned account (no code, nonce 286); it has approved 100 aWETH to this executor and holds about 91.7 aWETH. The user keeps direct control of the Aave position: it can withdraw from Aave or revoke the allowance by direct calls, and can cancel orders by invalidateUnorderedNonces, so nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path for the same act: execute and executeBatch both require the user's signature even when the owner calls (lines 287-309); invalidateUnorderedNonces only cancels.
- Ruled out: an ERC-1271 path: _checkSigner (lines 243-249) has none.
- Ruled out: a break with nobody migrating: the recovery forwards all gas (no fixed gas amount in the source).
- Ruled out: funds locked by this contract: it holds nothing (value 0) and pulls aTokens only on an allowance the user can revoke directly.
- Ruled out: signer already with code: the signer seen has no code at the block (nonce 286).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
