---
id: wrappedether-66a503a1-dvn-escrow
format: 2
title: Native ETH adapter releases its escrow on forgeable DVN signatures
status: confirmed
severity: MEDIUM
justification: Forged DVN signatures release the escrow; the delegate can switch DVNs once post-quantum ones exist.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x66a503a1060ab3f2b1aaabed613fe30babbc1bde'
  name: WrappedEther
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x66a503a1060ab3f2b1aaabed613fe30babbc1bde#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0xbe634b030feaab661300667eaf82510a3a025413'
value:
  usd: 145119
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
  call: '0x66a503a1060ab3f2b1aaabed613fe30babbc1bde'
  fn: token()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'a native adapter: it holds ETH, not a token'
  for:
  - what
  - evidence-1
- id: peer
  call: '0x66a503a1060ab3f2b1aaabed613fe30babbc1bde'
  fn: peers(uint32)(bytes32)
  args:
  - 30326
  is: '0xdd07f825254ed0d753da2b4af4484921c14cf6edd5b6e8fedf81b1bc07ea15de'
  says: the read inbound pathway has a configured peer
  for:
  - what
  - notes
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x66a503a1060ab3f2b1aaabed613fe30babbc1bde'
  is: 102761658000000000000
  says: the contract holds 102.76 ETH
  for:
  - evidence-1
  - whose
- id: credit
  source: '0x66a503a1060ab3f2b1aaabed613fe30babbc1bde'
  file: '@layerzerolabs/oft-evm/contracts/NativeOFTAdapter.sol'
  line: 112
  has: '(bool success, bytes memory data) = payable(_to).call{value: _amountLD}("");'
  says: a verified inbound message pays out of the contract's own balance
  for:
  - what
  - notes
- id: debit
  source: '0x66a503a1060ab3f2b1aaabed613fe30babbc1bde'
  file: '@layerzerolabs/oft-evm/contracts/NativeOFTAdapter.sol'
  line: 72
  has: uint256 requiredMsgValue = _fee.nativeFee + _removeDust(_sendParam.amountLD);
  says: the ETH held is what users sent in with each outbound transfer
  for:
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args:
  - '0x66a503a1060ab3f2b1aaabed613fe30babbc1bde'
  - 30326
  is:
  - '0xc02ab410f0734efa3f14628780e6e695156024c2'
  - false
  says: the receive library for messages from endpoint 30326
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  data: '0x2b3197b900000000000000000000000066a503a1060ab3f2b1aaabed613fe30babbc1bde000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000076760000000000000000000000000000000000000000000000000000000000000002'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000009c4000000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000500000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e30000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: EndpointV2.getConfig shows endpoint 30326 needs 5 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args:
  - '0x66a503a1060ab3f2b1aaabed613fe30babbc1bde'
  is: '0xbe634b030feaab661300667eaf82510a3a025413'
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
- id: initia
  source: '0x66a503a1060ab3f2b1aaabed613fe30babbc1bde'
  file: contracts/WrappedEther.sol
  line: 25
  has: // 30326 initia
  says: the verified source names endpoint 30326 Initia
  for:
  - what
- id: no-peer-arbitrum
  call: '0x66a503a1060ab3f2b1aaabed613fe30babbc1bde'
  fn: peers(uint32)(bytes32)
  args:
  - 30110
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no peer for endpoint 30110, so no release from it
  for:
  - what
  - notes
- id: no-peer-base
  call: '0x66a503a1060ab3f2b1aaabed613fe30babbc1bde'
  fn: peers(uint32)(bytes32)
  args:
  - 30184
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no peer for endpoint 30184, so no release from it
  for:
  - what
  - notes
- id: peer-history
  logs: '0x66a503a1060ab3f2b1aaabed613fe30babbc1bde'
  topic: '0x238399d427b947898edb290f5ff0f9109849b1c3ba196a42e35f00c50a54b98b'
  from: 22335822
  count: 5
  has: '0000000000000000000000000000000000000000000000000000000000007676dd07f825254ed0d753da2b4af4484921c14cf6edd5b6e8fedf81b1bc07ea15de'
  says: 5 PeerSet events since deployment, one setting the endpoint 30326 peer
  for:
  - what
  - notes
