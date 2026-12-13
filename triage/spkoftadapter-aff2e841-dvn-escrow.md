---
id: spkoftadapter-aff2e841-dvn-escrow
format: 2
title: Token lockbox adapter releases its escrow on forgeable DVN signatures
status: candidate
severity: MEDIUM
justification: Forged DVN signatures release the escrow; the delegate can switch DVNs once post-quantum ones exist.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xaff2e841851700d1fc101995ee6b81ae21bb87d7'
  name: SPKOFTAdapter
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xaff2e841851700d1fc101995ee6b81ae21bb87d7#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x7a27a9f2a823190140cfb4027f4fbbfa438bac79'
value:
  usd: 0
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
  call: '0xaff2e841851700d1fc101995ee6b81ae21bb87d7'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xaff2e841851700d1fc101995ee6b81ae21bb87d7'
  fn: token()(address)
  is: '0xc20059e0317de91738d13af027dfc4a50781b066'
  says: the token the adapter holds
  for:
  - what
  - evidence-1
- id: peer
  call: '0xaff2e841851700d1fc101995ee6b81ae21bb87d7'
  fn: peers(uint32)(bytes32)
  args:
  - 30102
  is: '0x000000000000000000000000aff2e841851700d1fc101995ee6b81ae21bb87d7'
  says: the read inbound pathway has a configured peer
  for:
  - what
  - notes
- id: held
  call: '0xc20059e0317de91738d13af027dfc4a50781b066'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaff2e841851700d1fc101995ee6b81ae21bb87d7'
  is: 161839974603668326184124368
  says: the adapter holds 161,839,975 tokens
  for:
  - evidence-1
- id: credit
  source: '0xaff2e841851700d1fc101995ee6b81ae21bb87d7'
  file: '@layerzerolabs/oft-evm/contracts/OFTAdapter.sol'
  line: 102
  has: innerToken.safeTransfer(_to, _amountLD);
  says: a verified inbound message pays out of the contract's own balance
  for:
  - what
  - notes
- id: debit
  source: '0xaff2e841851700d1fc101995ee6b81ae21bb87d7'
  file: contracts/OFTFeeAdapter.sol
  line: 67
  has: innerToken.safeTransferFrom(_from, address(this), amountSentLD);
  says: the balance is what users locked when sending out
  for:
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args:
  - '0xaff2e841851700d1fc101995ee6b81ae21bb87d7'
  - 30102
  is:
  - '0xc02ab410f0734efa3f14628780e6e695156024c2'
  - false
  says: the receive library for messages from endpoint 30102
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  data: '0x2b3197b9000000000000000000000000aff2e841851700d1fc101995ee6b81ae21bb87d7000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: EndpointV2.getConfig shows endpoint 30102 needs 4 required DVNs
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args:
  - '0xaff2e841851700d1fc101995ee6b81ae21bb87d7'
  is: '0x7a27a9f2a823190140cfb4027f4fbbfa438bac79'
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
sources:
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73
  date: 2026-12-13
  by: ai-assisted
  verdict: reported
reviews: []
related:
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a4fe5a5b-dvn-ecdsa-signers
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero OFT adapter holds 161,839,975 tokens on Ethereum and releases it when a transfer from another chain is verified. Its endpoint 30102 pathway requires 4 DVNs, each checking ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0xaff2e841851700d1fc101995ee6b81ae21bb87d7#readContract) holds 161,839,975 tokens.
- [EndpointV2](https://etherscan.io/address/0x1a44076050125825900e736c501f859c50fe728c#readContract) `getConfig` requires 4 DVNs for messages from endpoint 30102.

## Reviewer notes

### Mechanism

An OFT adapter locks on send and pays out of its balance in _credit, called from lzReceive once EndpointV2 delivers a packet that receive library 0xc02ab410 (not the default) has committed. For endpoint 30102 the library requires every required DVN (0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433). Each has a card showing an ECDSA signer quorum; forging enough of each one's keys verifies a packet that pays the escrow to the attacker. The endpoint delegate 0x7a27a9f2 can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM. The adapter charges a fee on send only; _credit is the base OFTAdapter's, so the whole balance is releasable.

### Checks

- eth_getCode at block 26,590,000: 12,263 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0x7a27a9f2a823190140cfb4027f4fbbfa438bac79
- Sourcify/Blockscout/Routescan for 0xaff2e841851700d1fc101995ee6b81ae21bb87d7: verified, name SPKOFTAdapter
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Config read for endpoint 30102 only, the pathway with a peer set; other pathways are outside this claim.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment written for issue #2291; proposed MEDIUM.
