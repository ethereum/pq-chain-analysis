---
id: coordinator-2a607055-sender-gas-limits
format: 2
title: Coordinator payments sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: A sender's tight gas limit runs out when the signature check costs more; a higher limit fixes it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  name: Coordinator
  code: verified
  code_url: https://etherscan.io/address/0x2a6070558151d47410ce9e72f8a3483946e5cf35#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6d1e1634e1fcc463d682123868a0567a27f2b7b6'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Re-estimate the gas limits of makePaymentFromCollateral and withdrawAsset calls under EIP-8151 before it
  activates.
evidence_level: onchain
checks:
- id: ecdsa
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  line: 1567
  has: address recoveredAddress = digest.recover(_signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-3
  - what
- id: match
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  lines:
  - 1568
  - 1572
  has: if (!isExecutor && !isPublisher) { revert InvalidSignature(); }
  says: the recovered address must be a stored executor or publisher, else the call reverts
  for:
  - evidence-3
  - what
- id: ecrecover
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with Solidity's ecrecover and names no gas amount
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ozver
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 2
  has: last updated v4.9.0
  says: the recovery library is OpenZeppelin ECDSA 4.9.0
  for:
  - notes
- id: allgas
  bytecode: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  has: 60015afa
  says: the runtime code calls precompile 1 with all remaining gas (PUSH1 1, GAS, STATICCALL)
  for:
  - action
  - justification
  - what
- id: pay-open
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  lines:
  - 1036
  - 1044
  has: bytes calldata _signature, string calldata _teamId ) external {
  says: makePaymentFromCollateral is open to any caller
  for:
  - notes
- id: pay
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  line: 1199
  has: _verifySignature(_collateralProxy, messageHash, _salt, _signature);
  says: a payment out of a collateral contract checks the executor or publisher signature
  for:
  - evidence-1
  - justification
  - what
- id: pay-transfer
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  lines:
  - 1202
  - 1209
  has: _transferCollateralNative( _collateralProxy, _asset, _amountNative, treasury,
  says: a signed payment then moves the asset from the collateral contract to the treasury
  for:
  - what
  - whose
- id: withdraw
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  line: 1000
  has: _verifySignature(_collateralProxy, messageHash, _executorPublisherSalt, _executorPublisherSignature);
  says: withdrawAsset checks the executor or publisher signature
  for:
  - evidence-2
  - what
- id: wd-admins
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  lines:
  - 1003
  - 1011
  has: collateral.verifyWithdrawAdminSignatures(
  says: withdrawAsset also has the collateral contract verify its admins' signatures
  for:
  - evidence-2
- id: withdraw-transfer
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  line: 1015
  has: _transferCollateralCommon(_collateralProxy, _asset, _recipient, _amountNative, 0, _directTransfer);
  says: withdrawAsset then moves the asset from the user's collateral contract to the recipient
  for:
  - what
  - whose
- id: expiry
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  lines:
  - 372
  - 377
  has: if (block.timestamp > _expiresAt) { revert InvalidSignature(); }
  says: the time guard is the expiry the caller passes with the signature
  for:
  - what
- id: supported
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  lines:
  - 1187
  - 1189
  has: onlySupportedAsset(_asset) activeSignature(_expiresAt)
  says: a signed payment needs a supported asset and an unexpired signature
  for:
  - what
- id: pull
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  line: 1517
  has: ICollateral(_collateralProxy).withdrawERC20Asset(_asset, _recipient, _amountNativeFinal + _feeNative);
  says: the coordinator has the collateral contract send the token, so that contract must accept its call
  for:
  - what
- id: addasset
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  lines:
  - 556
  - 563
  has: ) external onlyOwner {
  says: only the owner adds a supported asset
  for:
  - notes
- id: rmasset
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  line: 589
  has: function removeSupportedAsset(address _asset) external onlyOwner {
  says: only the owner removes a supported asset
  for:
  - notes
- id: nopause
  selector: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  fn: pause()
  absent: true
  says: the code has no pause()
  for:
  - what
- id: nopaused
  selector: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  fn: paused()
  absent: true
  says: nor a paused() flag
  for:
  - what
- id: tx-pay
  tx: '0xb1ab0c075f8673f72c3ae70930a36e8e33475adc7dbf5c5dc275b40788483b99'
  to: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  ok: true
  says: a real makePaymentFromCollateral sent straight to this coordinator succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tx-wd
  tx: '0x32eb97eac7a5d660f691f08a33c03df1ec3f0fb12a0516cda593b954bd011dca'
  to: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  ok: true
  says: a real withdrawAsset sent straight to this coordinator succeeded
  for:
  - action
  - evidence-2
- id: executor0
  call: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  fn: executors(uint256)(address)
  args:
  - 0
  is: '0xb92949bdf09f4193599ae7700211751ab5f74acd'
  says: an executor key is stored at the block
  for:
  - what
- id: asset-ok
  call: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  fn: getAssetAmountCents(address,uint256)(uint256,uint8)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - 12000000000
  is:
  - 1200000
  - 6
  says: USDT, the asset of the cited payment, is supported and priced at the block
  for:
  - what
- id: factory
  call: '0x922c7f45447883a27f0b5b59f87dc0aca70f68bc'
  fn: factory()(address)
  is: '0x31ebf70312f488d0bdac374b340f0d01dbf153b5'
  says: the factory of the collateral contract the cited payment drew on
  for:
  - what
- id: coord
  call: '0x31ebf70312f488d0bdac374b340f0d01dbf153b5'
  fn: coordinator()(address)
  is: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  says: that factory names this coordinator, so its collateral contracts accept its calls
  for:
  - what
- id: owner
  call: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  fn: owner()(address)
  is: '0x6d1e1634e1fcc463d682123868a0567a27f2b7b6'
  says: the owner at the block, who adds and removes assets, executors and publishers
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-2a607055, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Coordinator copy in use: signed payments and withdrawals recover one executor or publisher signature
    (OpenZeppelin ECDSA 4.9) with all remaining gas; no pause, and the path is live at the block. A real payment
    (0xb1ab0c07) used 135,899 of its 137,021 gas and a withdrawal (0x32eb97ea) 170,770 of 173,293, less room than
    a cold recovery adds under EIP-8151. PQ-18 LOW, a candidate: the row''s dossier lists no replay, so the card
    rests on the gas figures and asks for the replay runs. Fix: senders re-estimate their gas limits. No correction
    by the reader. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: payment 0xb1ab0c07 used 135,899 of 137,021 gas; _verifySignature recovers one executor or publisher key with all gas; stated live (no pause, executor set, factory names it); candidate"
  claims: "176ebcf8bf239fc46deba788ddaad919b884bb0d114575f6afc7ae1f5cb08143"
related: [coordinator-2a607055-rotate-signer-before-migrating]
---

## What happens

This coordinator moves assets out of users' collateral contracts when its executor or publisher signs the payment or withdrawal. It has no pause and its signed payments run at the block. A real payment used 135,899 of its 137,021 gas; its signature check costs up to 3,100 more under EIP-8151.

## Evidence

- [A real payment](https://etherscan.io/tx/0xb1ab0c075f8673f72c3ae70930a36e8e33475adc7dbf5c5dc275b40788483b99) used 135,899 of its 137,021 gas limit, less room than EIP-8151 adds for its signature check.
- [A real withdrawal](https://etherscan.io/tx/0x32eb97eac7a5d660f691f08a33c03df1ec3f0fb12a0516cda593b954bd011dca) used 170,770 of its 173,293 gas limit; the collateral contract checks its admins' signatures too.
- [_verifySignature](https://etherscan.io/address/0x2a6070558151d47410ce9e72f8a3483946e5cf35#code) recovers the signer with ECDSA and reverts unless it is a stored executor or publisher.

## Reviewer notes

### Mechanism

makePaymentFromCollateral (0xa6f0b38e, line 1036), makePaymentFromCollateralForStatement (line 1095) and withdrawAsset (0x4b268241, line 978) are open to any caller. Each calls _verifySignature (lines 1545-1576): OpenZeppelin ECDSA 4.9.0 recover, Solidity's ecrecover with all remaining gas (ECDSA.sol line 139), then InvalidSignature unless the address is in executors or publishers (lines 1568-1572). A payment needs a supported asset and an unexpired signature (lines 1188-1189) and has the collateral contract send the asset to the treasury (lines 1202-1209, 1517); withdrawAsset also has the collateral contract verify its admins' signatures (lines 1003-1011). Tx 0xb1ab0c07 (block 26,395,954) is a direct call from 0xb7e13876 paying USDT out of collateral 0x922c7f45: gas limit 137,021, used 135,899, 1,122 left, one recovery. Tx 0x32eb97ea (block 26,407,142) is a direct withdrawAsset from 0xd25b25d7 with one admin signature: limit 173,293, used 170,770, 2,523 left, two recoveries (one in the collateral contract). EIP-8151 raises a recovery from 3,000 to up to 6,100 gas. At the block executors(0) is 0xb92949bd, USDT is supported, and the collateral's factory 0x31ebf703 names this coordinator. The owner 0x6d1e1634 adds and removes assets, executors and publishers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in this contract: the only precompile call is Solidity's ecrecover (ECDSA.sol line 139), compiled as PUSH1 1, GAS, STATICCALL (60015afa, once in the runtime code); the sender's limit decides.
- Ruled out: a closed or dormant path: no pause() or paused(); executors(0) is set; getAssetAmountCents answers for USDT at the block; the factory of the collateral that tx 0xb1ab0c07 drew on names this coordinator; the expiry is an argument.
- Ruled out: other signed steps in tx 0xb1ab0c07: a direct call to this address with one recovery, the coordinator's own.
- Ruled out: tx 0x32eb97ea as a failure of the coordinator's check alone: the collateral contract recovers one admin signature in the same call; it is cited only as a call to this address with a tight limit.
- Ruled out: the executor and publisher keys' migration notice (ECDSA only; the owner can rotate them): a separate notice, not folded in.
- Ruled out: the copy 0xc0ca685456363ed2d7521dfc47e0be165a99eb44: same source, its own state and rows; not used here.

### Questions

- No replay of 0xb1ab0c075f8673f72c3ae70930a36e8e33475adc7dbf5c5dc275b40788483b99 or 0x32eb97eac7a5d660f691f08a33c03df1ec3f0fb12a0516cda593b954bd011dca is in this row's dossier (the copy 0xc0ca6854's dossier lists both as failing out of gas under EIP-8151 alone). Please add their today, eip8151 and eip8151_more_gas runs; until then, that a higher limit fixes it rests on the code forwarding all gas to the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
