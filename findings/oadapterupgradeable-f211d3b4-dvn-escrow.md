---
id: oadapterupgradeable-f211d3b4-dvn-escrow
format: 2
title: WETH lockbox adapter releases its escrow on forgeable DVN signatures
status: confirmed
severity: MEDIUM
justification: Forged DVN signatures release the escrow; the delegate can switch DVNs once post-quantum ones exist.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xf211d3b40a74632162f45f4d42a461b663694a9d'
  name: OAdapterUpgradeable
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xf211d3b40a74632162f45f4d42a461b663694a9d#code
  proxy_of: '0x13b380b878eae3cdcf0b1bede31b5eceb253ec0b'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: '0x1219c409fabe2c27bd0d1a565daeed9bd9f271de'
value:
  usd: 163012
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
  call: '0xf211d3b40a74632162f45f4d42a461b663694a9d'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xf211d3b40a74632162f45f4d42a461b663694a9d'
  fn: token()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the adapter's token is WETH
  for:
  - what
  - evidence-1
- id: peer
  call: '0xf211d3b40a74632162f45f4d42a461b663694a9d'
  fn: peers(uint32)(bytes32)
  args:
  - 30377
  is: '0x00000000000000000000000061d66bc21fed820938021b06e9b2291f3fb91945'
  says: the read inbound pathway has a configured peer
  for:
  - what
  - notes
- id: held
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf211d3b40a74632162f45f4d42a461b663694a9d'
  is: 115432143000000000000
  says: the adapter holds 115.43 WETH
  for:
  - evidence-1
- id: credit
  source: '0x13b380b878eae3cdcf0b1bede31b5eceb253ec0b'
  file: '@layerzerolabs/oft-evm-upgradeable/contracts/oft/OFTAdapterUpgradeable.sol'
  line: 115
  has: innerToken.safeTransfer(_to, _amountLD);
  says: a verified inbound message pays out of the contract's own balance
  for:
  - what
  - notes
- id: debit
  source: '0x13b380b878eae3cdcf0b1bede31b5eceb253ec0b'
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
  - '0xf211d3b40a74632162f45f4d42a461b663694a9d'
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
  data: '0x2b3197b9000000000000000000000000f211d3b40a74632162f45f4d42a461b663694a9d000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000076a90000000000000000000000000000000000000000000000000000000000000002'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff400000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf40000000000000000000000000000000000000000000000000000000000000000'
  says: endpoint 30377 needs 3 required DVNs, no optional ones, 1 confirmation
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args:
  - '0xf211d3b40a74632162f45f4d42a461b663694a9d'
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
- id: only-endpoint
  source: '0x13b380b878eae3cdcf0b1bede31b5eceb253ec0b'
  file: '@layerzerolabs/oapp-evm-upgradeable/contracts/oapp/OAppReceiverUpgradeable.sol'
  line: 114
  has: if (address(endpoint) != msg.sender) revert OnlyEndpoint(msg.sender);
  says: lzReceive runs only when EndpointV2 delivers a verified packet
  for:
  - what
  - notes
- id: only-peer
  source: '0x13b380b878eae3cdcf0b1bede31b5eceb253ec0b'
  file: '@layerzerolabs/oapp-evm-upgradeable/contracts/oapp/OAppReceiverUpgradeable.sol'
  line: 117
  has: if (_getPeerOrRevert(_origin.srcEid) != _origin.sender) revert OnlyPeer(_origin.srcEid, _origin.sender);
  says: the packet must come from the configured peer of its source endpoint
  for:
  - notes
- id: no-pause
  selector: '0x13b380b878eae3cdcf0b1bede31b5eceb253ec0b'
  fn: paused()
  absent: true
  says: the implementation has no pause switch on the release
  for:
  - notes
- id: owner
  call: '0xf211d3b40a74632162f45f4d42a461b663694a9d'
  fn: owner()(address)
  is: '0x592e0d5f382e83406eadc6532a559a457aae7d3b'
  says: the OApp owner, who sets peers and the delegate, is the same address
  for:
  - notes
- id: safe-version
  call: '0x592e0d5f382e83406eadc6532a559a457aae7d3b'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner and delegate is a Safe 1.4.1
  for:
  - justification
  - notes
- id: safe-threshold
  call: '0x592e0d5f382e83406eadc6532a559a457aae7d3b'
  fn: getThreshold()(uint256)
  is: 4
  says: the Safe needs 4 signatures
  for:
  - justification
  - notes
