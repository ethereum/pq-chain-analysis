---
id: wethproxyoft-69592103-dvn-escrow
format: 2
title: WETH adapter releases its escrow on forgeable DVN signatures
status: candidate
severity: MEDIUM
justification: Forged verifier signatures release what it holds; its owner can switch verifiers once post-quantum ones exist.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x695921034f0387eac4e11620ee91b1b15a6a09fe'
  name: WETHProxyOFT
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x695921034f0387eac4e11620ee91b1b15a6a09fe#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x246f3777b04411bbe71779e7d7ebf7d6b56b7cfb'
value:
  usd: 24018
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Move the app to LayerZero verifiers that check post-quantum signatures, once such verifiers exist.
evidence_level: onchain
checks:
- id: receive-lib
  call: '0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'
  fn: getReceiveLibraryAddress(address)(address)
  args:
  - '0x695921034f0387eac4e11620ee91b1b15a6a09fe'
  is: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  says: the endpoint takes this app's messages from ReceiveUln301
  for:
  - what
  - notes
- id: held-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x695921034f0387eac4e11620ee91b1b15a6a09fe'
  is: 15326976706524879933
  says: the contract holds 15.33 WETH
  for:
  - evidence-1
  - whose
- id: dvns
  call: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  data: '0x43ea4fa9000000000000000000000000695921034f0387eac4e11620ee91b1b15a6a09fe0000000000000000000000000000000000000000000000000000000000000070'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000'
  says: 'getUlnConfig for chain 112: 3 required DVNs'
  for:
  - what
  - evidence-2
  - justification
- id: commit
  source: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  file: contracts/uln/uln301/ReceiveUln301.sol
  line: 58
  has: _verifyAndReclaimStorage(config, keccak256(header), _packet.payloadHash());
  says: ReceiveUln301 commits a packet only once its DVN config is met
  for:
  - what
  - notes
- id: threshold
  source: '0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'
  file: contracts/uln/ReceiveUlnBase.sol
  line: 110
  has: uint8 threshold = _config.optionalDVNThreshold;
  says: verification needs every required DVN and the optional threshold
  for:
  - what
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
- id: peer
  call: '0x695921034f0387eac4e11620ee91b1b15a6a09fe'
  fn: trustedRemoteLookup(uint16)(bytes)
  args:
  - 112
  is: '0x695921034f0387eac4e11620ee91b1b15a6a09fe695921034f0387eac4e11620ee91b1b15a6a09fe'
  says: the app trusts a sender on chain 112, so the pathway is live
  for:
  - what
  - notes
- id: credit
  source: '0x695921034f0387eac4e11620ee91b1b15a6a09fe'
  file: '@layerzerolabs/solidity-examples/contracts/token/oft/extension/ProxyOFT.sol'
  line: 36
  has: innerToken.safeTransfer(_toAddress, _amount);
  says: a delivered message pays out of the contract's own balance
  for:
  - what
  - evidence-2
  - notes
- id: deposit
  source: '0x695921034f0387eac4e11620ee91b1b15a6a09fe'
  file: '@layerzerolabs/solidity-examples/contracts/token/oft/extension/ProxyOFT.sol'
  line: 30
  has: innerToken.safeTransferFrom(_from, address(this), _amount);
  says: the balance comes from users locking funds to send them out
  for:
  - whose
- id: endpoint-gate
  source: '0x695921034f0387eac4e11620ee91b1b15a6a09fe'
  file: '@layerzerolabs/solidity-examples/contracts/lzApp/LzApp.sol'
  line: 33
  has: require(_msgSender() == address(lzEndpoint)
  says: lzReceive accepts only the endpoint
  for:
  - what
- id: owner
  call: '0x695921034f0387eac4e11620ee91b1b15a6a09fe'
  fn: owner()(address)
  is: '0x246f3777b04411bbe71779e7d7ebf7d6b56b7cfb'
  says: the owner, who sets the app's LayerZero config
  for:
  - justification
  - action
- id: set-config
  source: '0x695921034f0387eac4e11620ee91b1b15a6a09fe'
  file: '@layerzerolabs/solidity-examples/contracts/lzApp/LzApp.sol'
  line: 71
  has: function setConfig(
  says: setConfig is owner-only (LzApp)
  for:
  - justification
  - action
sources:
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73
  date: 2026-12-13
  by: ai-assisted
  verdict: reported
reviews: []
related:
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
---

## What happens

This LayerZero v1 OFT adapter holds 15.33 WETH on Ethereum and releases it when a transfer from chain 112 is delivered. Delivery requires 3 DVNs, each checking ECDSA signer keys, which a quantum computer could forge to release the funds.

## Evidence

- The [contract](https://etherscan.io/address/0x695921034f0387eac4e11620ee91b1b15a6a09fe#readContract) holds 15.33 WETH.
- [ReceiveUln301](https://etherscan.io/address/0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc#readContract) `getUlnConfig` requires 3 DVNs for chain 112.

## Reviewer notes

### Mechanism

lzReceive accepts only the endpoint and the trusted sender for chain 112. A message is delivered when ReceiveUln301 0x245b6e8f has committed it, which needs every required DVN (0x38027580, 0x589dedbd, 0xa59ba433); each DVN has a card showing an ECDSA signer quorum. The release pays from the contract's balance (the credit line). The owner 0x246f3777 can move the app to other verifiers (setConfig); the fix needs post-quantum verifiers to exist first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,590,000: 12,357 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0x246f3777b04411bbe71779e7d7ebf7d6b56b7cfb
- Sourcify/Blockscout/Routescan for 0x695921034f0387eac4e11620ee91b1b15a6a09fe: verified, name WETHProxyOFT
- value at block 26,590,000: 0.00 ETH + 2 priced tokens = $24,018
- Config read for chain 112 only, the pathway with a trusted sender; other pathways are outside this claim.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment written for issue #2333; proposed MEDIUM.