- id: peer-guard
  source: '0x66a503a1060ab3f2b1aaabed613fe30babbc1bde'
  file: '@layerzerolabs/oapp-evm/contracts/oapp/OAppReceiver.sol'
  line: 106
  has: if (_getPeerOrRevert(_origin.srcEid) != _origin.sender) revert OnlyPeer(_origin.srcEid, _origin.sender);
  says: lzReceive accepts only the endpoint and the configured peer
  for:
  - what
  - notes
- id: credit-call
  source: '0x66a503a1060ab3f2b1aaabed613fe30babbc1bde'
  file: '@layerzerolabs/oft-evm/contracts/OFTCore.sol'
  line: 277
  has: uint256 amountReceivedLD = _credit(toAddress, _toLD(_message.amountSD()), _origin.srcEid);
  says: _lzReceive pays the message's amount with no pause or rate limit
  for:
  - what
  - notes
- id: no-timeout-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: receiveLibraryTimeout(address,uint32)(address,uint256)
  args:
  - '0x66a503a1060ab3f2b1aaabed613fe30babbc1bde'
  - 30326
  is:
  - '0x0000000000000000000000000000000000000000'
  - 0
  says: no older receive library is still accepted in a grace period
  for:
  - notes
- id: uln-config
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  fn: getUlnConfig(address,uint32)((uint64,uint8,uint8,uint8,address[],address[]))
  args:
  - '0x66a503a1060ab3f2b1aaabed613fe30babbc1bde'
  - 30326
  is:
  - 40000
  - 5
  - 0
  - 0
  - - '0x06559ee34d85a88317bf0bfe307444116c631b67'
    - '0x380275805876ff19055ea900cdb2b46a94ecf20d'
    - '0x3a4636e9ab975d28d3af808b4e1c9fd936374e30'
    - '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
    - '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  - []
  says: 40,000 confirmations, 5 required DVNs, no optional DVNs
  for:
  - what
  - evidence-2
  - notes
- id: quorum-06559ee3
  call: '0x06559ee34d85a88317bf0bfe307444116c631b67'
  fn: quorum()(uint64)
  is: 1
  says: this DVN needs 1 signer signature
  for:
  - notes
- id: quorum-38027580
  call: '0x380275805876ff19055ea900cdb2b46a94ecf20d'
  fn: quorum()(uint64)
  is: 2
  says: this DVN needs 2 signer signatures
  for:
  - notes
- id: quorum-3a4636e9
  call: '0x3a4636e9ab975d28d3af808b4e1c9fd936374e30'
  fn: quorum()(uint64)
  is: 1
  says: this DVN needs 1 signer signature
  for:
  - notes
- id: quorum-589dedbd
  call: '0x589dedbd617e0cbcb916a9223f4d1300c294236b'
  fn: quorum()(uint64)
  is: 2
  says: this DVN needs 2 signer signatures
  for:
  - notes
- id: quorum-a59ba433
  call: '0xa59ba433ac34d2927232918ef5b2eaafcf130ba5'
  fn: quorum()(uint64)
  is: 1
  says: this DVN needs 1 signer signature
  for:
  - notes
- id: releases
  logs: '0x66a503a1060ab3f2b1aaabed613fe30babbc1bde'
  topic: '0xefed6d3500546b29533b128a29e3a94d70788727f0507505ac12eaf2e578fd9c'
  from: 26580001
  to: 26590000
  count: 4
  says: 4 OFTReceived payouts in the 10,000 blocks to the block
  for:
  - what
  - evidence-3
- id: owner
  call: '0x66a503a1060ab3f2b1aaabed613fe30babbc1bde'
  fn: owner()(address)
  is: '0xbe634b030feaab661300667eaf82510a3a025413'
  says: the owner, which can set peers and the delegate, is the same OneSig
  for:
  - admin
  - action
  - notes
- id: onesig-threshold
  call: '0xbe634b030feaab661300667eaf82510a3a025413'
  fn: threshold()(uint256)
  is: 5
  says: the owner and delegate OneSig needs 5 signatures
  for:
  - notes
- id: onesig-signers
  call: '0xbe634b030feaab661300667eaf82510a3a025413'
  fn: totalSigners()(uint256)
  is: 7
  says: the OneSig has 7 signers
  for:
  - notes
- id: no-impl-slot
  storage: '0x66a503a1060ab3f2b1aaabed613fe30babbc1bde'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a9e1ee3e7d1ae5e5f8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty; the code is not a proxy
  for:
  - notes
