---
id: stargatepoolmigratable-933597a3-dvn-escrow
format: 2
title: Stargate USDT pool pays out on forgeable LayerZero DVN signatures
status: confirmed
severity: MEDIUM
justification: Four forged ECDSA DVN keys release the pool's tokens; the owner can switch DVNs once post-quantum ones exist.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-14
block: 26625004
contract:
  address: '0x933597a323eb81cae705c5bc29985172fd5a3973'
  name: StargatePoolMigratable
  project: stargate
  label: null
  code: verified
  code_url: https://sourcify.dev/#/lookup/0x933597a323eb81cae705c5bc29985172fd5a3973
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0xbe634b030feaab661300667eaf82510a3a025413'
value:
  usd: 2563504
  whose: mixed
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Move the receive config to DVNs that verify post-quantum signatures, once such DVNs exist.
evidence_level: onchain
checks:
- id: address-config
  call: '0x933597a323eb81cae705c5bc29985172fd5a3973'
  fn: getAddressConfig()((address,address,address,address,address,address))
  is:
  - '0xe171AFcd1E0394b3312e68ca823D5BC87F3Db311'
  - '0xe37f7c80ceD04c4F243C0Fd04A5510D663CB88b5'
  - '0x1041D127b2d4BC700F0F563883bC689502606918'
  - '0x6d6620efa72948c5f68a3c8646d58c00d3f4a980'
  - '0x9b4D17b45d60B8173a5904b85a7bAaeC291E9173'
  - '0x0000000000000000000000000000000000000000'
  says: the pool's messaging contract is Stargate's TokenMessaging
  for:
  - what
  - notes
- id: asset-id
  call: '0x6d6620efa72948c5f68a3c8646d58c00d3f4a980'
  fn: stargateImpls(uint16)(address)
  args:
  - 2
  is: '0x933597a323eb81cae705c5bc29985172fd5a3973'
  says: the messaging contract routes asset 2 deliveries to this pool
  for:
  - what
  - notes
- id: receive-path
  source: '0x6d6620efa72948c5f68a3c8646d58c00d3f4a980'
  file: src/messaging/TokenMessaging.sol
  line: 266
  has: ITokenMessagingHandler(stargate).receiveTokenBus(_origin, _guid, seatNumber, receiver, passenger.amountSD);
  says: a delivered message hands each passenger to the pool its asset id maps to
  for:
  - what
  - notes
- id: pay-only-messaging
  source: '0x933597a323eb81cae705c5bc29985172fd5a3973'
  file: src/StargateBase.sol
  line: 327
  has: onlyCaller(tokenMessaging)
  says: the pool pays out only on a call from its messaging contract
  for:
  - what
  - notes
- id: payout
  source: '0x933597a323eb81cae705c5bc29985172fd5a3973'
  file: src/StargatePool.sol
  line: 270
  has: success = Transfer.transferToken(token, _to, _amountLD);
  says: the pool transfers USDT to the receiver the message names
  for:
  - what
  - evidence-2
  - notes
- id: cap
  source: '0x933597a323eb81cae705c5bc29985172fd5a3973'
  file: src/StargatePool.sol
  line: 252
  has: poolBalanceSD -= _amountSD;
  says: each payout lowers the tracked balance, which reverts past it
  for:
  - what
  - evidence-2
  - notes
- id: held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x933597a323eb81cae705c5bc29985172fd5a3973'
  is: 2565193598246
  says: the pool holds 2,565,193.6 USDT
  for:
  - evidence-1
  - whose
- id: deposit
  source: '0x933597a323eb81cae705c5bc29985172fd5a3973'
  file: src/StargatePool.sol
  lines:
  - 61
  - 66
  has: lp.mint(_receiver, amountLD);
  says: liquidity providers deposit into the pool and receive LP tokens for it
  for:
  - whose
- id: pool-balance
  call: '0x933597a323eb81cae705c5bc29985172fd5a3973'
  fn: poolBalance()(uint256)
  is: 2230455849259
  says: the pool tracks 2,230,455.8 USDT, which caps what a delivery can pay
  for:
  - what
  - notes
- id: status
  call: '0x933597a323eb81cae705c5bc29985172fd5a3973'
  fn: status()(uint8)
  is: 1
  says: the pool is not paused
  for:
  - what
  - notes
- id: peer-check
  source: '0x6d6620efa72948c5f68a3c8646d58c00d3f4a980'
  file: '@layerzerolabs/lz-evm-oapp-v2/contracts/oapp/OAppReceiver.sol'
  line: 106
  has: if (_getPeerOrRevert(_origin.srcEid) != _origin.sender) revert OnlyPeer(_origin.srcEid, _origin.sender);
  says: the messaging contract accepts a delivery only from the pathway's configured peer
  for:
  - notes
