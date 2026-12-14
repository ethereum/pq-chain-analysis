---
id: liquiditypool-578ad20e-rotate-signer-before-migrating
format: 2
title: 'LiquidityPool: replace the MPC borrow key before its account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the stored MPC key moves its account to real code; the admin, a plain account, can
  set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x578ad20ec27e11b3772f91cc6f435d782cc362ea'
  name: LiquidityPool
  code: verified
  code_url: https://etherscan.io/address/0x578ad20ec27e11b3772f91cc6f435d782cc362ea#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the MPC key's account moves to real code, set a new key with setMPCAddress.
evidence_level: source
checks:
- id: recover
  source: '0x578ad20ec27e11b3772f91cc6f435d782cc362ea'
  file: contracts/LiquidityPool.sol
  line: 454
  has: address signer = digest.recover(signature);
  says: each borrow signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x578ad20ec27e11b3772f91cc6f435d782cc362ea'
  file: contracts/LiquidityPool.sol
  line: 455
  has: require(signer == mpcAddress, InvalidSignature());
  says: the recovered address must equal the stored mpcAddress
  for:
  - evidence-1
  - justification
  - what
- id: v-borrow
  source: '0x578ad20ec27e11b3772f91cc6f435d782cc362ea'
  file: contracts/LiquidityPool.sol
  line: 173
  has: _validateMPCSignatureWithCaller(borrowToken, amount, target, targetCallData, nonce, deadline, signature);
  says: borrow validates the MPC signature before lending
  for:
  - what
- id: usdc-only
  source: '0x578ad20ec27e11b3772f91cc6f435d782cc362ea'
  file: contracts/LiquidityPool.sol
  line: 494
  has: require(borrowToken == address(ASSETS), InvalidBorrowToken());
  says: only the ASSETS token can be borrowed
  for:
  - what
- id: assets
  call: '0x578ad20ec27e11b3772f91cc6f435d782cc362ea'
  fn: ASSETS()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the pool's asset is USDC
  for:
  - what
