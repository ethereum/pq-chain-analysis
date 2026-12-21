---
id: liquiditypool-cfc1bc60-signed-shortcut-lost
format: 2
title: LiquidityPool users with real code lose signed swaps and locks, not direct ones
status: confirmed
severity: INFORMATIONAL
justification: A user with real code loses only signed and permit routes; it still swaps directly and locks by approval.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcfc1bc6013ed89d484c626dd9ee5eb7bc1a1d9da'
  name: LiquidityPool
  code: verified
  code_url: https://etherscan.io/address/0x9b7d662271af6ad17109cd40f9aec9bbdc211685#code
  proxy_of: '0x9b7d662271af6ad17109cd40f9aec9bbdc211685'
  copies: 2
  family: adb08b465cdeff594e3ffd81de34c9f2
  upgradeable: 'yes'
value:
  usd: 318207
  whose: operator
  basis: held
activity:
  txs_90d: 849
impact: liveness
action: Route such users to singleChainSwap after approval and to the routing module's lockSource, which the user
  calls itself.
evidence_level: source
checks:
- id: rec-swap
  source: '0x9b7d662271af6ad17109cd40f9aec9bbdc211685'
  file: contracts/LiquidityPool.sol
  line: 398
  has: address signer = ECDSA.recover(_hashTypedDataV4(structHash), signatureData.userSignature);
  says: the signed swap recovers the user's signature with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp-swap
  source: '0x9b7d662271af6ad17109cd40f9aec9bbdc211685'
  file: contracts/LiquidityPool.sol
  line: 399
  has: if (signer != signatureData.user) revert InvalidSignature();
  says: the recovered address must be the user named
  for:
  - evidence-1
  - justification
  - what
