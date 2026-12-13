---
id: wrappedether-66a503a1-dvn-escrow
format: 2
title: Native ETH adapter releases its escrow on forgeable DVN signatures
status: candidate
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
reviews: []
related:
- dvn-06559ee3-dvn-ecdsa-signers
- dvn-38027580-dvn-ecdsa-signers
- dvn-3a4636e9-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero native-ETH OFT adapter holds 102.76 ETH on Ethereum and releases it when a transfer from another chain is verified. Its endpoint 30326 pathway requires 5 DVNs, each checking ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x66a503a1060ab3f2b1aaabed613fe30babbc1bde#readContract) is a native adapter and holds 102.76 ETH.
- [EndpointV2](https://etherscan.io/address/0x1a44076050125825900e736c501f859c50fe728c#readContract) `getConfig` requires 5 DVNs for messages from endpoint 30326.

## Reviewer notes

### Mechanism

An OFT adapter locks on send and pays out of its balance in _credit, called from lzReceive once EndpointV2 delivers a packet that receive library 0xc02ab410 (not the default) has committed. For endpoint 30326 the library requires every required DVN (0x06559ee3, 0x38027580, 0x3a4636e9, 0x589dedbd, 0xa59ba433). Each has a card showing an ECDSA signer quorum; forging enough of each one's keys verifies a packet that pays the escrow to the attacker. The endpoint delegate 0xbe634b03 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,590,000: 11,077 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0xbe634b030feaab661300667eaf82510a3a025413
- Sourcify/Blockscout/Routescan for 0x66a503a1060ab3f2b1aaabed613fe30babbc1bde: verified, name WrappedEther
- value at block 26,590,000: 102.76 ETH + 1 priced token = $145,119
- Config read for endpoint 30326 only, the pathway with a peer set; other pathways are outside this claim.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment written for issue #2291; proposed MEDIUM.
