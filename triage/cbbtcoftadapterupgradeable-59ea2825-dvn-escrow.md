---
id: cbbtcoftadapterupgradeable-59ea2825-dvn-escrow
format: 2
title: cbBTC lockbox adapter releases its escrow on forgeable DVN signatures
status: candidate
severity: MEDIUM
justification: Forged DVN signatures release the escrow; the delegate can switch DVNs once post-quantum ones exist.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x59ea2825d8ad7d60cc6aa77ffbdd0e89c0fbf539'
  name: CbBTCOFTAdapterUpgradeable
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x59ea2825d8ad7d60cc6aa77ffbdd0e89c0fbf539#code
  proxy_of: '0xb401bd89c7a6c2bd7bcdff9035e2b0877077cb56'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: '0x2dbdad47886735dd4cffcf17445c85aec0383e09'
value:
  usd: 284937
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
  call: '0x59ea2825d8ad7d60cc6aa77ffbdd0e89c0fbf539'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x59ea2825d8ad7d60cc6aa77ffbdd0e89c0fbf539'
  fn: token()(address)
  is: '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  says: the adapter's token is cbBTC
  for:
  - what
  - evidence-1
- id: peer
  call: '0x59ea2825d8ad7d60cc6aa77ffbdd0e89c0fbf539'
  fn: peers(uint32)(bytes32)
  args:
  - 30377
  is: '0x0000000000000000000000007048c9e4abd0cf0219e95a17a8c6908dfc4f0ee4'
  says: the read inbound pathway has a configured peer
  for:
  - what
  - notes
- id: held
  call: '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  fn: balanceOf(address)(uint256)
  args:
  - '0x59ea2825d8ad7d60cc6aa77ffbdd0e89c0fbf539'
  is: 599371118
  says: the adapter holds 5.99 cbBTC
  for:
  - evidence-1
- id: credit
  source: '0xb401bd89c7a6c2bd7bcdff9035e2b0877077cb56'
  file: '@layerzerolabs/oft-evm-upgradeable/contracts/oft/OFTAdapterUpgradeable.sol'
  line: 115
  has: innerToken.safeTransfer(_to, _amountLD);
  says: a verified inbound message pays out of the contract's own balance
  for:
  - what
  - notes
- id: debit
  source: '0xb401bd89c7a6c2bd7bcdff9035e2b0877077cb56'
  file: '@layerzerolabs/oft-evm-upgradeable/contracts/oft/OFTAdapterUpgradeable.sol'
  line: 95
  has: innerToken.safeTransferFrom(_from, address(this), amountSentLD);
  says: the balance is what users locked when sending out
  for:
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args:
  - '0x59ea2825d8ad7d60cc6aa77ffbdd0e89c0fbf539'
  - 30377
  is:
  - '0xc02ab410f0734efa3f14628780e6e695156024c2'
  - false
  says: the receive library for messages from endpoint 30377
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  data: '0x2b3197b900000000000000000000000059ea2825d8ad7d60cc6aa77ffbdd0e89c0fbf539000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000076a90000000000000000000000000000000000000000000000000000000000000002'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff400000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf40000000000000000000000000000000000000000000000000000000000000000'
  says: EndpointV2.getConfig shows endpoint 30377 needs 3 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args:
  - '0x59ea2825d8ad7d60cc6aa77ffbdd0e89c0fbf539'
  is: '0x592e0d5f382e83406eadc6532a559a457aae7d3b'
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
- id: ecdsa-373a6e5c
  source: '0x373a6e5c0c4e89e24819f00aa37ea370917aaff4'
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: The configured DVN recovers its signer quorum with ECDSA.
  for:
  - what
  - justification
  - notes
- id: ecdsa-58249a2e
  source: '0x58249a2ec05c1978bf21df1f5ec1847e42455cf4'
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
- dvn-373a6e5c-dvn-ecdsa-signers
- dvn-58249a2e-dvn-ecdsa-signers
---

## What happens

This LayerZero cbBTC OFT adapter holds 5.99 cbBTC on Ethereum and releases it when a transfer from another chain is verified. Its endpoint 30377 pathway requires 3 DVNs, each checking ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x59ea2825d8ad7d60cc6aa77ffbdd0e89c0fbf539#readContract) holds 5.99 cbBTC.
- [EndpointV2](https://etherscan.io/address/0x1a44076050125825900e736c501f859c50fe728c#readContract) `getConfig` requires 3 DVNs for messages from endpoint 30377.

## Reviewer notes

### Mechanism

An OFT adapter locks on send and pays out of its balance in _credit, called from lzReceive once EndpointV2 delivers a packet that receive library 0xc02ab410 (not the default) has committed. For endpoint 30377 the library requires every required DVN (0x06559ee3, 0x373a6e5c, 0x58249a2e). Each has a card showing an ECDSA signer quorum; forging enough of each one's keys verifies a packet that pays the escrow to the attacker. The endpoint delegate 0x592e0d5f can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM. The address is a proxy to 0xb401bd89; its admin can also replace the code.

### Checks

- eth_getCode at block 26,590,000: 2,739 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xb401bd89c7a6c2bd7bcdff9035e2b0877077cb56
- EIP-1967 admin slot at block 26,590,000: 0x2dbdad47886735dd4cffcf17445c85aec0383e09
- Sourcify/Blockscout/Routescan for 0x59ea2825d8ad7d60cc6aa77ffbdd0e89c0fbf539: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout/Routescan for 0xb401bd89c7a6c2bd7bcdff9035e2b0877077cb56: verified, name CbBTCOFTAdapterUpgradeable
- value at block 26,590,000: 0.00 ETH + 1 priced token = $284,937
- Config read for endpoint 30377 only, the pathway with a peer set; other pathways are outside this claim.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment written for issue #2291; proposed MEDIUM.
