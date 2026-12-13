---
id: ethereumchickens-f70dec1a-dvn-release
format: 2
title: Game contract pays out its ETH pool on forgeable DVN signatures
status: confirmed
severity: LOW
justification: Forged DVN signatures pay out the pool; the owner alone can close the bridge for good once its shutdown period ends.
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
action: Close the bridge as soon as the shutdown quiet period allows, or move the receive config to post-quantum DVNs once they exist.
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
  - justification
  - action
  - notes
- id: last-message
  call: '0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d'
  fn: lastMessageReceivedAt()(uint64)
  is: 1796780747
  says: an exit message was accepted shortly before the block, so the path is in use
  for:
  - what
  - notes
- id: next-nonce
  call: '0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d'
  fn: nextMessageNonce()(uint64)
  is: 627
  says: 626 exit messages have been accepted in order
  for:
  - notes
- id: close-anchor
  source: '0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d'
  file: src/EthereumChickens.sol
  line: 247
  has: 'uint256 anchor = lastMessageReceivedAt > SHUTDOWN_AT ? lastMessageReceivedAt : SHUTDOWN_AT;'
  says: closing waits a quiet period after the shutdown time or the last exit, whichever is later
  for:
  - justification
  - action
  - notes
- id: close-time
  source: '0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d'
  file: src/EthereumChickens.sol
  line: 253
  has: if (block.timestamp < bridgeCloseAvailableAt()) revert ClosureTooEarly();
  says: closeBridge reverts until that time
  for:
  - justification
  - notes
- id: closed-set
  source: '0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d'
  file: src/EthereumChickens.sol
  line: 256
  has: bridgeClosed = true;
  says: closeBridge sets the closed flag
  for:
  - justification
  - notes
- id: closed-guard
  source: '0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d'
  file: src/EthereumChickens.sol
  line: 153
  has: if (bridgeClosed) revert BridgeAlreadyClosed();
  says: lzReceive refuses every message once the bridge is closed
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: owner
  call: '0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d'
  fn: owner()(address)
  is: '0x22bcf028ed219729c5cbc0e0639190ac9e852fb6'
  says: the owner who can close the bridge, also the endpoint delegate
  for:
  - justification
  - evidence-3
  - notes
- id: owner-eoa
  code: '0x22bcf028ed219729c5cbc0e0639190ac9e852fb6'
  is: empty
  says: the owner is a single key, not a Safe or timelock
  for:
  - justification
  - notes
- id: owner-live
  nonce: '0x22bcf028ed219729c5cbc0e0639190ac9e852fb6'
  min: 25
  says: the owner key has sent transactions, so it is live
  for:
  - justification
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
  says: endpoint 30324 needs 2 required DVNs, no optional ones, and 20 confirmations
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
- id: dvn-589dedbd-code
  code: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  is: contract
  says: the first required DVN is a deployed contract
  for:
  - notes
- id: dvn-a59ba433-code
  code: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  is: contract
  says: the second required DVN is a deployed contract
  for:
  - notes
sources:
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73
  date: 2026-12-13
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: lzReceive (line 150-153) pays exits on 2 ECDSA DVNs (getConfig, no optional, no timeout library); bridgeClosed false and live; closeBridge (251-256) by the live owner ends it for good"
  claims: "79b7852952dea992b23aeffd52e8712cd3252b438b2df0e1cd706750e71ee885"
related:
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This game contract pays players ETH from a 22.43 ETH pool when LayerZero delivers an exit message from endpoint 30324. Delivery needs 2 DVNs, each checking ECDSA signer keys, which a quantum computer could forge to pay out the pool until the owner closes the bridge.

## Evidence

- The [contract](https://etherscan.io/address/0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d#readContract) holds a 22.43 ETH players' pool that exit messages pay from.
- [EndpointV2](https://etherscan.io/address/0x1a44076050125825900e736c501f859c50fe728c#readContract) `getConfig` requires 2 DVNs for messages from endpoint 30324.
- Once its owner [closes the bridge](https://etherscan.io/address/0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d#code), the contract refuses every exit message.

## Reviewer notes

### Mechanism

lzReceive (line 150) checks only that the caller is EndpointV2, the source id 30324 and the bound sender, then that the bridge is open (line 153). EndpointV2 delivers a packet once receive library 0xc02ab410 (set by the OApp, not the default) has committed it, which needs both required DVNs (0x589dedbd, 0xa59ba433), no optional ones, 20 confirmations. Both have confirmed cards showing ECDSA signer quorums. A forged message picks the beneficiary and the fee, with the next nonce and ordinal; each exit is paid virtualPool/remaining (line 185) and sent to the beneficiary (line 322), so repeated forged exits pay out the whole pool. The path is live: 626 messages accepted, the last shortly before the block. The owner, a single live key that is also the endpoint delegate, can close the bridge once a one-day quiet period after the later of the shutdown time and the last exit has passed (lines 247, 253); closing sets bridgeClosed (line 256) and lzReceive then reverts for good. That is one known operator acting: LOW. The delegate can also switch DVNs, which needs post-quantum DVNs from their operators first.

### Checks

- eth_getCode at block 26,590,000: 22,307 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0x22bcf028ed219729c5cbc0e0639190ac9e852fb6, no code, nonce 25; delegates() on EndpointV2 returns the same address
- Sourcify/Blockscout/Routescan for 0xf70dec1aece43579e5ac3b2df4cba56fd8aff65d: verified, name EthereumChickens
- value at block 26,590,000: 22.43 ETH + 0 priced tokens = $31,673; virtualPool equals the balance, totalLiability 0
- Config read for endpoint 30324, the one source id lzReceive accepts; the bound source is set once and cannot be rebound.
- ReceiveUln302.getUlnConfig for the OApp and 30324: 20 confirmations, 2 required DVNs, 0 optional, threshold 0. Both DVNs have code.
- The verified source assigns bridgeClosed only in closeBridge, to true; no pause or rate limit sits on lzReceive besides it.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment written for issue #2291; proposed MEDIUM.
- 2026-12-13: second reading for #2331: re-rated MEDIUM to LOW at step 2, since the owner alone can close the bridge for good once the quiet period passes.
