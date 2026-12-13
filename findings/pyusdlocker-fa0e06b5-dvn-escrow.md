---
id: pyusdlocker-fa0e06b5-dvn-escrow
format: 2
title: PYUSD lockbox adapter releases its escrow on forgeable DVN signatures
status: confirmed
severity: MEDIUM
justification: Forged DVN signatures release the escrow; the delegate can switch DVNs once post-quantum ones exist.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xfa0e06b54986ad96de87a8c56fea76fbd8d493f8'
  name: PYUSDLocker
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xfa0e06b54986ad96de87a8c56fea76fbd8d493f8#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x05ecfa88f90b6867e64d11395d8ab6d997417c73'
value:
  usd: 1277303
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Move the receive config to DVNs that verify post-quantum signatures, once such DVNs exist.
evidence_level: onchain
checks:
- id: adapter
  call: '0xfa0e06b54986ad96de87a8c56fea76fbd8d493f8'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xfa0e06b54986ad96de87a8c56fea76fbd8d493f8'
  fn: token()(address)
  is: '0x6c3ea9036406852006290770bedfcaba0e23a0e8'
  says: the adapter's token is PYUSD
  for:
  - what
  - evidence-1
- id: peer
  call: '0xfa0e06b54986ad96de87a8c56fea76fbd8d493f8'
  fn: peers(uint32)(bytes32)
  args:
  - 30336
  is: '0x0000000000000000000000002aabea2058b5ac2d339b163c6ab6f2b6d53aabed'
  says: the read inbound pathway has a configured peer
  for:
  - what
  - notes
- id: peers-set
  logs: '0xfa0e06b54986ad96de87a8c56fea76fbd8d493f8'
  topic: '0x238399d427b947898edb290f5ff0f9109849b1c3ba196a42e35f00c50a54b98b'
  from: 21568111
  count: 2
  says: PeerSet fired only twice from the adapter's deployment to the block
  for:
  - notes
- id: peer-set-1
  logs: '0xfa0e06b54986ad96de87a8c56fea76fbd8d493f8'
  topic: '0x238399d427b947898edb290f5ff0f9109849b1c3ba196a42e35f00c50a54b98b'
  from: 21574929
  to: 21574929
  count: 1
  has: '0x0000000000000000000000000000000000000000000000000000000000007680000000000000000000000000fa0e06b54986ad96de87a8c56fea76fbd8d493f8'
  says: the first PeerSet was for endpoint 30336, naming the adapter itself
  for:
  - notes
- id: peer-set-2
  logs: '0xfa0e06b54986ad96de87a8c56fea76fbd8d493f8'
  topic: '0x238399d427b947898edb290f5ff0f9109849b1c3ba196a42e35f00c50a54b98b'
  from: 21618240
  to: 21618240
  count: 1
  has: '0x00000000000000000000000000000000000000000000000000000000000076800000000000000000000000002aabea2058b5ac2d339b163c6ab6f2b6d53aabed'
  says: the second PeerSet set endpoint 30336's current peer
  for:
  - notes
- id: held
  call: '0x6c3ea9036406852006290770bedfcaba0e23a0e8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfa0e06b54986ad96de87a8c56fea76fbd8d493f8'
  is: 1277111880153
  says: the adapter holds 1,277,112 PYUSD
  for:
  - evidence-1
- id: credit
  source: '0xfa0e06b54986ad96de87a8c56fea76fbd8d493f8'
  file: '@layerzerolabs/oft-evm/contracts/OFTAdapter.sol'
  line: 102
  has: innerToken.safeTransfer(_to, _amountLD);
  says: a verified inbound message pays out of the contract's own balance
  for:
  - what
  - notes
- id: debit
  source: '0xfa0e06b54986ad96de87a8c56fea76fbd8d493f8'
  file: '@layerzerolabs/oft-evm/contracts/OFTAdapter.sol'
  line: 82
  has: innerToken.safeTransferFrom(_from, address(this), amountSentLD);
  says: the balance is what users locked when sending out
  for:
  - whose
- id: endpoint-only
  source: '0xfa0e06b54986ad96de87a8c56fea76fbd8d493f8'
  file: '@layerzerolabs/oapp-evm/contracts/oapp/OAppReceiver.sol'
  line: 103
  has: if (address(endpoint) != msg.sender) revert OnlyEndpoint(msg.sender);
  says: only EndpointV2 can deliver a message to the adapter
  for:
  - what
  - notes
- id: peer-only
  source: '0xfa0e06b54986ad96de87a8c56fea76fbd8d493f8'
  file: '@layerzerolabs/oapp-evm/contracts/oapp/OAppReceiver.sol'
  line: 106
  has: if (_getPeerOrRevert(_origin.srcEid) != _origin.sender) revert OnlyPeer(_origin.srcEid, _origin.sender);
  says: a message must come from the configured peer of its source endpoint
  for:
  - notes
