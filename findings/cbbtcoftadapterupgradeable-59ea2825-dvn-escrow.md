---
id: cbbtcoftadapterupgradeable-59ea2825-dvn-escrow
format: 2
title: cbBTC lockbox adapter releases its escrow on forgeable DVN signatures
status: confirmed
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
  says: EndpointV2.getConfig shows endpoint 30377 needs 3 required DVNs, no optional ones, 1 confirmation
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
- id: quorum-06559ee3
  call: '0x06559ee34d85a88317bf0bfe307444116c631b67'
  fn: quorum()(uint64)
  is: 1
  says: this required DVN accepts one signer's signature
  for:
  - notes
- id: quorum-373a6e5c
  call: '0x373a6e5c0c4e89e24819f00aa37ea370917aaff4'
  fn: quorum()(uint64)
  is: 1
  says: this required DVN accepts one signer's signature
  for:
  - notes
- id: quorum-58249a2e
  call: '0x58249a2ec05c1978bf21df1f5ec1847e42455cf4'
  fn: quorum()(uint64)
  is: 1
  says: this required DVN accepts one signer's signature
  for:
  - notes
- id: owner
  call: '0x59ea2825d8ad7d60cc6aa77ffbdd0e89c0fbf539'
  fn: owner()(address)
  is: '0x592e0d5f382e83406eadc6532a559a457aae7d3b'
  says: the OApp's owner is the same address as its endpoint delegate
  for:
  - notes
- id: proxyadmin-owner
  call: '0x2dbdad47886735dd4cffcf17445c85aec0383e09'
  fn: owner()(address)
  is: '0x592e0d5f382e83406eadc6532a559a457aae7d3b'
  says: the proxy admin, which can upgrade the code, is owned by that address too
  for:
  - notes
- id: safe-threshold
  call: '0x592e0d5f382e83406eadc6532a559a457aae7d3b'
  fn: getThreshold()(uint256)
  is: 4
  says: the owner and delegate is a Safe needing 4 signatures
  for:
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
  says: the Safe has 6 owners
  for:
  - notes
- id: no-pause
  selector: '0xb401bd89c7a6c2bd7bcdff9035e2b0877077cb56'
  fn: paused()
  absent: true
  says: the implementation has no paused() function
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
  note: "tools/verify_card.py, another model, from --prepare: Escrow release settled: _credit pays from balance (OFTAdapterUpgradeable.sol:115), peer and ULN302 set, 3 required ECDSA DVNs quorum 1, no optional, no pause: path live"
  claims: "86711c819a2ab9ca9a9f350546c38cc68d45b6c5a0561510b831f82c43c6f867"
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

An OFT adapter locks on send and pays out of its balance in _credit, called from lzReceive once EndpointV2 delivers a packet that receive library 0xc02ab410 (set for this OApp, default flag false; also the endpoint's default for 30377) has committed. For endpoint 30377 the library requires every required DVN (0x06559ee3, 0x373a6e5c, 0x58249a2e), no optional DVNs, 1 confirmation. Each DVN has quorum 1 and a card showing an ECDSA signer set; forging one signer key of each verifies a packet that pays the escrow to the attacker. The implementation has no paused() function, and _credit transfers with no further guard. The endpoint delegate 0x592e0d5f, also the owner and the proxy admin's owner, is a 4-of-6 Safe; it can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM. The same Safe can also replace the code through proxy admin 0x2dbdad47.

### Checks

- eth_getCode at block 26,590,000: 2,739 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xb401bd89c7a6c2bd7bcdff9035e2b0877077cb56
- EIP-1967 admin slot at block 26,590,000: 0x2dbdad47886735dd4cffcf17445c85aec0383e09
- Sourcify/Blockscout/Routescan for 0x59ea2825d8ad7d60cc6aa77ffbdd0e89c0fbf539: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout/Routescan for 0xb401bd89c7a6c2bd7bcdff9035e2b0877077cb56: verified, name CbBTCOFTAdapterUpgradeable
- value at block 26,590,000: 0.00 ETH + 1 priced token = $284,937
- Implementation source on Sourcify read: CbBTCOFTAdapterUpgradeable adds only initialize and sharedDecimals; no pause or rate limit.
- receiveLibraryTimeout for 30377 at block 26,590,000: none set.
- Config read for endpoint 30377 only, whose peer is set; other pathways are outside this claim.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment written for issue #2291; proposed MEDIUM.
- 2026-12-13: second reading for #2331 by another participant: peer, receive library, ULN config, DVN quorums, owner, delegate, proxy admin and Safe re-read at the block; MEDIUM kept; confirmed.