- id: verified-payload
  source: '0x1a44076050125825900e736c501f859c50fe728c'
  file: contracts/MessagingChannel.sol
  line: 138
  has: if (!_hasPayloadHash(_receiver, _srcEid, _sender, i)) revert Errors.LZ_InvalidNonce(i);
  says: the endpoint delivers only a payload the receive library recorded as verified
  for:
  - what
  - notes
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args:
  - '0x6d6620efa72948c5f68a3c8646d58c00d3f4a980'
  - 30102
  is:
  - '0xc02ab410f0734efa3f14628780e6e695156024c2'
  - false
  says: the receive library for the eid 30102 pathway
  for:
  - evidence-2
  - notes
- id: config-30102
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  data: '0x2b3197b90000000000000000000000006d6620efa72948c5f68a3c8646d58c00d3f4a980000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000f9d2c0915cac4c75b7ae359089333c8ac258e12c0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the eid 30102 pathway requires three DVNs: 0x589dedbd, 0xa59ba433 and 0xf9d2c091'
  for:
  - what
  - evidence-2
  - justification
- id: config-30362
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  data: '0x2b3197b90000000000000000000000006d6620efa72948c5f68a3c8646d58c00d3f4a980000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000769a0000000000000000000000000000000000000000000000000000000000000002'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b00000000000000000000000000000000000000000000000000000000000000040000000000000000000000003b0531eb02ab4ad72e7a531180beef9493a00dd2000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000e2e558c85e00b4d7529433c1cc78ab678cf62538000000000000000000000000f9d2c0915cac4c75b7ae359089333c8ac258e12c'
  says: the eid 30362 pathway requires 0x589dedbd and two of four optional DVNs, among them 0xa59ba433 and 0xf9d2c091
  for:
  - justification
  - notes
