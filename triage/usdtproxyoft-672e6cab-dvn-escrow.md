---
id: usdtproxyoft-672e6cab-dvn-escrow
format: 2
title: USDT adapter releases its escrow on forgeable DVN signatures
status: candidate
severity: MEDIUM
justification: Forged verifier signatures release what it holds; its owner can switch verifiers once post-quantum ones exist.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x672e6cabbb0de8c66f28270ffac50d707b770e15'
  name: UsdtProxyOFT
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x672e6cabbb0de8c66f28270ffac50d707b770e15#code
  proxy_of: '0x6702e778780ad5f0d1c1c53e367971b1ad3fd223'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: '0x965b104e250648d01d4b3b72bac751cde809d29e'
value:
  usd: 238166
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Move the app to LayerZero verifiers that check post-quantum signatures, once such verifiers exist.
evidence_level: onchain
checks:
- id: receive-lib
  call: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  fn: getReceiveLibraryAddress(address)(address)
  args:
  - '0x672e6cabbb0de8c66f28270ffac50d707b770e15'
  is: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  says: the endpoint takes this app's messages from ReceiveUln301
  for:
  - what
  - notes
- id: held-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x672e6cabbb0de8c66f28270ffac50d707b770e15'
  is: 238310035137
  says: the contract holds 238,310 USDT
  for:
  - evidence-1
  - whose
- id: dvns
  call: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  data: '0x43ea4fa9000000000000000000000000672e6cabbb0de8c66f28270ffac50d707b770e1500000000000000000000000000000000000000000000000000000000000000c6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: 'getUlnConfig for chain 198: 1 required DVNs and 1 of 3 optional'
  for:
  - what
  - evidence-2
  - justification
- id: commit
  source: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  file: contracts/uln/uln301/ReceiveUln301.sol
  line: 58
  has: _verifyAndReclaimStorage(config, keccak256(header), _packet.payloadHash());
  says: ReceiveUln301 commits a packet only once its DVN config is met
  for:
  - what
  - notes
- id: threshold
  source: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  file: contracts/uln/ReceiveUlnBase.sol
  line: 110
  has: uint8 threshold = _config.optionalDVNThreshold;
  says: verification needs every required DVN and the optional threshold
  for:
  - what
  - notes
- id: ecdsa-589dedbd
  source: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: The configured DVN recovers its signer quorum with ECDSA.
  for:
  - what
  - justification
  - notes
- id: ecdsa-38027580
  source: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: The configured DVN recovers its signer quorum with ECDSA.
  for:
  - what
  - justification
  - notes
- id: ecdsa-a4fe5a5b
  source: '0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: The configured DVN recovers its signer quorum with ECDSA.
  for:
  - what
  - justification
  - notes
- id: ecdsa-a59ba433
  source: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: The configured DVN recovers its signer quorum with ECDSA.
  for:
  - what
  - justification
  - notes
- id: peer
  call: '0x672e6cabbb0de8c66f28270ffac50d707b770e15'
  fn: trustedRemoteLookup(uint16)(bytes)
  args:
  - 198
  is: '0x999f90f25a2922ae1b21a06066f7edebedad42a9672e6cabbb0de8c66f28270ffac50d707b770e15'
  says: the app trusts a sender on chain 198, so the pathway is live
  for:
  - what
  - notes
- id: credit
  source: '0x6702e778780ad5f0d1c1c53e367971b1ad3fd223'
  file: contracts/contracts-upgradable/token/oft/v2/fee/ProxyOFTWithFeeUpgradeable.sol
  line: 83
  has: innerToken.safeTransfer(_to, _amount);
  says: a delivered message pays out of the contract's own balance
  for:
  - what
  - evidence-2
  - notes
- id: deposit
  source: '0x6702e778780ad5f0d1c1c53e367971b1ad3fd223'
  file: contracts/contracts-upgradable/token/oft/v2/fee/ProxyOFTWithFeeUpgradeable.sol
  line: 62
  has: outboundAmount += amount;
  says: the balance comes from users locking funds to send them out
  for:
  - whose