- id: zero
  source: '0x578ad20ec27e11b3772f91cc6f435d782cc362ea'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 149
  - 150
  has: if (signer == address(0)) {
  says: a zero recovery is an invalid signature, so recover reverts
  for:
  - what
- id: setter
  source: '0x578ad20ec27e11b3772f91cc6f435d782cc362ea'
  file: contracts/LiquidityPool.sol
  lines:
  - 315
  - 319
  has: function setMPCAddress(address mpcAddress_) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: setMPCAddress replaces the stored key and needs the admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  call: '0x578ad20ec27e11b3772f91cc6f435d782cc362ea'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xdbd91ad22be5304e385b7b0a2cfe91164e416e11'
  is: 'true'
  says: 0xdbd9…6e11 holds the admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admineoa
  code: '0xdbd91ad22be5304e385b7b0a2cfe91164e416e11'
  is: empty
  says: the admin account has no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminnonce
  nonce: '0xdbd91ad22be5304e385b7b0a2cfe91164e416e11'
  is: 48
  says: the admin account has sent 48 transactions
  for:
  - notes
- id: granted
  logs: '0x578ad20ec27e11b3772f91cc6f435d782cc362ea'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 23791522
  to: 23791522
  has: dbd91ad22be5304e385b7b0a2cfe91164e416e11
  says: the admin role was granted to 0xdbd9…6e11 at deployment
  for:
  - notes
- id: rotate-sim
  call: '0x578ad20ec27e11b3772f91cc6f435d782cc362ea'
  data: '0xc424c39d000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xdbd91ad22be5304e385b7b0a2cfe91164e416e11'
  is: 0x
  says: setMPCAddress called by the admin succeeds
  for:
  - action
  - evidence-2
  - justification
- id: mpc
  call: '0x578ad20ec27e11b3772f91cc6f435d782cc362ea'
  fn: mpcAddress()(address)
  is: '0x6adaf8c96151962198a9b73132c16e99f4682eb5'
  says: the stored MPC key at the block
  for:
  - evidence-1
- id: mpccode
  code: '0x6adaf8c96151962198a9b73132c16e99f4682eb5'
  is: empty
  says: the MPC key's account has no code
  for:
  - evidence-1
- id: paused
  call: '0x578ad20ec27e11b3772f91cc6f435d782cc362ea'
  fn: paused()(bool)
  is: 'false'
  says: the pool is not paused
  for:
  - notes
- id: bpaused
  call: '0x578ad20ec27e11b3772f91cc6f435d782cc362ea'
  fn: borrowPaused()(bool)
  is: 'false'
  says: borrowing is not paused
  for:
  - notes
- id: deposited
  call: '0x578ad20ec27e11b3772f91cc6f435d782cc362ea'
  fn: totalDeposited()(uint256)
  is: '0'
  says: nothing is recorded as deposited
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x578ad20ec27e11b3772f91cc6f435d782cc362ea'
  is: '0'
  says: the pool holds no ETH
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x578ad20ec27e11b3772f91cc6f435d782cc362ea'
  is: '0'
  says: the pool holds no USDC
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x578ad20ec27e11b3772f91cc6f435d782cc362ea'
  is: '0'
  says: the pool holds no WETH
  for:
  - what
- id: signer7702
  code: '0x2d5b6c193c39d2aecb4a99052074e6f325258a0f'
  is: delegation
  says: signerAddress holds an EIP-7702 delegation
  for:
  - notes
- id: signeraddr
  call: '0x578ad20ec27e11b3772f91cc6f435d782cc362ea'
  fn: signerAddress()(address)
  is: '0x2d5b6c193c39d2aecb4a99052074e6f325258a0f'
  says: the pool's ERC-1271 signer
  for:
  - notes
- id: mpcnonce
  nonce: '0x6adaf8c96151962198a9b73132c16e99f4682eb5'
  is: 0
  says: the MPC key's account has nonce 0
  for:
  - notes
- id: erc1271
  source: '0x578ad20ec27e11b3772f91cc6f435d782cc362ea'
  file: contracts/LiquidityPool.sol
  lines:
  - 549
  - 558
  has: if (signerAddress.code.length == 0) {
  says: isValidSignature asks a signer with code through ERC-1271
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-578ad20e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LiquidityPool 0x578ad20e. Its four borrow functions call _validateSig, which recovers the signature
    with OpenZeppelin ECDSA and requires it to match the stored mpcAddress 0x6ada…2eb5 (no code, nonce 0). There
    is no ERC-1271 branch on this path, and a zero recovery reverts. setMPCAddress needs DEFAULT_ADMIN_ROLE. That
    role was granted at deployment (block 23,791,522) to 0xdbd9…6e11, which still holds it, has no code and has
    nonce 48. A simulated setMPCAddress from it succeeds. paused and borrowPaused are false. The pool holds no ETH,
    USDC or WETH and totalDeposited is 0, so it is dormant: it lends nothing until funded. The pool''s isValidSignature
    asks a signer with code through ERC-1271 first; its signer has an EIP-7702 delegation, so that path is not affected.
    Rated INFORMATIONAL, PQ-17 rotate-signer-before-migrating. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned reads confirm MPC-only ECDSA borrows, successful admin key rotation, and an unfunded dormant path; no duplicate is listed."
  claims: "4693208fafa8544b63c89ccdbf4f09ea243e4f60c67196e2362b6848bc035fc3"
related: []
---

## What happens

This pool lends USDC on borrows signed with ECDSA by its stored MPC key, which an admin account without code can replace. If that key's account takes real code, signed borrows revert; an EIP-7702 delegation keeps working. It holds no ETH, USDC or WETH, so it lends nothing until funded.

## Evidence

- [_validateSig](https://etherscan.io/address/0x578ad20ec27e11b3772f91cc6f435d782cc362ea#code) recovers each borrow signature with ECDSA and requires the stored MPC key 0x6ada…2eb5, which has no code.
- [setMPCAddress](https://etherscan.io/address/0x578ad20ec27e11b3772f91cc6f435d782cc362ea#code) replaces that key; the admin role is held by 0xdbd9…6e11, an account with no code.

## Reviewer notes

### Mechanism

borrow, borrowMany, borrowAndSwap and borrowAndSwapMany (LiquidityPool.sol lines 163-272) each carry whenNotPaused and whenBorrowNotPaused, build an EIP-712 digest over the caller, tokens, amounts, target, calldata, nonce and deadline, and call _validateSig (lines 453-459). It recovers the signer with OpenZeppelin ECDSA 5.1 and requires it to equal the stored mpcAddress (0x6adaf8c96151962198a9b73132c16e99f4682eb5, no code, nonce 0). _borrowLogic (line 494) accepts only ASSETS, which is USDC. ECDSA.recover reverts when the precompile returns zero (lines 149-150), so under EIP-8151 a key whose account has real code makes every signed borrow revert. setMPCAddress (lines 315-319) is DEFAULT_ADMIN_ROLE only; that role was granted at deployment (block 23,791,522) to 0xdbd91ad22be5304e385b7b0a2cfe91164e416e11, which still holds it, has no code and nonce 48; a simulated setMPCAddress from it succeeds. At the block paused and borrowPaused are false and totalDeposited is 0; the pool holds no ETH, USDC or WETH, so the path is dormant: the admin can grant LIQUIDITY_ADMIN_ROLE (its role admin is the admin role) and anyone can fund it through depositWithPull.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the MPC key: _validateSig (lines 453-459) only recovers with ECDSA and compares.
- Ruled out: the pool's own isValidSignature (lines 549-558): it asks signerAddress through ERC-1271 when that account has code; signerAddress 0x2d5b…8a0f holds an EIP-7702 delegation, so EIP-8151 changes nothing there.
- Ruled out: a direct path for the same act: no function lends without the MPC signature; withdraw and withdrawProfit are role-only and make no target call.
- Ruled out: a path closed for good: paused and borrowPaused are false at the block, and the admin role is held by a live account.
- Ruled out: a break with nobody migrating: OpenZeppelin ECDSA calls the precompile with all remaining gas; the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
