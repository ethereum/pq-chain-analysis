---
id: stargatepool-cdafb1b2-dvn-escrow
format: 2
title: Stargate METIS pool pays out on forgeable signatures once its owner wires it
status: confirmed
severity: MEDIUM
justification: "Without a route, METIS that Metis users are owed stays here; with one, forged keys take it until DVNs are replaced."
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-14
block: 26625004
contract:
  address: '0xcdafb1b2db43f366e48e6f614b8dccbfeefeecd3'
  name: StargatePool
  project: stargate
  label: null
  code: verified
  code_url: https://sourcify.dev/#/lookup/0xcdafb1b2db43f366e48e6f614b8dccbfeefeecd3
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0xbe634b030feaab661300667eaf82510a3a025413'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Register the pool only behind DVNs that verify post-quantum signatures, once such DVNs exist.
evidence_level: onchain
checks:
- id: address-config
  call: '0xcdafb1b2db43f366e48e6f614b8dccbfeefeecd3'
  fn: getAddressConfig()((address,address,address,address,address,address))
  is:
  - '0x6Dd69717B1194B81A92105B7e0F94cb40f68A3e3'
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
  fn: assetIds(address)(uint16)
  args:
  - '0xcdafb1b2db43f366e48e6f614b8dccbfeefeecd3'
  is: 0
  says: the messaging contract holds no asset id for this pool, so no delivery reaches it
  for: [what, justification, notes]
- id: asset-map
  source: '0x6d6620efa72948c5f68a3c8646d58c00d3f4a980'
  file: src/messaging/MessagingBase.sol
  lines:
  - 40
  - 43
  has: if (oldAssetId != 0) delete stargateImpls[oldAssetId];
  says: setAssetId clears an old pairing in both maps, so no asset id routes to a pool whose assetIds entry is 0
  for:
  - what
  - notes
