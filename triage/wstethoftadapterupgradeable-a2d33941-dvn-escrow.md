---
id: wstethoftadapterupgradeable-a2d33941-dvn-escrow
format: 2
title: wstETH lockbox adapter releases its escrow on forgeable DVN signatures
status: candidate
severity: MEDIUM
justification: Forged DVN signatures release the escrow; the delegate can switch DVNs once post-quantum ones exist.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xa2d339411624cfb6243f909b064e07320919ee3f'
  name: wstETHOFTAdapterUpgradeable
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xa2d339411624cfb6243f909b064e07320919ee3f#code
  proxy_of: '0x1a9dd47b69e01a1a48a162bf52bd447b1b41ce06'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: '0xc958012809a696ad2d2d2a78e756b610dc726782'
value:
  usd: 3520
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
  call: '0xa2d339411624cfb6243f909b064e07320919ee3f'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xa2d339411624cfb6243f909b064e07320919ee3f'
  fn: token()(address)
  is: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  says: the adapter's token is wstETH
  for:
  - what
  - evidence-1
- id: peer
  call: '0xa2d339411624cfb6243f909b064e07320919ee3f'
  fn: peers(uint32)(bytes32)
  args:
  - 30280
  is: '0x000000000000000000000000be574b6219c6d985d08712e90c21a88fd55f1ae8'
  says: the read inbound pathway has a configured peer
  for:
  - what
  - notes
- id: held
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa2d339411624cfb6243f909b064e07320919ee3f'
  is: 1994564000000000000
  says: the adapter holds 1.99 wstETH
  for:
  - evidence-1
- id: credit
  source: '0x1a9dd47b69e01a1a48a162bf52bd447b1b41ce06'
  file: '@layerzerolabs/oft-evm-upgradeable/contracts/oft/OFTAdapterUpgradeable.sol'
  line: 115
  has: innerToken.safeTransfer(_to, _amountLD);
  says: a verified inbound message pays out of the contract's own balance
  for:
  - what
  - notes
- id: debit
  source: '0x1a9dd47b69e01a1a48a162bf52bd447b1b41ce06'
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
  - '0xa2d339411624cfb6243f909b064e07320919ee3f'
  - 30280
  is:
  - '0xc02ab410f0734efa3f14628780e6e695156024c2'
  - false
  says: the receive library for messages from endpoint 30280
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  data: '0x2b3197b9000000000000000000000000a2d339411624cfb6243f909b064e07320919ee3f000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000076480000000000000000000000000000000000000000000000000000000000000002'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000e552485d02edd3067fe7fcbd4dd56bb1d3a998d20000000000000000000000000000000000000000000000000000000000000000'
  says: EndpointV2.getConfig shows endpoint 30280 needs 3 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args:
  - '0xa2d339411624cfb6243f909b064e07320919ee3f'
  is: '0x135ad32942147315ab3bcf8d85f4eeec24529133'
  says: the endpoint delegate that can change the DVN config
  for:
  - justification
  - action
- id: resumed
  call: '0xa2d339411624cfb6243f909b064e07320919ee3f'
  fn: isPaused()(bool)
  is: false
  says: releases are not paused at the block
  for:
  - what
  - notes
- id: pause-guard
  source: '0x1a9dd47b69e01a1a48a162bf52bd447b1b41ce06'
  file: contracts/wstETHOFTAdapterUpgradeable.sol
  line: 31
  has: ) internal virtual override whenResumed returns (uint256 amountReceivedLD) {
  says: a pauser can stop releases
  for:
  - notes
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
- id: ecdsa-e552485d
  source: '0xe552485d02edd3067fe7fcbd4dd56bb1d3a998d2'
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
- dvn-a4fe5a5b-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
- dvn-e552485d-dvn-ecdsa-signers
---

## What happens

This LayerZero wstETH OFT adapter holds 1.99 wstETH on Ethereum and releases it when a transfer from another chain is verified. Its endpoint 30280 pathway requires 3 DVNs, each checking ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0xa2d339411624cfb6243f909b064e07320919ee3f#readContract) holds 1.99 wstETH.
- [EndpointV2](https://etherscan.io/address/0x1a44076050125825900e736c501f859c50fe728c#readContract) `getConfig` requires 3 DVNs for messages from endpoint 30280.

## Reviewer notes

### Mechanism

An OFT adapter locks on send and pays out of its balance in _credit, called from lzReceive once EndpointV2 delivers a packet that receive library 0xc02ab410 (not the default) has committed. For endpoint 30280 the library requires every required DVN (0xa4fe5a5b, 0xa59ba433, 0xe552485d). Each has a card showing an ECDSA signer quorum; forging enough of each one's keys verifies a packet that pays the escrow to the attacker. The endpoint delegate 0x135ad329 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM. The address is a proxy to 0x1a9dd47b; its admin can also replace the code. _credit is whenResumed: a pauser can stop releases; not paused at the block.

### Checks

- eth_getCode at block 26,590,000: 2,227 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x1a9dd47b69e01a1a48a162bf52bd447b1b41ce06
- EIP-1967 admin slot at block 26,590,000: 0xc958012809a696ad2d2d2a78e756b610dc726782
- Sourcify/Blockscout/Routescan for 0xa2d339411624cfb6243f909b064e07320919ee3f: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout/Routescan for 0x1a9dd47b69e01a1a48a162bf52bd447b1b41ce06: verified, name wstETHOFTAdapterUpgradeable
- value at block 26,590,000: 0.00 ETH + 1 priced token = $3,520
- Config read for endpoint 30280 only, the pathway with a peer set; other pathways are outside this claim.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment written for issue #2291; proposed MEDIUM.
