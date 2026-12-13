---
id: ethereumchickens-f70dec1a-dvn-release
format: 2
title: Game contract pays out its ETH pool on forgeable DVN signatures
status: candidate
severity: MEDIUM
justification: Forged DVN signatures pay out the pool; the delegate can switch DVNs once post-quantum ones exist.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d'
  name: EthereumChickens
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x22bcf028ed219729c5cbc0e0639190ac9e852fb6'
value:
  usd: 31673
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Move the receive config to DVNs that verify post-quantum signatures, once such DVNs exist.
evidence_level: onchain
checks:
- id: endpoint
  call: '0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d'
  fn: initialEndpoint()(address)
  is: '0x1a44076050125825900e736c501f859c50fe728c'
  says: lzReceive accepts calls only from LayerZero's EndpointV2
  for:
  - what
- id: source-eid
  call: '0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d'
  fn: abstractEid()(uint32)
  is: 30324
  says: the one source endpoint id the contract accepts
  for:
  - what
  - evidence-2
- id: source-peer
  call: '0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d'
  fn: source()(address)
  is: '0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d'
  says: the bound sender on that endpoint is set, so the path is live
  for:
  - what
  - notes
- id: open
  call: '0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d'
  fn: bridgeClosed()(bool)
  is: false
  says: the bridge is not closed at the block
  for:
  - what
  - notes
- id: close-at
  call: '0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d'
  fn: bridgeCloseAvailableAt()(uint256)
  is: 1797379200
  says: the owner can close the bridge from this timestamp on
  for:
  - notes
- id: pool
  call: '0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d'
  fn: virtualPool()(uint256)
  is: 22428082154414285637
  says: the players' pool that exit messages pay out of
  for:
  - evidence-1
  - whose
  - notes
- id: liability
  call: '0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d'
  fn: totalLiability()(uint256)
  is: 0
  says: no deferred payouts are owed ahead of new exits
  for:
  - notes
- id: remaining
  call: '0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d'
  fn: remaining()(uint32)
  is: 2275
  says: exits still to settle, each paid pool divided by remaining
  for:
  - notes
- id: route-guard
  source: '0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d'
  file: src/EthereumChickens.sol
  line: 150
  has: msg.sender != initialEndpoint || source == address(0) || origin.srcEid != abstractEid
  says: lzReceive checks only the endpoint, the source id and the sender
  for:
  - what
  - notes
- id: gross
  source: '0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d'
  file: src/EthereumChickens.sol
  line: 185
  has: uint256 gross = virtualPool / remaining;
  says: each settled exit is paid its share of the pool
  for:
  - what
  - notes
- id: backing
  source: '0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d'
  file: src/EthereumChickens.sol
  line: 40
  has: uint256 public constant PLAYER_BACKING = 0.008 ether;
  says: the pool is backing set aside from each player's mint
  for:
  - whose
- id: close
  source: '0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d'
  file: src/EthereumChickens.sol
  line: 251
  has: function closeBridge() external onlyOwner nonReentrant {
  says: the owner closes the bridge, after which lzReceive reverts
  for:
  - notes
- id: delegate-set
  source: '0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d'
  file: src/EthereumChickens.sol
  line: 100
  has: ILayerZeroEndpointV2(endpointAddress).setDelegate(initialOwner);
  says: the owner is the endpoint delegate, who sets the DVNs
  for:
  - action
  - notes
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d'
  is: 22428082154414285637
  says: the contract holds 22.43 ETH
  for:
  - evidence-1
- id: credit
  source: '0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d'
  file: src/EthereumChickens.sol
  line: 322
  has: '(success,) = batch.beneficiary.call{ value: total, gas: PAYOUT_GAS_LIMIT }("");'
  says: a verified inbound message pays out of the contract's own balance
  for:
  - what
  - notes
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args:
  - '0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d'
  - 30324
  is:
  - '0xc02ab410f0734efa3f14628780e6e695156024c2'
  - false
  says: the receive library for messages from endpoint 30324
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  data: '0x2b3197b9000000000000000000000000f70dec1aece43579e5ac3b2df4cba56fd8aff65d000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000076740000000000000000000000000000000000000000000000000000000000000002'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: EndpointV2.getConfig shows endpoint 30324 needs 2 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args:
  - '0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d'
  is: '0x22bcf028ed219729c5cbc0e0639190ac9e852fb6'
  says: the endpoint delegate that can change the DVN config
  for:
  - justification
  - action
- id: receive-source
  source: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  file: contracts/uln/ReceiveUlnBase.sol
  line: 110
  has: uint8 threshold = _config.optionalDVNThreshold;
  says: Verification requires every required DVN and the configured optional threshold.
  for:
  - what
  - evidence-2
  - notes
- id: delegate-source
  source: '0x1a44076050125825900e736c501f859c50fe728c'
  file: contracts/EndpointV2.sol
  line: 356
  has: if (msg.sender != _oapp && msg.sender != delegates[_oapp]) revert Errors.LZ_Unauthorized();
  says: The OApp or its delegate can authorize configuration changes.
  for:
  - action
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
sources:
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73
  date: 2026-12-13
  by: ai-assisted
  verdict: reported
reviews: []
related:
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This game contract pays players ETH from a 22.43 ETH pool when LayerZero delivers an exit message from endpoint 30324. Delivery needs 2 DVNs, each checking ECDSA signer keys, which a quantum computer could forge to pay out the pool.

## Evidence

- The [contract](https://etherscan.io/address/0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d#readContract) holds a 22.43 ETH players' pool that exit messages pay from.
- [EndpointV2](https://etherscan.io/address/0x1a44076050125825900e736c501f859c50fe728c#readContract) `getConfig` requires 2 DVNs for messages from endpoint 30324.

## Reviewer notes

### Mechanism

lzReceive (line 150) checks only that the caller is EndpointV2, the source id 30324 and the bound sender. EndpointV2 delivers a packet once receive library 0xc02ab410 (not the default) has committed it, which needs every required DVN (0x589dedbd, 0xa59ba433). Each settled exit is paid virtualPool/remaining (line 185) and sent to the message's beneficiary (line 322); with no deferred liability, forged exits can pay out the pool. The bridge is not closed at the block: closeBridge (owner only) opens at the close-at timestamp, after which lzReceive reverts. The owner is the endpoint delegate (constructor) and can set other DVNs: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,590,000: 22,307 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0x22bcf028ed219729c5cbc0e0639190ac9e852fb6
- Sourcify/Blockscout/Routescan for 0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d: verified, name EthereumChickens
- value at block 26,590,000: 22.43 ETH + 0 priced tokens = $31,673
- Config read for endpoint 30324, the one source id lzReceive accepts.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment written for issue #2291; proposed MEDIUM.