- id: asset-setter
  source: '0x6d6620efa72948c5f68a3c8646d58c00d3f4a980'
  file: src/messaging/MessagingBase.sol
  line: 32
  has: function setAssetId(address _stargateImpl, uint16 _assetId) external onlyOwner {
  says: only the owner can register the pool, which would reopen the path
  for:
  - justification
  - action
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
  source: '0xcdafb1b2db43f366e48e6f614b8dccbfeefeecd3'
  file: src/StargateBase.sol
  line: 327
  has: onlyCaller(tokenMessaging)
  says: the pool pays out only on a call from its messaging contract
  for:
  - what
  - notes
- id: payout
  source: '0xcdafb1b2db43f366e48e6f614b8dccbfeefeecd3'
  file: src/StargatePool.sol
  line: 270
  has: success = Transfer.transferToken(token, _to, _amountLD);
  says: the pool transfers METIS to the receiver the message names
  for:
  - what
  - evidence-2
  - notes
- id: cap
  source: '0xcdafb1b2db43f366e48e6f614b8dccbfeefeecd3'
  file: src/StargatePool.sol
  line: 252
  has: poolBalanceSD -= _amountSD;
  says: each payout lowers the tracked balance, which reverts past it
  for:
  - what
  - evidence-2
  - notes
- id: held
  call: '0x9e32b13ce7f2e80a01932b42553652e053d6ed8e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcdafb1b2db43f366e48e6f614b8dccbfeefeecd3'
  is: 8713548000000000000
  says: the pool holds 8.7135 METIS
  for:
  - evidence-1
- id: pool-balance
  call: '0xcdafb1b2db43f366e48e6f614b8dccbfeefeecd3'
  fn: poolBalance()(uint256)
  is: 8707991000000000000
  says: the pool tracks 8.7080 METIS, which caps what a delivery can pay
  for:
  - what
  - notes
- id: status
  call: '0xcdafb1b2db43f366e48e6f614b8dccbfeefeecd3'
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
  call: '0xcdafb1b2db43f366e48e6f614b8dccbfeefeecd3'
  fn: owner()(address)
  is: '0xbe634b030feaab661300667eaf82510a3a025413'
  says: the pool's owner
  for:
  - justification
  - action
  - notes
- id: set-config
  source: '0xcdafb1b2db43f366e48e6f614b8dccbfeefeecd3'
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
  call: '0xcdafb1b2db43f366e48e6f614b8dccbfeefeecd3'
  fn: treasuryFee()(uint64)
  is: 5557
  says: a dust amount of the balance is the treasury's accrued fee, the rest liquidity providers' deposits
  for:
  - notes
- id: project
  ref: https://github.com/stargate-protocol/stargate-v2/blob/e435c0113893430051af4bda39dfee8be4f03b3a/packages/stg-evm-v2/src/StargatePool.sol
  says: the contract is Stargate's pool
  for:
  - project
- id: redeem
  source: "0xcdafb1b2db43f366e48e6f614b8dccbfeefeecd3"
  file: "src/StargatePool.sol"
  line: 77
  has: "function redeem(uint256 _amountLD, address _receiver) external nonReentrantAndNotPaused"
  says: "liquidity providers can still redeem their METIS by their own call while the pool has no route"
  for: [justification, notes]
- id: tvl
  call: "0xcdafb1b2db43f366e48e6f614b8dccbfeefeecd3"
  fn: "tvl()(uint256)"
  is: 305525000000000000
  says: "the pool owes its own providers 0.3055 METIS, 8.4025 less than it tracks"
  for: [justification, what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: assetIds(pool) is 0 and setAssetId keeps both maps in step, so nothing routes to it today; the owner can register it, and four forged DVN keys would then pay: LOW."
  claims: "5a730d29a770a055b293282edb3d4d8ad29ab16383b45ed2b93aea8be7e07c66"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The pool tracks 8.7080 METIS and owes its own providers 0.3055; the rest is owed on Metis and has no way back, so the closed route counts as open: MEDIUM."
  claims: "0c0fb8fa3486c8a41eb2297ebbbd1692c6bcef9ae63891dd19e73b28fb0e825a"
related:
- tokenmessaging-6d6620ef-dvn-escrow
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
- dvn-f9d2c091-dvn-ecdsa-signers
---

## What happens

This pool holds liquidity providers' METIS, but the messaging contract has no asset id for it, so no delivery reaches it today. The owner can register it; a message three ECDSA-keyed DVNs attest would then pay out the tracked balance, most of which providers here are not owed.

## Evidence

- The [pool](https://sourcify.dev/#/lookup/0xcdafb1b2db43f366e48e6f614b8dccbfeefeecd3) holds 8.7135 METIS.
- Its [eid 30102 pathway](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) requires three DVNs, each checking an ECDSA signer quorum.
- Its owner and endpoint [delegate](https://sourcify.dev/#/lookup/0xbe634b030feaab661300667eaf82510a3a025413) is a multisig that can point the pathway at other DVNs.

## Reviewer notes

### Mechanism

LayerZero's endpoint delivers a packet only when the receive library has recorded it as verified: the executor's call
reverts unless the payload hash is there (verified-payload), and the message must come from the pathway's peer
(peer-check). TokenMessaging then hands each bus passenger to the pool its asset id maps to (receive-path).
It holds no asset id for this pool (asset-id), so no delivered message reaches it today; its owner can add one (setAssetId).
The pool's receiveTokenBus accepts only its tokenMessaging (pay-only-messaging), transfers the amount the message
names (payout) and lowers its tracked balance, reverting past it (cap).

The receive library for the eid 30102 pathway is ReceiveUln302 (receive-lib), whose ULN config requires three DVNs,
0x589dedbd, 0xa59ba433 and 0xf9d2c091 (config-30102); a packet is committable only when every required DVN has
verified it (dvn-quorum). Those three recover their signer quorums with ECDSA (ecdsa-*) at quorums 2, 1 and 1
(quorum-*): four forged ECDSA keys verify a packet on that pathway, and this pool would then pay it out. The eid 30362 pathway needs
0x589dedbd plus two of four optional DVNs (config-30362), four signatures again.

The pool's owner (owner) can repoint its tokenMessaging (set-config), and the same OneSig multisig is the endpoint
delegate that sets the DVN config (delegate); it needs five signatures to act (owner-threshold). A switch to DVNs that
verify post-quantum signatures needs those DVNs to exist first: MEDIUM, as for Stargate's open pools.

The missing route is no fix, because it strands people. The pool tracks 8.7080 METIS and owes its own providers
0.3055 (pool-balance, tvl). The other 8.4025 is what Stargate's pool on Metis, 0xD9050e70, owes its providers while it
holds none (a reading of 2026-12-28 on Metis, which no check here can repeat).

### Checks

- eth_getCode at block 26,625,004: 22,709 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- Sourcify/Blockscout/Routescan for 0xcdafb1b2db43f366e48e6f614b8dccbfeefeecd3: verified, name StargatePool
- the DVN config read here is the messaging contract's, not the pool's: the pool pays whoever TokenMessaging names

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26625004; judgment written for issue #2504.
- 2026-12-14: second reading for #2533 (casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73): path, caps, DVN configs and owner re-read; 'at block' dropped from Evidence.
- 2026-12-14: re-rated MEDIUM to LOW at rubric step 3 (nothing passes today; the owner can reopen it via setAssetId), as for dormant myoftadapter-801642b6 and oftlockboxbridge-e0d147f2.
- 2026-12-28: LOW kept under the closed-path ruling (#5908): no route, only Stargate's multisig can add one, and providers redeem on this chain, which is now checked. Reason line reworded.
- 2026-12-28: LOW to MEDIUM (#5908), step 3: the closed route strands METIS owed on Metis: rated as open.
