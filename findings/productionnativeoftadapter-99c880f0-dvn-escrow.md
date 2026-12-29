---
id: productionnativeoftadapter-99c880f0-dvn-escrow
format: 2
title: "Native ETH adapter releases its escrow on forgeable DVN signatures"
status: confirmed
severity: "MEDIUM"
justification: "Forged DVN signatures release the escrow; the delegate can switch DVNs once post-quantum ones exist."
category: "quantum-exposure"
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26734000
contract:
  address: "0x99c880f03055351a17bda275e7c165fdeff89fa5"
  name: "ProductionNativeOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x99c880f03055351a17bda275e7c165fdeff89fa5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8893335cb1d4638020c66a88c08726373f119169"
value:
  usd: 20728
  whose: "users"
  basis: held
activity:
  txs_90d:
  last:
impact: "funds-loss"
action: "Move the receive config to DVNs that verify post-quantum signatures, once such DVNs exist."
evidence_level: "onchain"
checks:
- id: adapter
  call: "0x99c880f03055351a17bda275e7c165fdeff89fa5"
  fn: token()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: 'a native adapter: it holds ETH, not a token'
  for:
  - what
  - evidence-1
- id: peer
  call: "0x99c880f03055351a17bda275e7c165fdeff89fa5"
  fn: peers(uint32)(bytes32)
  args:
  - 30465
  is: "0x000000000000000000000000f0cf5b49e8cd02573ec2f76ab3b357a7eab7be3d"
  says: the read inbound pathway has a configured peer
  for:
  - what
  - notes
- id: held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0x99c880f03055351a17bda275e7c165fdeff89fa5"
  is: "13102799000000000000"
  says: the contract holds 13.10 ETH
  for:
  - evidence-1
  - whose
- id: credit
  source: "0x99c880f03055351a17bda275e7c165fdeff89fa5"
  file: '@layerzerolabs/oft-evm/contracts/NativeOFTAdapter.sol'
  line: 112
  has: '(bool success, bytes memory data) = payable(_to).call{value: _amountLD}("");'
  says: a verified inbound message pays out of the contract's own balance
  for:
  - what
  - notes
- id: debit
  source: "0x99c880f03055351a17bda275e7c165fdeff89fa5"
  file: '@layerzerolabs/oft-evm/contracts/NativeOFTAdapter.sol'
  line: 72
  has: uint256 requiredMsgValue = _fee.nativeFee + _removeDust(_sendParam.amountLD);
  says: the ETH held is what users sent in with each outbound transfer
  for:
  - whose
- id: receive-lib
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args:
  - "0x99c880f03055351a17bda275e7c165fdeff89fa5"
  - 30465
  is:
  - "0xc02ab410f0734efa3f14628780e6e695156024c2"
  - false
  says: the receive library for messages from endpoint 30465
  for:
  - evidence-2
  - notes
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: delegates(address)(address)
  args:
  - "0x99c880f03055351a17bda275e7c165fdeff89fa5"
  is: "0x8893335cb1d4638020c66a88c08726373f119169"
  says: the endpoint delegate that can change the DVN config
  for:
  - justification
  - action
- id: receive-source
  source: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  file: contracts/uln/ReceiveUlnBase.sol
  line: 110
  has: uint8 threshold = _config.optionalDVNThreshold;
  says: Verification requires every required DVN and the configured optional threshold.
  for:
  - what
  - evidence-2
  - notes
- id: delegate-source
  source: "0x1a44076050125825900e736c501f859c50fe728c"
  file: contracts/EndpointV2.sol
  line: 356
  has: if (msg.sender != _oapp && msg.sender != delegates[_oapp]) revert Errors.LZ_Unauthorized();
  says: The OApp or its delegate can authorize configuration changes.
  for:
  - action
  - justification
  - notes
- id: peer-guard
  source: "0x99c880f03055351a17bda275e7c165fdeff89fa5"
  file: '@layerzerolabs/oapp-evm/contracts/oapp/OAppReceiver.sol'
  line: 106
  has: if (_getPeerOrRevert(_origin.srcEid) != _origin.sender) revert OnlyPeer(_origin.srcEid, _origin.sender);
  says: lzReceive accepts only the endpoint and the configured peer
  for:
  - what
  - notes
- id: credit-call
  source: "0x99c880f03055351a17bda275e7c165fdeff89fa5"
  file: '@layerzerolabs/oft-evm/contracts/OFTCore.sol'
  line: 277
  has: uint256 amountReceivedLD = _credit(toAddress, _toLD(_message.amountSD()), _origin.srcEid);
  says: _lzReceive pays the message's amount with no pause or rate limit
  for:
  - what
  - notes
