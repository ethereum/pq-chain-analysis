---
id: tokenbridge-50002cdf-dvn-escrow
format: 2
title: Token bridge releases its locked funds on forgeable DVN signatures
status: candidate
severity: MEDIUM
justification: Forged verifier signatures release what it holds; its owner can switch verifiers once post-quantum ones exist.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  name: TokenBridge
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x50002cdfe7ccb0c41f519c6eb0653158d11cd907#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x65bb797c2b9830d891d87288f029ed8dacc19705'
value:
  usd: 114987
  whose: mixed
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
  - '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  is: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  says: the endpoint takes this app's messages from ReceiveUln301
  for:
  - what
  - notes
- id: held-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  is: 99776593182
  says: the contract holds 99,777 USDT
  for:
  - evidence-1
  - whose
- id: dvns
  call: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  data: '0x43ea4fa900000000000000000000000050002cdfe7ccb0c41f519c6eb0653158d11cd907000000000000000000000000000000000000000000000000000000000000006c'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: 'getUlnConfig for chain 108: 3 required DVNs'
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
  call: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  fn: trustedRemoteLookup(uint16)(bytes)
  args:
  - 108
  is: '0xf22bede237a07e121b56d91a491eb7bcdfd1f5907926a9e58338f964a01b17fa50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  says: the app trusts a sender on chain 108, so the pathway is live
  for:
  - what
  - notes
- id: credit
  source: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  file: TokenBridge.sol
  line: 231
  has: IERC20(token).safeTransfer(to, amountLD);
  says: a delivered message pays out of the contract's own balance
  for:
  - what
  - evidence-2
  - notes
- id: deposit
  source: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  file: TokenBridge.sol
  line: 67
  has: tvlSDs[_token] += amountSD;
  says: the balance comes from users locking funds to send them out
  for:
  - whose
- id: endpoint-gate
  source: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  file: LzApp.sol
  line: 33
  has: require(_msgSender() == address(lzEndpoint)
  says: lzReceive accepts only the endpoint
  for:
  - what
- id: owner
  call: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  fn: owner()(address)
  is: '0x65bb797c2b9830d891d87288f029ed8dacc19705'
  says: the owner, who sets the app's LayerZero config
  for:
  - justification
  - action
- id: set-config
  source: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  file: LzApp.sol
  line: 71
  has: function setConfig(
  says: setConfig is owner-only (LzApp)
  for:
  - justification
  - action
- id: tvl-usdt
  call: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  fn: tvlSDs(address)(uint64)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: 99707374430
  says: the USDT it records as locked, which caps a USDT release
  for:
  - notes
  - whose
- id: src-chain
  call: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  fn: aptosChainId()(uint16)
  is: 108
  says: the one source chain it accepts
  for:
  - notes
- id: not-paused
  call: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  fn: globalPaused()(bool)
  is: false
  says: releases are not paused
  for:
  - notes
- id: usdt-not-paused
  call: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  fn: pausedTokens(address)(bool)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: false
  says: USDT is not paused
  for:
  - notes
- id: supported
  call: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  fn: supportedTokens(address)(bool)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: true
  says: USDT is a supported token
  for:
  - notes
- id: cap-line
  source: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  file: TokenBridge.sol
  line: 218
  has: 'require(tvlSD >= amountSD, "TokenBridge: insufficient liquidity");'
  says: a release cannot exceed the locked total
  for:
  - notes
- id: fee-line
  source: '0x50002cdfe7ccb0c41f519c6eb0653158d11cd907'
  file: TokenBridge.sol
  line: 161
  has: uint feeLD = accruedFeeLD(_token);
  says: the balance above the locked total is fees the owner withdraws
  for:
  - whose
sources:
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73
  date: 2026-12-13
  by: ai-assisted
  verdict: reported
reviews: []
related:
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero v1 token bridge holds 99,777 USDT on Ethereum and releases it when a transfer from chain 108 is delivered. Delivery requires 3 DVNs, each checking ECDSA signer keys, which a quantum computer could forge to release the funds.

## Evidence

- The [contract](https://etherscan.io/address/0x50002cdfe7ccb0c41f519c6eb0653158d11cd907#readContract) holds 99,777 USDT.
- [ReceiveUln301](https://etherscan.io/address/0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc#readContract) `getUlnConfig` requires 3 DVNs for chain 108.

## Reviewer notes

### Mechanism

lzReceive accepts only the endpoint and the trusted sender for chain 108. A message is delivered when ReceiveUln301 0x245b6e8f has committed it, which needs every required DVN (0x38027580, 0x589dedbd, 0xa59ba433); each DVN has a card showing an ECDSA signer quorum. The release pays from the contract's balance (the credit line). The owner 0x65bb797c can move the app to other verifiers (setConfig); the fix needs post-quantum verifiers to exist first: several parties, MEDIUM. Releases need srcChainId 108, a supported unpaused token, and at most tvlSDs (99,707 USDT at the block). The owner can pause, and can withdraw the locked total itself after a one-week emergency unlock (withdrawTVL).

### Checks

- eth_getCode at block 26,590,000: 18,979 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0x65bb797c2b9830d891d87288f029ed8dacc19705
- Sourcify/Blockscout/Routescan for 0x50002cdfe7ccb0c41f519c6eb0653158d11cd907: verified, name TokenBridge
- value at block 26,590,000: 0.03 ETH + 5 priced tokens = $114,987
- Config read for chain 108 only, the pathway with a trusted sender; other pathways are outside this claim.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment written for issue #2333; proposed MEDIUM.