- id: locker-source
  source: '0xfa0e06b54986ad96de87a8c56fea76fbd8d493f8'
  file: contracts/PYUSDLocker.sol
  line: 8
  has: contract PYUSDLocker is OFTAdapter {
  says: the locker is a plain OFTAdapter with no pause or rate limit added
  for:
  - notes
- id: owner
  call: '0xfa0e06b54986ad96de87a8c56fea76fbd8d493f8'
  fn: owner()(address)
  is: '0x05ecfa88f90b6867e64d11395d8ab6d997417c73'
  says: the owner, who can set peers and the endpoint delegate
  for:
  - notes
- id: owner-safe
  call: '0x05ecfa88f90b6867e64d11395d8ab6d997417c73'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe with a threshold of 2
  for:
  - notes
- id: delegate-eoa
  code: '0xd3c80b00981d6c8ac0c9858e71a09791049e53f5'
  is: empty
  says: the endpoint delegate is an account with no code
  for:
  - notes
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args:
  - '0xfa0e06b54986ad96de87a8c56fea76fbd8d493f8'
  - 30336
  is:
  - '0xc02ab410f0734efa3f14628780e6e695156024c2'
  - false
  says: the receive library for messages from endpoint 30336
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  data: '0x2b3197b9000000000000000000000000fa0e06b54986ad96de87a8c56fea76fbd8d493f8000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000076800000000000000000000000000000000000000000000000000000000000000002'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: EndpointV2.getConfig shows endpoint 30336 needs 4 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args:
  - '0xfa0e06b54986ad96de87a8c56fea76fbd8d493f8'
  is: '0xd3c80b00981d6c8ac0c9858e71a09791049e53f5'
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
- id: quorum-38027580
  call: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  fn: quorum()(uint64)
  is: 2
  says: the DVN needs 2 signer signatures
  for:
  - notes
- id: quorum-589dedbd
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: quorum()(uint64)
  is: 2
  says: the DVN needs 2 signer signatures
  for:
  - notes
- id: quorum-a4fe5a5b
  call: '0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd'
  fn: quorum()(uint64)
  is: 1
  says: the DVN needs 1 signer signature
  for:
  - notes
- id: quorum-a59ba433
  call: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  fn: quorum()(uint64)
  is: 1
  says: the DVN needs 1 signer signature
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
  note: "tools/verify_card.py, another model, from --prepare: Peer 30336, receive lib 0xc02ab410 and getConfig (4 required ECDSA DVNs, 0 optional) read at the block; _credit pays escrow (OFTAdapter.sol:102); PYUSDLocker adds no guard"
  claims: "aa52b1c202ca2dd783fe93b2743138a7c64ebd93a9d0f3ba4cd558c6ab898d36"
related:
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a4fe5a5b-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero PYUSD OFT adapter holds 1,277,112 PYUSD on Ethereum and releases it when a transfer from another chain is verified. Its endpoint 30336 pathway needs 4 required DVNs and no optional ones; all 4 check ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0xfa0e06b54986ad96de87a8c56fea76fbd8d493f8#readContract) holds 1,277,112 PYUSD.
- [EndpointV2](https://etherscan.io/address/0x1a44076050125825900e736c501f859c50fe728c#readContract) `getConfig` requires 4 DVNs, and no optional ones, for messages from endpoint 30336.

## Reviewer notes

### Mechanism

An OFT adapter locks on send and pays out of its balance in _credit, called from lzReceive, which only EndpointV2 may call and only for a message from the source endpoint's configured peer. EndpointV2 delivers a packet once receive library 0xc02ab410 (not the default) has committed it. For endpoint 30336 the library requires every required DVN (0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433; quorums 2, 2, 1, 1), no optional DVN, 20 confirmations. Each DVN is a contract with a card showing an ECDSA signer quorum; forging each one's quorum keys verifies a packet that pays the escrow to the attacker. PYUSDLocker adds nothing to OFTAdapter: no pause and no rate limit on the release. The endpoint delegate 0xd3c80b00 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,590,000: 10,831 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0x05ecfa88f90b6867e64d11395d8ab6d997417c73
- Sourcify/Blockscout/Routescan for 0xfa0e06b54986ad96de87a8c56fea76fbd8d493f8: verified, name PYUSDLocker
- value at block 26,590,000: 0.00 ETH + 1 priced token = $1,277,303
- Config read for endpoint 30336, the only pathway with a peer: PeerSet fired twice from deployment (block 21,568,111) to the block, both for endpoint 30336, the first naming the adapter itself, the second the current peer.
- owner() is a Safe with threshold 2 that can set peers and the delegate; the endpoint delegate 0xd3c80b00 has no code (an EOA) and can change the DVN config alone.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment written for issue #2291; proposed MEDIUM.
- 2026-12-13: read again for #2331 by another participant: peers, receive library, ULN config, DVN quorums, owner Safe and delegate read at the block; no pause or rate limit; MEDIUM stands (the fix needs DVN operators to ship post-quantum DVNs first).