- id: no-timeout-lib
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: receiveLibraryTimeout(address,uint32)(address,uint256)
  args:
  - "0x99c880f03055351a17bda275e7c165fdeff89fa5"
  - 30465
  is:
  - "0x0000000000000000000000000000000000000000"
  - 0
  says: no older receive library is still accepted in a grace period
  for:
  - notes
- id: uln-config
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  fn: getUlnConfig(address,uint32)((uint64,uint8,uint8,uint8,address[],address[]))
  args:
  - "0x99c880f03055351a17bda275e7c165fdeff89fa5"
  - 30465
  is:
  - 5
  - 2
  - 2
  - 1
  - - "0x380275805876ff19055ea900cdb2b46a94ecf20d"
    - "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  - - "0x3a4636e9ab975d28d3af808b4e1c9fd936374e30"
    - "0x58249a2ec05c1978bf21df1f5ec1847e42455cf4"
  says: "5 confirmations, 2 required DVNs and 1 of 2 optional ones"
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: quorum-38027580
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: quorum()(uint64)
  is: 2
  says: this DVN needs 2 signer signatures
  for:
  - notes
- id: quorum-3a4636e9
  call: "0x3a4636e9ab975d28d3af808b4e1c9fd936374e30"
  fn: quorum()(uint64)
  is: 1
  says: this DVN needs 1 signer signature
  for:
  - notes
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: quorum()(uint64)
  is: 2
  says: this DVN needs 2 signer signatures
  for:
  - notes
- id: releases
  logs: "0x99c880f03055351a17bda275e7c165fdeff89fa5"
  topic: "0xefed6d3500546b29533b128a29e3a94d70788727f0507505ac12eaf2e578fd9c"
  from: 26657469
  to: 26657469
  count: 1
  says: an OFTReceived payout in block 26,657,469
  for:
  - what
  - evidence-3
- id: owner
  call: "0x99c880f03055351a17bda275e7c165fdeff89fa5"
  fn: owner()(address)
  is: "0x8893335cb1d4638020c66a88c08726373f119169"
  says: the owner, which can set peers and the delegate, is the same Safe
  for:
  - admin
  - action
  - notes
- id: ecdsa-38027580
  source: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: The configured DVN recovers its signer quorum with ECDSA.
  for:
  - what
  - justification
  - notes
- id: ecdsa-3a4636e9
  source: "0x3a4636e9ab975d28d3af808b4e1c9fd936374e30"
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: The configured DVN recovers its signer quorum with ECDSA.
  for:
  - what
  - justification
  - notes
- id: ecdsa-589dedbd
  source: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: The configured DVN recovers its signer quorum with ECDSA.
  for:
  - what
  - justification
  - notes
- id: quorum-58249a2e
  call: "0x58249a2ec05c1978bf21df1f5ec1847e42455cf4"
  fn: quorum()(uint64)
  is: 1
  says: this DVN needs 1 signer signature
  for:
  - notes
- id: ecdsa-58249a2e
  source: "0x58249a2ec05c1978bf21df1f5ec1847e42455cf4"
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: (address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);
  says: The configured DVN recovers its signer quorum with ECDSA.
  for:
  - what
  - justification
  - notes
- id: peer-set-1
  logs: "0x99c880f03055351a17bda275e7c165fdeff89fa5"
  topic: "0x238399d427b947898edb290f5ff0f9109849b1c3ba196a42e35f00c50a54b98b"
  from: 26048282
  to: 26048282
  count: 1
  has: "0000000000000000000000000000000000000000000000000000000000007701"
  says: the first PeerSet, for endpoint 30465
  for:
  - what
  - notes
- id: peer-set-2
  logs: "0x99c880f03055351a17bda275e7c165fdeff89fa5"
  topic: "0x238399d427b947898edb290f5ff0f9109849b1c3ba196a42e35f00c50a54b98b"
  from: 26092822
  to: 26092822
  count: 1
  has: "0000000000000000000000000000000000000000000000000000000000007701"
  says: the second and last PeerSet, for the same endpoint
  for:
  - what
  - notes