- id: safe-owners
  call: '0x592e0d5f382e83406eadc6532a559a457aae7d3b'
  fn: getOwners()(address[])
  is:
  - '0x97df5af9a70f1420e74c11531e8603683c291e59'
  - '0xebb45142b73656824b3cf61b653f737fd758154d'
  - '0x8bb484e9a49b12586fe3243f8bb364e9f61b3c2f'
  - '0x13b76c2be8f7d750c7713160ac606bf810e2a59a'
  - '0x0e25544ce588b125bf45634a734ce161fa6d12b5'
  - '0x6ece2bdb904bcfcb46a3c41b760062e551039101'
  says: of 6 owners
  for:
  - notes
- id: proxyadmin-owner
  call: '0x1219c409fabe2c27bd0d1a565daeed9bd9f271de'
  fn: owner()(address)
  is: '0x592e0d5f382e83406eadc6532a559a457aae7d3b'
  says: the proxy admin, which can replace the code, is owned by the same Safe
  for:
  - notes
- id: dvn-code-06559ee3
  code: '0x06559ee34d85a88317bf0bfe307444116c631b67'
  is: contract
  says: the first required DVN is a deployed contract
  for:
  - notes
- id: dvn-code-373a6e5c
  code: '0x373a6e5c0c4e89e24819f00aa37ea370917aaff4'
  is: contract
  says: the second required DVN is a deployed contract
  for:
  - notes
- id: dvn-code-58249a2e
  code: '0x58249a2ec05c1978bf21df1f5ec1847e42455cf4'
  is: contract
  says: the third required DVN is a deployed contract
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
  note: "tools/verify_card.py, another model, from --prepare: Release path read at the block: peer for 30377 set, own receive lib requires DVNs 0x06559ee3/0x373a6e5c/0x58249a2e (all ECDSA MultiSig), no pause; _credit pays from the WETH balance"
  claims: "bb6bbb5a6e8633f3fffbdb4bb03ad35cc08873f42a118eee382839c1aa9a80fa"
related:
- dvn-06559ee3-dvn-ecdsa-signers
- dvn-373a6e5c-dvn-ecdsa-signers
- dvn-58249a2e-dvn-ecdsa-signers
---

## What happens

This LayerZero WETH OFT adapter holds 115.43 WETH on Ethereum and releases it when a transfer from another chain is verified. Its endpoint 30377 pathway requires 3 DVNs, each checking ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0xf211d3b40a74632162f45f4d42a461b663694a9d#readContract) holds 115.43 WETH.
- [EndpointV2](https://etherscan.io/address/0x1a44076050125825900e736c501f859c50fe728c#readContract) `getConfig` requires 3 DVNs for messages from endpoint 30377.

## Reviewer notes

### Mechanism

An OFT adapter locks on send and pays out of its balance in _credit, called from lzReceive once EndpointV2 delivers a packet that receive library 0xc02ab410 (set for this OApp, not inherited as default) has committed. lzReceive checks only that the caller is the endpoint and the sender is the peer set for its source endpoint; there is no pause or rate limit. For endpoint 30377 the library requires all 3 required DVNs (0x06559ee3, 0x373a6e5c, 0x58249a2e), no optional DVNs, 1 confirmation. Each has a card showing an ECDSA signer quorum; forging enough of each one's keys verifies a packet that pays the escrow to the attacker. The endpoint delegate 0x592e0d5f can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM. The delegate is also the OApp owner and owns the proxy admin 0x1219c409: a 4-of-6 Safe 1.4.1, which can also replace the code of this proxy to 0x13b380b8.

### Checks

- eth_getCode at block 26,590,000: 2,739 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x13b380b878eae3cdcf0b1bede31b5eceb253ec0b
- EIP-1967 admin slot at block 26,590,000: 0x1219c409fabe2c27bd0d1a565daeed9bd9f271de
- Sourcify/Blockscout/Routescan for 0xf211d3b40a74632162f45f4d42a461b663694a9d: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout/Routescan for 0x13b380b878eae3cdcf0b1bede31b5eceb253ec0b: verified, name OAdapterUpgradeable
- value at block 26,590,000: 0.00 ETH + 1 priced token = $163,012
- Config read for endpoint 30377 only, the pathway with a peer set; other pathways are outside this claim.
- Second reading at block 26,590,000: WETH balanceOf 115.43, ETH 0; peer for 30377 set; getReceiveLibrary returns 0xc02ab410 with isDefault false, the same library as the endpoint default for 30377; getUlnConfig: 1 confirmation, 3 required DVNs, 0 optional, threshold 0; each DVN has code; no paused() selector in the implementation, whose source adds nothing to OFTAdapterUpgradeable.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment written for issue #2291; proposed MEDIUM.
- 2026-12-13: read again for #2331 by a second reader: every guard read at the block, MEDIUM kept (live peer, fix needs DVN operators to ship post-quantum DVNs, as the filed DVN escrow cards).
