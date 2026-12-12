---
id: tokengateway-edb0c764-rotate-signer-before-migrating
format: 2
title: TokenGateway withdrawals stop if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Its signatures, issued vouchers included, fail once the signer's account takes real code; a new signer
  must sign again.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xedb0c764f813fe4622eadd202af77ca8ab16973c'
  name: TokenGateway
  code: verified
  code_url: https://etherscan.io/address/0xedb0c764f813fe4622eadd202af77ca8ab16973c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x93713d9da791a369b9a2a32630f5dde645e8e625'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer key with batchAddSigners before the owner's account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: entry
  source: '0xedb0c764f813fe4622eadd202af77ca8ab16973c'
  file: contracts/TokenGateway.sol
  lines:
  - 82
  - 89
  has: ) external nonReentrant whenNotPaused {
  says: withdrawTokens has no caller check; it runs for anyone while the contract is not paused
  for:
  - what
- id: recover
  source: '0xedb0c764f813fe4622eadd202af77ca8ab16973c'
  file: contracts/TokenGateway.sol
  line: 99
  has: address _signer = ECDSA.recover(
  says: the signer of the withdrawal is recovered with OpenZeppelin ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xedb0c764f813fe4622eadd202af77ca8ab16973c'
  file: contracts/TokenGateway.sol
  lines:
  - 114
  - 116
  has: if (!signers[_signer]) {
  says: the recovered address must be in the stored signers mapping, else the call reverts with TokenGateway__InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xedb0c764f813fe4622eadd202af77ca8ab16973c'
  file: contracts/TokenGateway.sol
  lines:
  - 129
  - 133
  has: IERC20(_token).safeTransfer(_receiver, _amount);
  says: an accepted withdrawal pays the token from the contract's own balance, and reverts if the balance is short
  for:
  - what
- id: libzero
  source: '0xedb0c764f813fe4622eadd202af77ca8ab16973c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 142
  - 144
  has: if (signer == address(0)) {
  says: the library treats a recovery of zero as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: librevert
  source: '0xedb0c764f813fe4622eadd202af77ca8ab16973c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 167
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature on an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: addsigners
  source: '0xedb0c764f813fe4622eadd202af77ca8ab16973c'
  file: contracts/TokenGateway.sol
  lines:
  - 170
  - 181
  has: function batchAddSigners(address[] calldata _signers) external onlyOwner {
  says: the owner can add signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rmsigners
  source: '0xedb0c764f813fe4622eadd202af77ca8ab16973c'
  file: contracts/TokenGateway.sol
  lines:
  - 183
  - 193
  has: function batchRemoveSigners(
  says: the owner can remove signers
  for:
  - action
- id: onlyowner
  source: '0xedb0c764f813fe4622eadd202af77ca8ab16973c'
  file: contracts/TokenGateway.sol
  lines:
  - 57
  - 61
  has: if (msg.sender != owner) {
  says: owner functions check only the caller's address, which still works from an account with real code
  for:
  - evidence-2
  - justification
  - what
- id: govrecover
  source: '0xedb0c764f813fe4622eadd202af77ca8ab16973c'
  file: contracts/TokenGateway.sol
  lines:
  - 199
  - 212
  has: function governanceRecover(
  says: the owner can move any ETH or token out without a signature
  for:
  - whose
- id: owner
  call: '0xedb0c764f813fe4622eadd202af77ca8ab16973c'
  fn: owner()(address)
  is: '0x93713d9da791a369b9a2a32630f5dde645e8e625'
  says: the owner is 0x9371...e625
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: ownersigner
  call: '0xedb0c764f813fe4622eadd202af77ca8ab16973c'
  fn: signers(address)(bool)
  args:
  - '0x93713d9da791a369b9a2a32630f5dde645e8e625'
  is: true
  says: the owner's own address is a signer
  for:
  - action
  - evidence-2
  - what
- id: ownercode
  code: '0x93713d9da791a369b9a2a32630f5dde645e8e625'
  is: empty
  says: the owner and signer account has no code
  for:
  - action
  - evidence-2
- id: ownernonce
  nonce: '0x93713d9da791a369b9a2a32630f5dde645e8e625'
  is: 7
  says: the owner has sent 7 transactions
  for:
  - notes
- id: ownernonce6
  nonce: '0x93713d9da791a369b9a2a32630f5dde645e8e625'
  is: 6
  at: 24413170
  says: the owner had sent 6 transactions at block 24,413,170
  for:
  - notes
- id: ownernonce7
  nonce: '0x93713d9da791a369b9a2a32630f5dde645e8e625'
  is: 7
  at: 24413171
  says: the owner sent its 7th and last transaction at block 24,413,171
  for:
  - notes
- id: paused
  call: '0xedb0c764f813fe4622eadd202af77ca8ab16973c'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: usdt
  call: '0xedb0c764f813fe4622eadd202af77ca8ab16973c'
  fn: supportedTokens(address)(bool)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: true
  says: USDT is a supported token
  for:
  - what
- id: ethnot
  call: '0xedb0c764f813fe4622eadd202af77ca8ab16973c'
  fn: supportedTokens(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: ETH (address zero) is not a supported token
  for:
  - what
- id: usdtbal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xedb0c764f813fe4622eadd202af77ca8ab16973c'
  is: 0
  says: the contract holds 0 USDT
  for:
  - what
  - whose
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xedb0c764f813fe4622eadd202af77ca8ab16973c'
  is: 0
  says: the contract holds 0 ETH
  for:
  - what
  - whose
- id: predeploy
  code: '0xedb0c764f813fe4622eadd202af77ca8ab16973c'
  is: empty
  at: 24377418
  says: the contract had no code at block 24,377,418
  for:
  - notes
- id: deploy
  code: '0xedb0c764f813fe4622eadd202af77ca8ab16973c'
  is: contract
  at: 24377419
  says: the contract was deployed at block 24,377,419
  for:
  - notes
- id: signerbefore
  storage: '0xedb0c764f813fe4622eadd202af77ca8ab16973c'
  slot: '0x629e62c0edc2d2c0e51c5596cb9c8094bbbf4b2bc1cbb6fe0f5848e1c7f0f313'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  at: 24377435
  says: the owner was not a signer at block 24,377,435
  for:
  - notes
- id: signerat
  storage: '0xedb0c764f813fe4622eadd202af77ca8ab16973c'
  slot: '0x629e62c0edc2d2c0e51c5596cb9c8094bbbf4b2bc1cbb6fe0f5848e1c7f0f313'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  at: 24377436
  says: the owner became a signer at block 24,377,436
  for:
  - notes
- id: usdtbefore
  storage: '0xedb0c764f813fe4622eadd202af77ca8ab16973c'
  slot: '0xf4f699a1ef35e64890828cc562d137cceeab28af8455567ef14b6ec385c8e441'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  at: 24377437
  says: USDT was not supported at block 24,377,437
  for:
  - notes
- id: usdtat
  storage: '0xedb0c764f813fe4622eadd202af77ca8ab16973c'
  slot: '0xf4f699a1ef35e64890828cc562d137cceeab28af8455567ef14b6ec385c8e441'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  at: 24377438
  says: USDT became a supported token at block 24,377,438
  for:
  - notes
- id: simzero
  call: '0xedb0c764f813fe4622eadd202af77ca8ab16973c'
  fn: withdrawTokens(address,uint256,address,string,uint256,bytes)()
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - 1000000
  - '0x2222222222222222222222222222222222222222'
  - user1
  - 1
  - '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  reverts_with: '0xf645eedf'
  says: a signature that recovers zero, as EIP-8151 returns for a signer with real code, reverts with ECDSAInvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: simstranger
  call: '0xedb0c764f813fe4622eadd202af77ca8ab16973c'
  fn: withdrawTokens(address,uint256,address,string,uint256,bytes)()
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - 1000000
  - '0x2222222222222222222222222222222222222222'
  - user1
  - 1
  - '0xedfa2e903e8d4cc7ff1190bfa7387b6370eddf70bf5901578f9e3b82a725bada5f681b9012e6135e134e7277222281a144a49582789b444c874b5096e9e72e761c'
  reverts_with: '0xab6d6a39'
  says: a valid signature from a key that is not a signer reverts with TokenGateway__InvalidSignature
  for:
  - notes
- id: simempty
  call: '0xedb0c764f813fe4622eadd202af77ca8ab16973c'
  fn: withdrawTokens(address,uint256,address,string,uint256,bytes)()
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - 1000000
  - '0x2222222222222222222222222222222222222222'
  - user1
  - 1
  - '0xedfa2e903e8d4cc7ff1190bfa7387b6370eddf70bf5901578f9e3b82a725bada5f681b9012e6135e134e7277222281a144a49582789b444c874b5096e9e72e761c'
  override:
    '0xedb0c764f813fe4622eadd202af77ca8ab16973c':
      stateDiff:
        '0xc651ee22c6951bb8b5bd29e8210fb394645a94315fe10eff2cc73de1aa75c137': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xfcbd6bfb'
  says: with the test key made a signer, the call passes the signature check and reverts with TokenGateway__InsufficientBalance
  for:
  - what
- id: simfunded
  call: '0xedb0c764f813fe4622eadd202af77ca8ab16973c'
  fn: withdrawTokens(address,uint256,address,string,uint256,bytes)()
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - 1000000
  - '0x2222222222222222222222222222222222222222'
  - user1
  - 1
  - '0xedfa2e903e8d4cc7ff1190bfa7387b6370eddf70bf5901578f9e3b82a725bada5f681b9012e6135e134e7277222281a144a49582789b444c874b5096e9e72e761c'
  override:
    '0xedb0c764f813fe4622eadd202af77ca8ab16973c':
      stateDiff:
        '0xc651ee22c6951bb8b5bd29e8210fb394645a94315fe10eff2cc73de1aa75c137': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0xdac17f958d2ee523a2206206994597c13d831ec7':
      stateDiff:
        '0x92488f068569d0d042dd6b9fb7f73daed21b255a5ef1c602baa9b5855c73b231': '0x00000000000000000000000000000000000000000000000000000000000f4240'
  is: []
  says: the same withdrawal pays once 1 USDT is placed in the contract's balance
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-edb0c764, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''its signatures fail until the owner adds a new signer'' is not exact. The migrated
    key''s signatures, vouchers users already hold included, fail for good; adding a signer only lets new signatures
    by that key pass. Say: ''If that account takes real code, its signatures, vouchers already issued included,
    stop counting; withdrawals resume only with signatures from a new signer the owner adds; an EIP-7702 delegation
    keeps working.'' (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TokenGateway: USDT withdrawals pay only when ECDSA recovers a stored signer; the owner''s own
    EOA 0x9371 is the only signer ever added. A zero recovery reverts ECDSAInvalidSignature. The owner can add a
    signer with batchAddSigners and move funds with governanceRecover, so it can already void vouchers without migrating:
    PQ-17, not PQ-15. Dormant: not paused but holds 0 USDT and 0 ETH (whose = operator). LOW -> INFORMATIONAL PQ-17,
    liveness. The refuter objected that ''signatures fail until the owner adds a new signer'' was inexact (issued
    vouchers fail for good; only a new signer''s signatures work); I reworded the justification and what-2 and resubmitted.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm ECDSA-only signer withdrawals, owner-controlled signer rotation, and an unpaused path dormant until funded; no duplicate is listed."
  claims: "d9b9f2fe9774eeb342597399f38da430af5015e5f9c9d5049e3ad1202c6cb404"
related: []
---

## What happens

TokenGateway pays USDT withdrawals signed with ECDSA by a stored signer; the owner's account is one. If that account takes real code, its signatures, issued vouchers included, stop counting; only a new signer can sign again. It holds no USDT or ETH, so USDT withdrawals revert until funded.

## Evidence

- [withdrawTokens](https://etherscan.io/address/0xedb0c764f813fe4622eadd202af77ca8ab16973c#code) needs the signer recovered with ECDSA to be in its signer list; a zero recovery reverts with ECDSAInvalidSignature.
- [batchAddSigners](https://etherscan.io/address/0xedb0c764f813fe4622eadd202af77ca8ab16973c#code) lets the owner add signers; the owner, 0x9371...e625, has no code and is itself a signer.

## Reviewer notes

### Mechanism

withdrawTokens (lines 82-134) has no caller check and runs while the contract is not paused. It requires a supported token, a non-zero amount and an unused order, recovers the signer of the personal-sign hash of (token, amount, receiver, userId, orderId, this contract) with OpenZeppelin ECDSA.recover (line 99), and reverts with TokenGateway__InvalidSignature unless the signer is in the signers mapping (line 114). It then marks the order and pays from its own balance (lines 129-133). A recovery of zero, which EIP-8151 returns for a signer with real code, makes the library revert with ECDSAInvalidSignature (ECDSA lines 142-144 and 167), as a simulated call with a zero signature shows. The owner adds and removes signers with batchAddSigners and batchRemoveSigners (lines 170-193) and can move any ETH or token out without a signature with governanceRecover (lines 199-212); onlyOwner checks only the caller. The contract was deployed at block 24,377,419; the owner became a signer at block 24,377,436 and USDT a supported token at block 24,377,438; ETH is not supported. At the block the owner is 0x9371...e625, an account with no code that has sent 7 transactions, the last at block 24,413,171. The contract is not paused and holds 0 USDT and 0 ETH, so a valid signature from a signer reverts with TokenGateway__InsufficientBalance; with 1 USDT placed in its balance the same call pays. The signed path is dormant: anyone can fund it, and then it is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with real code: withdrawTokens only looks up the recovered address in the signers mapping (lines 99-116).
- Ruled out: a fixed gas budget for the recovery: OpenZeppelin ECDSA calls Solidity's built-in ecrecover (ECDSA line 142), which forwards the remaining gas, so nothing here fails under EIP-8151 with nobody migrating.
- Ruled out: locked funds: governanceRecover lets the owner move any ETH or token out by a direct call, with no signature (lines 199-212).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