- id: nonce-in
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: lazyInboundNonce(address,uint32,bytes32)(uint64)
  args:
  - "0x99c880f03055351a17bda275e7c165fdeff89fa5"
  - 30465
  - "0x000000000000000000000000f0cf5b49e8cd02573ec2f76ab3b357a7eab7be3d"
  is: 4
  says: four messages were delivered from that peer
  for:
  - what
  - evidence-3
  - notes
- id: owner-safe
  call: "0x8893335cb1d4638020c66a88c08726373f119169"
  fn: getThreshold()(uint256)
  is: 2
  says: the owner and delegate is a Safe that needs 2 signatures
  for:
  - justification
  - notes
- id: owner-safe-owners
  call: "0x8893335cb1d4638020c66a88c08726373f119169"
  fn: getOwners()(address[])
  is:
  - "0x59dc82a7ee06d825035d444a9064e8307fa7977a"
  - "0xd3fa4fce22934807cf2fb194284b175bb3b7026e"
  - "0x592ca55189e4a2e082d58d9a088ba2044412719f"
  says: of 3 owners
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2 required DVNs plus 1 of 2 optional (quorum 1 each) = 5 keys; owner and delegate are one Safe (2 of 3) that sets the config, no PQ DVN yet: MEDIUM. Users' locked ETH (13.10), live payouts."
  claims: "17b2a8a1fb8a0d1f772f10d973a3d8e55e079e4a92942417eab0c863233ad67d"
related:
- productionoftadapter-2e20d21c-dvn-escrow
- dvn-38027580-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-3a4636e9-dvn-ecdsa-signers
- dvn-58249a2e-dvn-ecdsa-signers
---

## What happens

This LayerZero adapter holds 13.10 ETH that users locked and pays it out when a transfer from its one peer chain is verified. That path is live, with no pause or limit. It needs 2 DVNs plus 1 of 2 optional ones, each a group of ECDSA signer keys a quantum computer could forge to release the ETH.

## Evidence

- The [adapter](https://etherscan.io/address/0x99c880f03055351a17bda275e7c165fdeff89fa5#readContract) holds native ETH, not a token: 13.10 ETH.
- [ReceiveUln302](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) `getUlnConfig` requires 2 DVNs plus 1 of 2 optional ones for messages from endpoint 30465.
- [The last payout](https://etherscan.io/tx/0xc1ffb35dfa6e6c141d9f47e0d16d03e83ef407eeeb99830164a8fe13cd326eb4), one of four, was in block 26,657,469.

## Reviewer notes

### Mechanism

A native OFT adapter: send() takes the user's ETH as msg.value (NativeOFTAdapter line 72), and lzReceive, callable only by EndpointV2 for a packet from the configured peer (OAppReceiver line 106), calls _credit (OFTCore line 277), which sends the amount out of the contract's balance (NativeOFTAdapter line 112). No pause or rate limit sits on this path. EndpointV2 delivers a packet once receive library 0xc02ab410 (ReceiveUln302, set for this app; no grace-period library) has committed it, which needs every required DVN and the optional threshold (ReceiveUlnBase line 110). For endpoint 30465, the only one ever given a peer, the config is 5 confirmations, 2 required DVNs (0x38027580 quorum 2, 0x589dedbd quorum 2) and 1 of 2 optional ones (0x3a4636e9 quorum 1, 0x58249a2e quorum 1). Each has a card showing an ECDSA signer quorum. Forging 5 signer keys verifies a packet that pays the ETH to the attacker.

Who can change it: the owner (setPeer, setDelegate) and the endpoint delegate (setConfig, setReceiveLibrary) are both Safe 0x8893335c, 2 of 3 owners, which also owns the DAI adapter 0x2e20d21c; the adapter cannot be upgraded. The fix is a setting once post-quantum DVNs exist, and their operators must ship them first: several parties, MEDIUM.

### Checks

- eth_getCode at block 26,734,000: 10,832 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,734,000: 0x8893335cb1d4638020c66a88c08726373f119169
- Etherscan for 0x99c880f03055351a17bda275e7c165fdeff89fa5: verified, name ProductionNativeOFTAdapter
- value at block 26,734,000: 13.10 ETH + 0 priced tokens = $20,728
- Peers: Xatu's logs hold two PeerSet events since deployment (block 26,048,159), both for endpoint 30465.
- Payouts: four OFTReceived events, in blocks 26,303,854, 26,398,892, 26,460,945 and 26,657,469; lazyInboundNonce is 4.
- The balance is counted by ETH only; the adapter pays out nothing else.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26734000.
- 2026-12-29: filed for #6288: skylenet found the adapter, open for a filer. Its source is verified.