- id: endpoint-gate
  source: '0x6702e778780ad5f0d1c1c53e367971b1ad3fd223'
  file: contracts/contracts-upgradable/lzApp/LzAppUpgradeable.sol
  line: 42
  has: require(_msgSender() == address(lzEndpoint)
  says: lzReceive accepts only the endpoint
  for:
  - what
- id: owner
  call: '0x672e6cabbb0de8c66f28270ffac50d707b770e15'
  fn: owner()(address)
  is: '0x45f16a36e11b60a15b7e524249eded7e1a084502'
  says: the owner, who sets the app's LayerZero config
  for:
  - justification
  - action
- id: set-config
  source: '0x6702e778780ad5f0d1c1c53e367971b1ad3fd223'
  file: contracts/contracts-upgradable/lzApp/LzAppUpgradeable.sol
  line: 89
  has: function setConfig(
  says: setConfig is owner-only (LzApp)
  for:
  - justification
  - action
- id: cap
  call: '0x672e6cabbb0de8c66f28270ffac50d707b770e15'
  fn: outboundAmount()(uint256)
  is: 238310029289
  says: what it recorded as sent out, which caps a release (outboundAmount -= _amount)
  for:
  - what
  - notes
- id: cap-line
  source: '0x6702e778780ad5f0d1c1c53e367971b1ad3fd223'
  file: contracts/contracts-upgradable/token/oft/v2/fee/ProxyOFTWithFeeUpgradeable.sol
  line: 70
  has: outboundAmount -= _amount;
  says: each release lowers outboundAmount, which reverts below zero
  for:
  - notes
sources:
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73
  date: 2026-12-13
  by: ai-assisted
  verdict: reported
reviews: []
related:
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a4fe5a5b-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero v1 OFT adapter holds 238,310 USDT on Ethereum and releases it when a transfer from chain 198 is delivered. Delivery requires 1 DVNs plus 1 of 3 optional ones, each checking ECDSA signer keys, which a quantum computer could forge to release the funds.

## Evidence

- The [contract](https://etherscan.io/address/0x672e6cabbb0de8c66f28270ffac50d707b770e15#readContract) holds 238,310 USDT.
- [ReceiveUln301](https://etherscan.io/address/0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc#readContract) `getUlnConfig` requires 1 DVNs plus 1 of 3 optional ones for chain 198.

## Reviewer notes

### Mechanism

lzReceive accepts only the endpoint and the trusted sender for chain 198. A message is delivered when ReceiveUln301 0x245b6e8f has committed it, which needs every required DVN (0x589dedbd; optional 0x38027580, 0xa4fe5a5b, 0xa59ba433, threshold 1); each DVN has a card showing an ECDSA signer quorum. The release pays from the contract's balance (the credit line). The owner 0x45f16a36 can move the app to other verifiers (setConfig); the fix needs post-quantum verifiers to exist first: several parties, MEDIUM. The address is a proxy to 0x6702e778; its admin can also replace the code. A release is capped at outboundAmount, 238,310 at the block, about its whole balance.

### Checks

- eth_getCode at block 26,590,000: 1,554 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x6702e778780ad5f0d1c1c53e367971b1ad3fd223
- EIP-1967 admin slot at block 26,590,000: 0x965b104e250648d01d4b3b72bac751cde809d29e
- Sourcify/Blockscout/Routescan for 0x672e6cabbb0de8c66f28270ffac50d707b770e15: verified, name OptimizedTransparentUpgradeableProxy
- Sourcify/Blockscout/Routescan for 0x6702e778780ad5f0d1c1c53e367971b1ad3fd223: verified, name UsdtProxyOFT
- value at block 26,590,000: 0.00 ETH + 2 priced tokens = $238,166
- Config read for chain 198 only, the pathway with a trusted sender; other pathways are outside this claim.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment written for issue #2333; proposed MEDIUM.
