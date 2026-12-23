---
id: debtswapexecutorv6-5f4811e1-entry-by-own-signature-only
format: 2
title: Debt swap orders stop filling once the signing account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signing user moves to real code; the contract holds nothing, so only its relayed
  debt swaps stop.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5f4811e122b4adbe2dc6f324e903483f813f4088'
  name: DebtSwapExecutorV6
  code: verified
  code_url: https://etherscan.io/address/0x5f4811e122b4adbe2dc6f324e903483f813f4088#code
  copies: 1
  upgradeable: 'no'
  admin: '0x25d9bbb4eccbf3a5e6d6bbce9813302e508f321d'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 36
impact: liveness
action: Add an ERC-1271 path in a new deployment before any signing user moves its account to real code.
evidence_level: executed
checks:
- id: recover
  source: '0x5f4811e122b4adbe2dc6f324e903483f813f4088'
  file: src/DebtSwapExecutorV6.sol
  line: 259
  has: address signer = ecrecover(digest, v, r, s);
  says: the order signature is recovered with ecrecover
  for:
  - evidence-1
- id: sig
  source: '0x5f4811e122b4adbe2dc6f324e903483f813f4088'
  file: src/DebtSwapExecutorV6.sol
  lines:
  - 255
  - 261
  has: if (signer == address(0) || signer != user) revert BadIntentSig(signer, user);
  says: _checkSigner accepts only an ECDSA signature that recovers to the order's user, with no ERC-1271 branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x5f4811e122b4adbe2dc6f324e903483f813f4088'
  file: src/DebtSwapExecutorV6.sol
  lines:
  - 176
  - 177
  has: if (msg.sender != operator && msg.sender != owner) revert NotOperator();
  says: only the operator or the owner relays orders
  for:
  - what
- id: execute
  source: '0x5f4811e122b4adbe2dc6f324e903483f813f4088'
  file: src/DebtSwapExecutorV6.sol
  lines:
  - 300
  - 307
  has: _checkSigner(digest, params.intentV, params.intentR, params.intentS, params.intent.user);
  says: execute checks the user's signature before filling the order
  for:
  - what
- id: borrow
  source: '0x5f4811e122b4adbe2dc6f324e903483f813f4088'
  file: src/DebtSwapExecutorV6.sol
  line: 405
  has: IAavePoolDebt(aavePool).borrow(borrowAsset, c.amt, VARIABLE_RATE, 0, i.user);
  says: the new debt is borrowed on Aave onto the signing user
  for:
  - what
  - whose
- id: repay
  source: '0x5f4811e122b4adbe2dc6f324e903483f813f4088'
  file: src/DebtSwapExecutorV6.sol
  line: 436
  has: IAavePoolDebt(aavePool).repay(asset, amount, VARIABLE_RATE, user);
  says: the old debt repaid is the user's own Aave debt
  for:
  - what
  - whose
- id: delegation
  call: '0xea51d7853eefb32b6ee06b1c12e6dcca88be0ffe'
  fn: borrowAllowance(address,address)(uint256)
  args:
  - '0x25d9bbb4eccbf3a5e6d6bbce9813302e508f321d'
  - '0x5f4811e122b4adbe2dc6f324e903483f813f4088'
  is: '926759999999999999996'
  says: the signing user has a standing WETH credit delegation to this executor
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5f4811e122b4adbe2dc6f324e903483f813f4088'
  is: '0'
  says: the executor holds no ETH
  for:
  - justification
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5f4811e122b4adbe2dc6f324e903483f813f4088'
  is: '0'
  says: the executor holds no WETH
  for:
  - justification
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5f4811e122b4adbe2dc6f324e903483f813f4088'
  is: '0'
  says: the executor holds no USDC
  for:
  - justification
- id: no-upgrade
  selector: '0x5f4811e122b4adbe2dc6f324e903483f813f4088'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
- id: no-proxy
  storage: '0x5f4811e122b4adbe2dc6f324e903483f813f4088'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
- id: fill
  tx: '0x5e9f81ff5554c971a77b62bea8468c60820a7835f06c70956d98dfd987511ec9'
  to: '0x5f4811e122b4adbe2dc6f324e903483f813f4088'
  ok: true
  says: a real order fill sent to this executor succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5f4811e1, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: _checkSigner (src/DebtSwapExecutorV6.sol:255-261) requires ecrecover == intent.user, used by execute and executeBatch; no ERC-1271; cited fill succeeded; operator and signer are EOAs at the block"
  claims: "f230e43627b71a8f02ab56a8299ba67bd635e472a9bfcf5d5f4a1ae107ad452b"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sig check re-read: execute and executeBatch require ecrecover == intent.user with no ERC-1271 branch, no proxy or upgrade, and the cited fill ran from the operator; all checks matched"
  claims: "f230e43627b71a8f02ab56a8299ba67bd635e472a9bfcf5d5f4a1ae107ad452b"
related: []
---

## What happens

This executor swaps a user's Aave debt between WETH and USDC when the operator relays an order that user signed with ECDSA. If the user's account takes real code, its signature stops counting and its orders no longer fill; an EIP-7702 delegation keeps working.

## Evidence

- [_checkSigner](https://etherscan.io/address/0x5f4811e122b4adbe2dc6f324e903483f813f4088#code) requires the ECDSA-recovered address to equal the order's user, with no ERC-1271 path.
- [A real fill](https://etherscan.io/tx/0x5e9f81ff5554c971a77b62bea8468c60820a7835f06c70956d98dfd987511ec9) sent straight to this executor succeeded on the order's user's own ECDSA signature.

## Reviewer notes

### Mechanism

execute (lines 300-307) and executeBatch (313-322) are onlyOperator (176-177: the operator or the owner). Both hash the signed SwapIntent (EIP-712) and call _checkSigner (255-261), which runs ecrecover and reverts BadIntentSig unless the result is non-zero and equals intent.user. _fire then flash-borrows from Balancer, repays the user's old Aave debt (434-437), borrows the new debt onto the user through the user's standing credit delegation (405) and swaps on Uniswap. Neither the owner nor the operator can fill an order without the user's signature, and there is no ERC-1271 branch. At the block the owner 0x25d9...321d is an account without code and is the only signer recovered in the dossier's window; it holds a WETH credit delegation to this executor and WETH debt on Aave. The operator 0x3c27...e225 is an account without code (nonce 84) and sent the cited fill. The contract has no upgrade function and no EIP-1967 implementation; it holds no ETH, WETH or USDC.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path: execute and executeBatch are the only paths to _fire, and both check the user's signature even when the owner calls (lines 300-322).
- Ruled out: an ERC-1271 or code-size branch for a user with code: _checkSigner has none (lines 255-261).
- Ruled out: a gas or activation break: ecrecover is a Solidity call that forwards all gas.
- Ruled out: a bundled signature elsewhere in the cited fill: it is a direct call from the operator account to execute on this address, with one intent of user 0x25d9...321d.
- Ruled out: a closed path: the operator is an account without code and the owner can set another operator (setOperator, lines 278-281); the dossier shows 36 calls in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
