---
id: pyusdoftadapter-688e7214-dvn-escrow
format: 2
title: PYUSD lockbox adapter releases its escrow on forgeable DVN signatures
status: candidate
severity: MEDIUM
justification: Forged DVN signatures release the escrow; the delegate can switch DVNs once post-quantum ones exist.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x688e72142674041f8f6af4c808a4045ca1d6ac82'
  name: PYUSDOFTAdapter
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x688e72142674041f8f6af4c808a4045ca1d6ac82#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x8b7c2c56a7a01d8b7480ffa082aa4d254cd07d60'
value:
  usd: 128500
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
  call: '0x688e72142674041f8f6af4c808a4045ca1d6ac82'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x688e72142674041f8f6af4c808a4045ca1d6ac82'
  fn: token()(address)
  is: '0x6c3ea9036406852006290770bedfcaba0e23a0e8'
  says: the adapter's token is PYUSD
  for:
  - what
  - evidence-1
- id: peer
  call: '0x688e72142674041f8f6af4c808a4045ca1d6ac82'
  fn: peers(uint32)(bytes32)
  args:
  - 30362
  is: '0x000000000000000000000000688e72142674041f8f6af4c808a4045ca1d6ac82'
  says: the read inbound pathway has a configured peer
  for:
  - what
  - notes
- id: held
  call: '0x6c3ea9036406852006290770bedfcaba0e23a0e8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x688e72142674041f8f6af4c808a4045ca1d6ac82'
  is: 128481045379
  says: the adapter holds 128,481 PYUSD
  for:
  - evidence-1
- id: credit
  source: '0x688e72142674041f8f6af4c808a4045ca1d6ac82'
  file: '@layerzerolabs/oft-evm/contracts/OFTAdapter.sol'
  line: 102
  has: innerToken.safeTransfer(_to, _amountLD);
  says: a verified inbound message pays out of the contract's own balance
  for:
  - what
  - notes
- id: debit
  source: '0x688e72142674041f8f6af4c808a4045ca1d6ac82'
  file: '@layerzerolabs/oft-evm/contracts/OFTAdapter.sol'
  line: 82
  has: innerToken.safeTransferFrom(_from, address(this), amountSentLD);
  says: the balance is what users locked when sending out
  for:
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args:
  - '0x688e72142674041f8f6af4c808a4045ca1d6ac82'
  - 30362
  is:
  - '0xc02ab410f0734efa3f14628780e6e695156024c2'
  - false
  says: the receive library for messages from endpoint 30362
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  data: '0x2b3197b9000000000000000000000000688e72142674041f8f6af4c808a4045ca1d6ac82000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000769a0000000000000000000000000000000000000000000000000000000000000002'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000400000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff400000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000'
  says: EndpointV2.getConfig shows endpoint 30362 needs 4 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args:
  - '0x688e72142674041f8f6af4c808a4045ca1d6ac82'
  is: '0x8b7c2c56a7a01d8b7480ffa082aa4d254cd07d60'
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
- dvn-a4fe5a5b-dvn-ecdsa-signers
---

## What happens

This LayerZero PYUSD OFT adapter holds 128,481 PYUSD on Ethereum and releases it when a transfer from another chain is verified. Its endpoint 30362 pathway requires 4 DVNs, each checking ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x688e72142674041f8f6af4c808a4045ca1d6ac82#readContract) holds 128,481 PYUSD.
- [EndpointV2](https://etherscan.io/address/0x1a44076050125825900e736c501f859c50fe728c#readContract) `getConfig` requires 4 DVNs for messages from endpoint 30362.

## Reviewer notes

### Mechanism

An OFT adapter locks on send and pays out of its balance in _credit, called from lzReceive once EndpointV2 delivers a packet that receive library 0xc02ab410 (not the default) has committed. For endpoint 30362 the library requires every required DVN (0x06559ee3, 0x373a6e5c, 0x58249a2e, 0xa4fe5a5b). Each has a card showing an ECDSA signer quorum; forging enough of each one's keys verifies a packet that pays the escrow to the attacker. The endpoint delegate 0x8b7c2c56 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,590,000: 11,048 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0x8b7c2c56a7a01d8b7480ffa082aa4d254cd07d60
- Sourcify/Blockscout/Routescan for 0x688e72142674041f8f6af4c808a4045ca1d6ac82: verified, name PYUSDOFTAdapter
- value at block 26,590,000: 0.00 ETH + 1 priced token = $128,500
- Config read for endpoint 30362 only, the pathway with a peer set; other pathways are outside this claim.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment written for issue #2291; proposed MEDIUM.
