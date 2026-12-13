---
id: productionoftadapter-2e20d21c-dvn-escrow
format: 2
title: DAI lockbox adapter releases its escrow on forgeable DVN signatures
status: confirmed
severity: MEDIUM
justification: Forged DVN signatures release the escrow; the delegate can switch DVNs once post-quantum ones exist.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x2e20d21cd928d662ae52ef86690043f93f14faf0'
  name: ProductionOFTAdapter
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x2e20d21cd928d662ae52ef86690043f93f14faf0#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x8893335cb1d4638020c66a88c08726373f119169'
value:
  usd: 138228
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
  call: '0x2e20d21cd928d662ae52ef86690043f93f14faf0'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0x2e20d21cd928d662ae52ef86690043f93f14faf0'
  fn: token()(address)
  is: '0x6b175474e89094c44da98b954eedeac495271d0f'
  says: the adapter's token is DAI
  for:
  - what
  - evidence-1
- id: peer
  call: '0x2e20d21cd928d662ae52ef86690043f93f14faf0'
  fn: peers(uint32)(bytes32)
  args:
  - 30465
  is: '0x0000000000000000000000009ab7638f85ecfb449cef84d11e2da69694b3b792'
  says: the read inbound pathway has a configured peer
  for:
  - what
  - notes
- id: peer-set-logs
  logs: '0x2e20d21cd928d662ae52ef86690043f93f14faf0'
  topic: '0x238399d427b947898edb290f5ff0f9109849b1c3ba196a42e35f00c50a54b98b'
  from: 26026925
  count: 2
  says: two PeerSet events since deployment, both for endpoint 30465
  for:
  - notes
- id: owner
  call: '0x2e20d21cd928d662ae52ef86690043f93f14faf0'
  fn: owner()(address)
  is: '0x8893335cb1d4638020c66a88c08726373f119169'
  says: the adapter's owner is the same address as its endpoint delegate
  for:
  - justification
  - notes
- id: owner-safe
  call: '0x8893335cb1d4638020c66a88c08726373f119169'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner and delegate is a Safe needing 2 signatures
  for:
  - notes
- id: held
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2e20d21cd928d662ae52ef86690043f93f14faf0'
  is: 138307673673000000000000
  says: the adapter holds 138,308 DAI
  for:
  - evidence-1
  - whose
- id: credit
  source: '0x2e20d21cd928d662ae52ef86690043f93f14faf0'
  file: '@layerzerolabs/oft-evm/contracts/OFTAdapter.sol'
  line: 102
  has: innerToken.safeTransfer(_to, _amountLD);
  says: a verified inbound message pays out of the contract's own balance
  for:
  - what
  - notes
- id: debit
  source: '0x2e20d21cd928d662ae52ef86690043f93f14faf0'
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
  - '0x2e20d21cd928d662ae52ef86690043f93f14faf0'
  - 30465
  is:
  - '0xc02ab410f0734efa3f14628780e6e695156024c2'
  - false
  says: the receive library for messages from endpoint 30465
  for:
  - evidence-2
  - notes
- id: dvns
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  data: '0x2b3197b90000000000000000000000002e20d21cd928d662ae52ef86690043f93f14faf0000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000077010000000000000000000000000000000000000000000000000000000000000002'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b00000000000000000000000000000000000000000000000000000000000000020000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e3000000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4'
  says: EndpointV2.getConfig shows endpoint 30465 needs 2 required DVNs and 1 of 2 optional
  for:
  - what
  - evidence-2
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args:
  - '0x2e20d21cd928d662ae52ef86690043f93f14faf0'
  is: '0x8893335cb1d4638020c66a88c08726373f119169'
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
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Peer, receive lib 0xc02ab410, ULN config (2 required + 1 of 2 optional DVNs, each ECDSA quorum), delegate/owner Safe and DAI balance re-read at the block; release via _credit is live"
  claims: "f9ab07e7d005765b7502aa3e620744f3faac9b07a9ae8049713f442d1d9e250e"
related:
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-3a4636e9-dvn-ecdsa-signers
- dvn-58249a2e-dvn-ecdsa-signers
---

## What happens

This LayerZero DAI OFT adapter holds 138,308 DAI on Ethereum and releases it when a transfer from another chain is verified. Its endpoint 30465 pathway requires 2 DVNs plus 1 of 2 optional ones, each checking ECDSA signer keys, which a quantum computer could forge to release the escrow.

## Evidence

- The [adapter](https://etherscan.io/address/0x2e20d21cd928d662ae52ef86690043f93f14faf0#readContract) holds 138,308 DAI.
- [EndpointV2](https://etherscan.io/address/0x1a44076050125825900e736c501f859c50fe728c#readContract) `getConfig` requires 2 DVNs plus 1 of 2 optional ones for messages from endpoint 30465.

## Reviewer notes

### Mechanism

An OFT adapter locks on send and pays out of its balance in _credit, called from lzReceive once EndpointV2 delivers a packet that receive library 0xc02ab410 (not the default) has committed. For endpoint 30465 the library requires every required DVN (0x38027580, 0x589dedbd) and 1 of the optional (0x3a4636e9, 0x58249a2e). Each has a card showing an ECDSA signer quorum; forging enough of each one's keys verifies a packet that pays the escrow to the attacker. The endpoint delegate 0x8893335c can set other DVNs (EndpointV2.setConfig), so the fix is a setting once post-quantum DVNs exist; it needs those DVNs' operators to ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,590,000: 11,152 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0x8893335cb1d4638020c66a88c08726373f119169
- Sourcify/Blockscout/Routescan for 0x2e20d21cd928d662ae52ef86690043f93f14faf0: verified, name ProductionOFTAdapter
- value at block 26,590,000: 0.00 ETH + 1 priced token = $138,228
- Config read for endpoint 30465 only, the pathway with a peer set; other pathways are outside this claim.
- PeerSet logs from deployment (block 26,026,925) to 26,590,000: two, both for endpoint 30465 (first to the adapter itself, then to 0x9ab7638f), so it is the only inbound pathway.
- ULN config for 30465 (getUlnConfig on 0xc02ab410): 5 confirmations, 2 required, 2 optional, threshold 1; all four DVNs have code; receiveLibraryTimeout unset.
- Verified source is a bare OFTAdapter subclass: no pause, rate limit or inbound inspector on the release.
- Owner and delegate 0x8893335c is a Safe 1.4.1, 2 of 3 owners: one known operator; MEDIUM holds because the fix waits on post-quantum DVNs from other operators.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment written for issue #2291; proposed MEDIUM.
- 2026-12-13: read again for #2331 by another participant: peers, receive library, ULN config, delegate, owner Safe and holdings re-read at the block; MEDIUM kept.