- id: ecdsa-06559ee3
  source: '0x06559ee34d85a88317bf0bfe307444116c631b67'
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
- id: ecdsa-3a4636e9
  source: '0x3a4636e9ab975d28d3af808b4e1c9fd936374e30'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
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
  note: "tools/verify_card.py, another model, from --prepare: Node reads settle peer 30326, receive lib 0xc02ab410 (no timeout lib), 5 required DVNs (quorums 1,2,1,2,1), 102.76 ETH held, 4 recent payouts; _credit pays from balance; path live"
  claims: "0c78470e302581445e6b253eba6a257ee123ff2a400f66d047f929500426eea5"
related:
- dvn-06559ee3-dvn-ecdsa-signers
- dvn-38027580-dvn-ecdsa-signers
- dvn-3a4636e9-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 102.76 ETH that users locked and pays it out when a transfer from Initia, its only peer, is verified. That release path is live, with no pause or limit. It needs 5 DVNs, each a group of ECDSA signer keys that a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x66a503a1060ab3f2b1aaabed613fe30babbc1bde#readContract) holds native ETH, not a token: 102.76 ETH.
- [EndpointV2](https://etherscan.io/address/0x1a44076050125825900e736c501f859c50fe728c#readContract) `getConfig` requires 5 DVNs and no others for messages from Initia (endpoint 30326).
- The adapter's [event log](https://etherscan.io/address/0x66a503a1060ab3f2b1aaabed613fe30babbc1bde#events) shows 4 payouts from Initia in the last 10,000 blocks.

## Reviewer notes

### Mechanism

A native OFT adapter: send() takes the user's ETH as msg.value (NativeOFTAdapter line 72), and lzReceive, callable only by EndpointV2 for a packet from the configured peer (OAppReceiver line 106), calls _credit (OFTCore line 277), which sends the amount out of the contract's balance (NativeOFTAdapter line 112). No pause, rate limit or inspector sits on this path; msgInspector applies to sends only. EndpointV2 delivers a packet once receive library 0xc02ab410 (ReceiveUln302, set for this OApp, isDefault false; no grace-period library) has committed it, which needs every required DVN and the optional threshold (ReceiveUlnBase line 110). For endpoint 30326 (Initia, per a source comment), the only one with a peer, the config is 40,000 confirmations, 5 required DVNs (0x06559ee3 quorum 1, 0x38027580 quorum 2, 0x3a4636e9 quorum 1, 0x589dedbd quorum 2, 0xa59ba433 quorum 1), no optional DVNs. Each DVN is a contract whose MultiSig recovers signers with ECDSA, and each has a confirmed card. Forging 7 signer keys in all verifies a packet that pays the escrow to the attacker. The path is live: the peer, library and DVNs are set, the contract holds ETH, and 4 payouts from 30326 ran in the 10,000 blocks to the block.

Who can change it: the owner (setPeer, setDelegate) and the EndpointV2 delegate (setConfig, setReceiveLibrary) are both OneSig 0xbe634b03, a 5-of-7 ECDSA multisig; the adapter itself is not upgradeable. The fix is a setting once post-quantum DVNs exist, and those DVNs' operators must ship them first: several parties, MEDIUM. The OneSig's own ECDSA signers are a separate exposure, outside this card.

### Checks

- eth_getCode at block 26,590,000: 11,077 bytes; deployed at block 22,335,822 (no code a block before).
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; no DELEGATECALL and no upgrade selector.
- owner() and delegates() both 0xbe634b03, a verified OneSig with threshold 5 of 7 signers.
- Peers: PeerSet logs scanned from deployment to the block in 10,000-block windows: 30110 and 30184 set at deployment and cleared at block 25,137,658; 30326 set at block 22,336,119 and still set. Peers of 30101, 30102, 30109, 30110, 30111 and 30184 read as zero.
- getReceiveLibrary(30326) = 0xc02ab410, isDefault false; receiveLibraryTimeout empty; getUlnConfig and EndpointV2 getConfig agree.
- Every DVN has code (17,973 or 20,004 bytes) and a positive quorum; none is a dead address.
- value at block 26,590,000: 102.76 ETH + 1 priced token = $145,119; the adapter pays out only ETH.
- whose: the ETH comes in through send() as users' msg.value, so it is users' money.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment written for issue #2291; proposed MEDIUM.
- 2026-12-13: second reading for #2331: every guard on the release path read at the block; the path is live; MEDIUM kept, as for the other DVN escrow cards.