- id: swap-role
  source: '0x9b7d662271af6ad17109cd40f9aec9bbdc211685'
  file: contracts/LiquidityPool.sol
  line: 384
  has: ) external onlyRole(CROSS_CHAIN_MANAGER_ROLE) nonReentrant whenNotPaused {
  says: only a cross-chain manager relays the signed swap
  for:
  - what
- id: rec-lock
  source: '0x9b7d662271af6ad17109cd40f9aec9bbdc211685'
  file: contracts/LiquidityPool.sol
  line: 505
  has: address signer = ECDSA.recover(_hashTypedDataV4(structHash), signatureData.userSignature);
  says: the signed lock recovers the user's signature with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp-lock
  source: '0x9b7d662271af6ad17109cd40f9aec9bbdc211685'
  file: contracts/LiquidityPool.sol
  line: 506
  has: if (signer != base.user) revert InvalidSignature();
  says: the recovered address must be the user whose tokens are locked
  for:
  - evidence-1
  - justification
  - what
- id: lock-role
  source: '0x9b7d662271af6ad17109cd40f9aec9bbdc211685'
  file: contracts/LiquidityPool.sol
  line: 414
  has: ) external onlyRole(ROUTING_MODULE_ROLE) nonReentrant whenNotPaused {
  says: the routing module calls lockSource
  for:
  - action
  - evidence-2
  - what
- id: direct-swap
  source: '0x9b7d662271af6ad17109cd40f9aec9bbdc211685'
  file: contracts/LiquidityPool.sol
  line: 324
  has: IERC20(params.tokenIn).safeTransferFrom(msg.sender, address(this), params.amountIn);
  says: singleChainSwap takes the tokens from the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-sender
  source: '0x9b7d662271af6ad17109cd40f9aec9bbdc211685'
  file: contracts/LiquidityPool.sol
  line: 326
  has: _executeSwapWithFee(params, maintainerSig, msg.sender, executionFeeNative);
  says: singleChainSwap swaps for the caller with no user signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: lock-from
  source: '0x9b7d662271af6ad17109cd40f9aec9bbdc211685'
  file: contracts/LiquidityPool.sol
  line: 418
  has: IERC20(base.token).safeTransferFrom(base.user, address(this), base.amount);
  says: lockSource pulls from the user's approval with no user signature
  for:
  - action
  - evidence-2
  - justification
- id: no1271
  bytecode: '0x9b7d662271af6ad17109cd40f9aec9bbdc211685'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - evidence-1
  - what
- id: no1271l
  bytecode: '0x9b7d662271af6ad17109cd40f9aec9bbdc211685'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the code
  for:
  - evidence-1
  - what
- id: paused
  call: '0xcfc1bc6013ed89d484c626dd9ee5eb7bc1a1d9da'
  fn: paused()(bool)
  is: 'false'
  says: the pool is not paused at the block
  for:
  - evidence-3
- id: ccm-count
  call: '0xcfc1bc6013ed89d484c626dd9ee5eb7bc1a1d9da'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x3d0ceed088567eb1d2a7213f96f831bc48c54e8a5bc4bb0b083f21375ae4014a'
  is: '3'
  says: three accounts hold CROSS_CHAIN_MANAGER_ROLE
  for:
  - evidence-3
- id: rm-count
  call: '0xcfc1bc6013ed89d484c626dd9ee5eb7bc1a1d9da'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xa0121e0c2fe71ea0a4b5d0acb929c8e4e72578ecf3cce9464d4349280bc171d2'
  is: '1'
  says: one account holds ROUTING_MODULE_ROLE
  for:
  - evidence-3
- id: rm-member
  call: '0xcfc1bc6013ed89d484c626dd9ee5eb7bc1a1d9da'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xa0121e0c2fe71ea0a4b5d0acb929c8e4e72578ecf3cce9464d4349280bc171d2'
  - '0'
  is: '0xc6d27843426f31ef378d0c2101384519811933cf'
  says: the routing module is 0xc6d27843426f31ef378d0c2101384519811933cf
  for:
  - notes
- id: rm-impl
  storage: '0xc6d27843426f31ef378d0c2101384519811933cf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000cfa0b12c439a6059b1288223636adf78076b992e'
  says: the routing module is a proxy of 0xcfa0b12c439a6059b1288223636adf78076b992e
  for:
  - notes
- id: rm-lock
  bytecode: '0xcfa0b12c439a6059b1288223636adf78076b992e'
  has: d87a81f8
  says: the routing module's code holds the pool's unsigned lockSource selector
  for:
  - notes
- id: rm-locksig
  bytecode: '0xcfa0b12c439a6059b1288223636adf78076b992e'
  has: aa03985b
  says: and the signed lockSourceWithSignature selector
  for:
  - notes
- id: htlc-lock-open
  source: '0xcfa0b12c439a6059b1288223636adf78076b992e'
  file: contracts/CrossChainHTLC.sol
  line: 159
  has: function lockSource(HtlcLockSource calldata params, uint256 executionFeeNative) external payable nonReentrant
    whenNotPaused {
  says: the routing module's unsigned lockSource has no role gate
  for:
  - notes
- id: htlc-onlyuser
  source: '0xcfa0b12c439a6059b1288223636adf78076b992e'
  file: contracts/CrossChainHTLC.sol
  line: 213
  has: if (msg.sender != htlc.base.user) revert OnlyUser();
  says: it must be called by the user itself
  for:
  - notes
- id: htlc-to-pool
  source: '0xcfa0b12c439a6059b1288223636adf78076b992e'
  file: contracts/CrossChainHTLC.sol
  line: 223
  has: ILiquidityPool(pool).lockSource(htlc.base, htlc.nonce, untilTs);
  says: and calls the pool's approval-based lockSource
  for:
  - notes
- id: permit-swap
  source: '0x9b7d662271af6ad17109cd40f9aec9bbdc211685'
  file: contracts/LiquidityPool.sol
  line: 335
  has: token.safePermit(
  says: singleChainSwapWithPermit asks the token's own permit
  for:
  - what
- id: permit-fallback
  source: '0x9b7d662271af6ad17109cd40f9aec9bbdc211685'
  file: contracts/libraries/SafePermit.sol
  line: 38
  has: currentAllowance >= value,
  says: when the permit fails the route needs an existing approval
  for:
  - what
- id: rlusd-wl
  call: '0xcfc1bc6013ed89d484c626dd9ee5eb7bc1a1d9da'
  fn: isWhitelisted(address)(bool)
  args:
  - '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  is: 'true'
  says: RLUSD is whitelisted in the pool
  for:
  - what
- id: rlusd-permit
  selector: '0x9747a0d261c2d56eb93f542068e5d1e23170fa9e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: RLUSD has an EIP-2612 permit
  for:
  - notes
- id: rlusd-ecdsa
  source: '0x9747a0d261c2d56eb93f542068e5d1e23170fa9e'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: RLUSD's permit recovers with ECDSA
  for:
  - what
- id: rlusd-no1271
  bytecode: '0x9747a0d261c2d56eb93f542068e5d1e23170fa9e'
  has: 1626ba7e
  absent: true
  says: RLUSD never asks ERC-1271
  for:
  - what
- id: pol
  source: '0x9b7d662271af6ad17109cd40f9aec9bbdc211685'
  file: contracts/LiquidityPool.sol
  line: 23
  has: Protocol-owned liquidity pool for 1:1 swaps and cross-chain swaps
  says: the pool is the protocol's own liquidity
  for:
  - whose
- id: deposit-admin
  source: '0x9b7d662271af6ad17109cd40f9aec9bbdc211685'
  file: contracts/LiquidityPool.sol
  line: 223
  has: ) external override onlyRole(DEFAULT_ADMIN_ROLE) nonReentrant {
  says: only the admin deposits liquidity
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-cfc1bc60, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2 and justification: ''loses only those signed routes'' is wrong. singleChainSwapWithPermit
    and lockSourceWithPermit use the token''s permit; RLUSD, whitelisted here, recovers that permit with ECDSA only
    (no ERC-1271), so a code user loses those routes too unless it has already approved. Say it loses the signed
    swap and lock, and the permit routes for tokens whose permit is ECDSA-only such as RLUSD.; whose: not established,
    but it can be: the pool is the protocol''s own liquidity (natspec, admi (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LiquidityPool EIP-1967 proxy (implementation 0x9b7d...1685; protocol-owned liquidity deposited
    only by the admin: whose operator; not paused). singleChainSwapWithSignature and lockSourceWithSignature (relayed
    by role holders) accept only the named user''s ECDSA signature, no ERC-1271; the user can swap directly with
    singleChainSwap and lock by calling the routing module 0xc6d2...33cf''s lockSource itself. Re-rated LOW -> INFORMATIONAL
    PQ-19 notice, impact liveness. The maintainer quote key is the separate card liquiditypool-cfc1bc60-rotate-signer-before-migrating.
    Refuter disagreed on three points, all corrected by the reader with its checks: the permit routes call the token''s
    own permit (RLUSD''s is ECDSA only), so a user with code also loses them unless it approved first; whose is
    operator; the action names the routing module''s lockSource that the user calls itself. Resubmitted ACCEPTED.'
related: []
---

## What happens

The pool swaps whitelisted tokens for a user who calls it directly, and lets role holders relay a swap or a cross-chain lock the user signed with ECDSA. A user with real code loses those signed routes, and the permit routes for tokens like RLUSD unless approved first; a delegation keeps both.

## Evidence

- [singleChainSwapWithSignature](https://etherscan.io/address/0x9b7d662271af6ad17109cd40f9aec9bbdc211685#code) and lockSourceWithSignature recover the user's signature with ECDSA and require the user named; neither asks ERC-1271.
- [singleChainSwap](https://etherscan.io/address/0x9b7d662271af6ad17109cd40f9aec9bbdc211685#code) takes the tokens from the caller itself, and lockSource from the user's approval, with no user signature.
- [LiquidityPool](https://etherscan.io/address/0x9b7d662271af6ad17109cd40f9aec9bbdc211685#code) is not paused; three cross-chain managers and one routing module hold the roles that relay the signed routes.

## Reviewer notes

### Mechanism

The 170-byte EIP-1967 proxy runs LiquidityPool 0x9b7d...1685. singleChainSwapWithSignature (lines 380-407, CROSS_CHAIN_MANAGER_ROLE only) hashes the swap with the user's address and fee under EIP-712, recovers signatureData.userSignature with OpenZeppelin ECDSA.recover (Solidity ecrecover, all gas) and reverts unless it equals signatureData.user (398-399), then pulls the user's tokens and swaps. lockSourceWithSignature (484-521, ROUTING_MODULE_ROLE only) does the same for a cross-chain lock and requires base.user (505-507). The direct twins need no user signature: singleChainSwap (316-327) pulls from msg.sender and swaps for msg.sender; lockSource (410-422) pulls from base.user's approval when the routing module calls it. Both swap routes still need the maintainer's quote signature (_validateSwapLocal), which is the separate stored-key issue. The routing module 0xc6d27843426f31ef378d0c2101384519811933cf is a proxy whose implementation code holds both pool lock selectors.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 route for users with code: the implementation holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: the maintainer key that signs every swap quote: a separate stored-key issue with its own card (liquiditypool-cfc1bc60-rotate-signer-before-migrating); the family replay 0x7e3232a7...d023 recovers the maintainer, so it belongs there and is not cited.
- Ruled out: the permit and Permit2 routes: the signature there is checked by the token or Permit2, not by this pool.
- Ruled out: a fixed gas budget: ECDSA.recover uses Solidity's ecrecover with all gas, so nothing fails with nobody migrating.
- Ruled out: the filed card liquiditypool-cfc1bc60-signed-shortcut-lost rated this LOW; a lost shortcut that needs the user to migrate first is a migration notice, INFORMATIONAL.
- Ruled out: refuter corrections (reader): the permit routes call the token's own permit (RLUSD's is ECDSA only), so they fail for a user with code unless it approved first; the pool is protocol-owned liquidity deposited only by the admin, so whose is operator; the approval-based lock is the routing module 0xc6d2...33cf's lockSource, which the user must call itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