- id: dvn-quorum
  source: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  file: contracts/uln/ReceiveUlnBase.sol
  line: 98
  has: if (!_verified(_config.requiredDVNs[i], _headerHash, _payloadHash, _config.confirmations)) {
  says: a packet is committable only when every required DVN has verified it
  for:
  - what
  - notes
- id: quorum-589dedbd
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: quorum()(uint64)
  is: 2
  says: the first required DVN needs two signatures
  for:
  - justification
  - notes
- id: quorum-a59ba433
  call: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  fn: quorum()(uint64)
  is: 1
  says: the second required DVN needs one signature
  for:
  - justification
  - notes
- id: quorum-f9d2c091
  call: '0xf9d2c0915cac4c75b7ae359089333c8ac258e12c'
  fn: quorum()(uint64)
  is: 1
  says: the third required DVN needs one signature
  for:
  - justification
  - notes
- id: ecdsa-589dedbd
  source: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: the first required DVN recovers its signer quorum with ECDSA
  for:
  - what
  - justification
  - notes
- id: ecdsa-a59ba433
  source: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: the second required DVN recovers its signer quorum with ECDSA
  for:
  - what
  - justification
  - notes
- id: ecdsa-f9d2c091
  source: '0xf9d2c0915cac4c75b7ae359089333c8ac258e12c'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: the third required DVN recovers its signer quorum with ECDSA
  for:
  - what
  - justification
  - notes
- id: set-asset-id
  source: '0x6d6620efa72948c5f68a3c8646d58c00d3f4a980'
  file: src/messaging/MessagingBase.sol
  line: 32
  has: function setAssetId(address _stargateImpl, uint16 _assetId) external onlyOwner {
  says: the messaging contract's owner can register a pool under an asset id
  for:
  - notes
- id: owner
  call: '0x933597a323eb81cae705c5bc29985172fd5a3973'
  fn: owner()(address)
  is: '0xbe634b030feaab661300667eaf82510a3a025413'
  says: the pool's owner
  for:
  - justification
  - action
  - notes
- id: set-config
  source: '0x933597a323eb81cae705c5bc29985172fd5a3973'
  file: src/StargateBase.sol
  line: 140
  has: function setAddressConfig(AddressConfig calldata _config) external onlyOwner {
  says: the owner can change which messaging contract the pool trusts
  for:
  - justification
  - action
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args:
  - '0x6d6620efa72948c5f68a3c8646d58c00d3f4a980'
  is: '0xbe634b030feaab661300667eaf82510a3a025413'
  says: the endpoint delegate that can set the messaging contract's DVN config
  for:
  - justification
  - action
  - evidence-3
- id: owner-threshold
  call: '0xbe634b030feaab661300667eaf82510a3a025413'
  fn: threshold()(uint256)
  is: 5
  says: the owner needs five signatures to act
  for:
  - justification
  - notes
- id: treasury-fee
  call: '0x933597a323eb81cae705c5bc29985172fd5a3973'
  fn: treasuryFee()(uint64)
  is: 334618867417
  says: 334,618.87 USDT of the balance is the treasury's accrued fee, the rest liquidity providers' deposits
  for:
  - notes
  - whose
- id: project
  ref: https://github.com/stargate-protocol/stargate-v2/blob/e435c0113893430051af4bda39dfee8be4f03b3a/packages/stg-evm-v2/src/StargatePool.sol
  says: the contract is Stargate's pool
  for:
  - project
sources:
- who: skylenet:T-01a272cc-49fd-74be-8a92-45e72cde7011
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude (Anthropic)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TokenMessaging routes its asset id to the pool, which pays the amount a packet names up to poolBalance; eid 30102 needs 3 ECDSA DVNs (quorums 2,1,1); owner multisig can repoint."
  claims: "2a76e9e837a075bfd0022dbb725b1adce6f8dcb0d15a6649302ca10e3e361716"
related:
- tokenmessaging-6d6620ef-dvn-escrow
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
- dvn-f9d2c091-dvn-ecdsa-signers
---

## What happens

This pool holds liquidity providers' USDT and pays it out on messages Stargate's messaging contract hands it. A message from the eid 30102 pathway is delivered only when three DVNs, all keyed to ECDSA, attest it: four forged keys take the balance the pool tracks.

## Evidence

- The [pool](https://sourcify.dev/#/lookup/0x933597a323eb81cae705c5bc29985172fd5a3973) holds 2,565,193.6 USDT.
- Its [eid 30102 pathway](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) requires three DVNs, each checking an ECDSA signer quorum.
- Its owner and endpoint [delegate](https://sourcify.dev/#/lookup/0xbe634b030feaab661300667eaf82510a3a025413) is a multisig that can point the pathway at other DVNs.

## Reviewer notes

### Mechanism

LayerZero's endpoint delivers a packet only when the receive library has recorded it as verified: the executor's call
reverts unless the payload hash is there (verified-payload), and the message must come from the pathway's peer
(peer-check). TokenMessaging then hands each bus passenger to the pool its asset id maps to (receive-path).
The messaging contract routes asset id 2 deliveries to this pool (asset-id).
The pool's receiveTokenBus accepts only its tokenMessaging (pay-only-messaging), transfers the amount the message
names (payout) and lowers its tracked balance, reverting past it (cap).

The receive library for the eid 30102 pathway is ReceiveUln302 (receive-lib), whose ULN config requires three DVNs,
0x589dedbd, 0xa59ba433 and 0xf9d2c091 (config-30102); a packet is committable only when every required DVN has
verified it (dvn-quorum). Those three recover their signer quorums with ECDSA (ecdsa-*) at quorums 2, 1 and 1
(quorum-*): four forged ECDSA keys verify a packet on that pathway, and this pool pays it out. The eid 30362 pathway needs
0x589dedbd plus two of four optional DVNs (config-30362), four signatures again.

The pool's owner (owner) can repoint its tokenMessaging (set-config), and the same OneSig multisig is the endpoint
delegate that sets the DVN config (delegate); it needs five signatures to act (owner-threshold). A switch to DVNs that
verify post-quantum signatures needs those DVNs to exist first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,625,004: 23,741 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,625,004: 0xbe634b030feaab661300667eaf82510a3a025413
- Sourcify/Blockscout/Routescan for 0x933597a323eb81cae705c5bc29985172fd5a3973: verified, name StargatePoolMigratable
- value at block 26,625,004: 0.00 ETH + 3 priced tokens = $2,563,504; the pool holds 2,565,193.6 USDT and tracks 2,230,455.8 USDT; 334,618.87 USDT of it is the treasury's accrued fee
- the DVN config read here is the messaging contract's, not the pool's: the pool pays whoever TokenMessaging names
- the pool's status is 1 at the block (status); TokenMessaging has no pause of its own

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26625004; judgment written for issue #2504.
- 2026-12-14: second reading for #2533 (casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73): path, caps, DVN configs and owner re-read; 'at block' dropped from Evidence.
- 2026-12-14: whose set to mixed: value.usd counts the treasury's accrued fee beside the liquidity providers' deposits (AGENTS.md reads whose by value.usd's basis), backed by the deposit line and the treasuryFee read.
