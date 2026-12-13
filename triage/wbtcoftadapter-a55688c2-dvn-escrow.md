---
id: wbtcoftadapter-a55688c2-dvn-escrow
format: 2
title: WBTC lockbox adapter releases its escrow on forgeable DVN signatures
status: candidate
severity: MEDIUM
justification: Forged DVN signatures release the escrow; the delegate can switch DVNs once post-quantum ones exist.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xa55688c280e725704cfe8ea30ed33fe5b91ce6a4'
  name: WBTCOFTAdapter
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xa55688c280e725704cfe8ea30ed33fe5b91ce6a4#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0xd7e22951de7af453aac5400d6e072e3b63beb7e2'
value:
  usd: 62115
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
  call: '0xa55688c280e725704cfe8ea30ed33fe5b91ce6a4'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xa55688c280e725704cfe8ea30ed33fe5b91ce6a4'
  fn: token()(address)
  is: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  says: the adapter's token is WBTC
  for:
  - what
  - evidence-1
- id: peer
  call: '0xa55688c280e725704cfe8ea30ed33fe5b91ce6a4'
  fn: peers(uint32)(bytes32)
  args:
  - 30325
  is: '0xbdf86868a32dbae96f2cd50ab05b4be43b92e84e793a4fc01b5b460cc38fdc14'
  says: the read inbound pathway has a configured peer
  for:
  - what
  - notes
- id: held
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa55688c280e725704cfe8ea30ed33fe5b91ce6a4'
  is: 132460742
  says: the adapter holds 1.32 WBTC
  for:
  - evidence-1
- id: credit
  source: '0xa55688c280e725704cfe8ea30ed33fe5b91ce6a4'
  file: lib/layerzero-v2/packages/layerzero-v2/evm/oapp/contracts/oft/OFTAdapter.sol
  line: 102
  has: innerToken.safeTransfer(_to, _amountLD);
  says: a verified inbound message pays out of the contract's own balance
  for:
  - what
  - notes
- id: debit
  source: '0xa55688c280e725704cfe8ea30ed33fe5b91ce6a4'
  file: lib/layerzero-v2/packages/layerzero-v2/evm/oapp/contracts/oft/OFTAdapter.sol
  line: 82
  has: innerToken.safeTransferFrom(_from, address(this), amountSentLD);
  says: the balance is what users locked when sending out
  for:
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args:
  - '0xa55688c280e725704cfe8ea30ed33fe5b91ce6a4'
  - 30325
  is:
  - '0xc02ab410f0734efa3f14628780e6e695156024c2'
  - false
  says: the receive library for messages from endpoint 30325
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  data: '0x2b3197b9000000000000000000000000a55688c280e725704cfe8ea30ed33fe5b91ce6a4000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000076750000000000000000000000000000000000000000000000000000000000000002'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000124f800000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000'
  says: EndpointV2.getConfig shows endpoint 30325 needs 3 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args:
  - '0xa55688c280e725704cfe8ea30ed33fe5b91ce6a4'
  is: '0xd7e22951de7af453aac5400d6e072e3b63beb7e2'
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
sources:
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73
  date: 2026-12-13
  by: ai-assisted
  verdict: reported
reviews: []
related:
- dvn-06559ee3-dvn-ecdsa-signers
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
---

## What happens

This LayerZero WBTC OFT adapter holds 1.32 WBTC on Ethereum and releases it when a transfer from another chain is verified. Its endpoint 30325 pathway requires 3 DVNs, each checking ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0xa55688c280e725704cfe8ea30ed33fe5b91ce6a4#readContract) holds 1.32 WBTC.
- [EndpointV2](https://etherscan.io/address/0x1a44076050125825900e736c501f859c50fe728c#readContract) `getConfig` requires 3 DVNs for messages from endpoint 30325.

## Reviewer notes

### Mechanism

An OFT adapter locks on send and pays out of its balance in _credit, called from lzReceive once EndpointV2 delivers a packet that receive library 0xc02ab410 (not the default) has committed. For endpoint 30325 the library requires every required DVN (0x06559ee3, 0x38027580, 0x589dedbd). Each has a card showing an ECDSA signer quorum; forging enough of each one's keys verifies a packet that pays the escrow to the attacker. The endpoint delegate 0xd7e22951 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,590,000: 17,469 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0xd7e22951de7af453aac5400d6e072e3b63beb7e2
- Sourcify/Blockscout/Routescan for 0xa55688c280e725704cfe8ea30ed33fe5b91ce6a4: verified, name WBTCOFTAdapter
- value at block 26,590,000: 0.00 ETH + 1 priced token = $62,115
- Config read for endpoint 30325 only, the pathway with a peer set; other pathways are outside this claim.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment written for issue #2291; proposed MEDIUM.
