---
id: l1messagehandler-28219f03-rotate-signer-before-migrating
format: 2
title: Othentic L1MessageHandler payouts stop if LayerZero's DVN signers take real code
status: candidate
severity: INFORMATIONAL
justification: Relayers submit DVN signatures; DVN signers with code cannot vouch, and the delegate can set a new DVN config.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-21
block: 26680000
contract:
  address: "0x28219f038f6d5436d34453318f2c2e52ccb0795d"
  name: "L1MessageHandler"
  project: othentic
  label:
  code: verified
  code_url: https://etherscan.io/address/0x28219f038f6d5436d34453318f2c2e52ccb0795d#code
  proxy_of: "0x2c28ec78e4df47aeb9cca712f9e302fcf62326e7"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x74d9fb2b522cf886872ac333480dc4779a4bb214"
value:
  usd: 435
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Have the delegate set a new LayerZero DVN config before any DVN signer account takes real code.
evidence_level: source
sources:
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
checks:
- id: project
  source: "0x2c28ec78e4df47aeb9cca712f9e302fcf62326e7"
  file: lib/contracts/src/NetworkManagement/Common/MessageHandler.sol
  line: 27
  has: "@author Othentic Labs LTD."
  says: the verified source names Othentic Labs as the author
  for: [project]
- id: lzreceive
  source: "0x2c28ec78e4df47aeb9cca712f9e302fcf62326e7"
  file: lib/contracts/src/NetworkManagement/L1/L1MessageHandler.sol
  line: 106
  has: "function _lzReceive("
  says: the handler processes messages that arrive through LayerZero
  for: [what, evidence-1]
- id: batch
  source: "0x2c28ec78e4df47aeb9cca712f9e302fcf62326e7"
  file: lib/contracts/src/NetworkManagement/L1/L1MessageHandler.sol
  line: 123
  has: "function _handleBatchPaymentRequestMessage(bytes memory _message, uint32 _remoteId) internal {"
  says: a batch payment request from L2 is handled here
  for: [what, evidence-1]
- id: withdraw
  source: "0x2c28ec78e4df47aeb9cca712f9e302fcf62326e7"
  file: lib/contracts/src/NetworkManagement/L1/L1MessageHandler.sol
  line: 129
  has: "(bool _success,) = address(_getL1MessageHandlerStorage().avsGovernance).call("
  says: the handler calls the AVS governance contract to pay
  for: [what, evidence-1]
- id: withdrawcall
  source: "0x2c28ec78e4df47aeb9cca712f9e302fcf62326e7"
  file: lib/contracts/src/NetworkManagement/L1/L1MessageHandler.sol
  line: 130
  has: "abi.encodeCall(IAvsGovernanceExtension.withdrawBatchRewards, (_operators, _lastPayedTask, _remoteId))"
  says: it withdraws the rewards of the operators the message names
  for: [what, evidence-1]
- id: eigen
  source: "0x2c28ec78e4df47aeb9cca712f9e302fcf62326e7"
  file: lib/contracts/src/NetworkManagement/L1/L1MessageHandler.sol
  line: 135
  has: "function _handleEigenRewardsRequestMessage(bytes memory _message, uint32 _remoteId) internal {"
  says: an EigenLayer rewards request from L2 is handled here
  for: [what]
- id: rewards
  source: "0x2c28ec78e4df47aeb9cca712f9e302fcf62326e7"
  file: lib/contracts/src/NetworkManagement/L1/L1MessageHandler.sol
  line: 141
  has: "_getL1MessageHandlerStorage().avsGovernance.createOperatorDirectedAVSRewardsSubmission("
  says: it submits an operator-directed rewards submission for the operators the message names
  for: [what]
- id: endpoint
  call: "0x28219f038f6d5436d34453318f2c2e52ccb0795d"
  fn: endpoint()(address)
  is: "0x1a44076050125825900e736c501f859c50fe728c"
  says: the handler reads LayerZero's endpoint as its verifier
  for: [what, evidence-2]
- id: eids
  call: "0x28219f038f6d5436d34453318f2c2e52ccb0795d"
  fn: getLzEids()(uint32[])
  is: [30184]
  says: the only supported source chain is Base
  for: [what]
- id: peer
  call: "0x28219f038f6d5436d34453318f2c2e52ccb0795d"
  fn: peers(uint32)(bytes32)
  args: [30184]
  is: "0x00000000000000000000000034ac93cf871841e64e22ddc2499c68e238b59916"
  says: the Base peer is 0x34ac93cf
  for: [what, evidence-1]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: delegates(address)(address)
  args: ["0x28219f038f6d5436d34453318f2c2e52ccb0795d"]
  is: "0xe77aeb1fc3573d8e6ffafa3baa06df606f5c0c7f"
  says: the handler's endpoint delegate is 0xe77aeb1f
  for: [action, evidence-3]
- id: setdelegate
  source: "0x2c28ec78e4df47aeb9cca712f9e302fcf62326e7"
  file: lib/contracts/src/lz/v2/oapp/OAppCore.sol
  line: 65
  has: "function setDelegate(address _delegate) external onlyRole(RolesLibrary.LZ_DELEGATE_ROLE) {"
  says: the LZ delegate role sets the endpoint delegate
  for: [action, evidence-3]
- id: delegaterole
  source: "0x2c28ec78e4df47aeb9cca712f9e302fcf62326e7"
  file: lib/contracts/src/NetworkManagement/Common/MessageHandler.sol
  line: 55
  has: "_grantRole(RolesLibrary.LZ_DELEGATE_ROLE, _operationsMultisig);"
  says: the operations multisig holds the LZ delegate role
  for: [action, evidence-3]
- id: setconfig
  source: "0x1a44076050125825900e736c501f859c50fe728c"
  file: contracts/MessageLibManager.sol
  line: 307
  has: "function setConfig(address _oapp, address _lib, SetConfigParam[] calldata _params) external onlyRegistered(_lib) {"
  says: the delegate sets the OApp's receive config through the endpoint
  for: [action, evidence-3]
- id: auth
  source: "0x1a44076050125825900e736c501f859c50fe728c"
  file: contracts/EndpointV2.sol
  line: 356
  has: "if (msg.sender != _oapp && msg.sender != delegates[_oapp]) revert Errors.LZ_Unauthorized();"
  says: the endpoint accepts config calls from the OApp or its delegate
  for: [action, evidence-3]
- id: recvlib
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ["0x28219f038f6d5436d34453318f2c2e52ccb0795d", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: the receive library for Base is ReceiveUln302
  for: [what, evidence-2]
- id: uln
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  fn: getUlnConfig(address,uint32)((uint64,uint8,uint8,uint8,address[],address[]))
  args: ["0x28219f038f6d5436d34453318f2c2e52ccb0795d", 30184]
  is: [10, 4, 0, 0, ["0x380275805876ff19055ea900cdb2b46a94ecf20d", "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd", "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"], []]
  says: Base messages need four required DVNs
  for: [what, evidence-2]
- id: checkverifiable
  source: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  file: contracts/uln/ReceiveUlnBase.sol
  line: 98
  has: "if (!_verified(_config.requiredDVNs[i], _headerHash, _payloadHash, _config.confirmations)) {"
  says: the receive library requires each required DVN's verification
  for: [what, evidence-2]
- id: dvnrecover
  source: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: the first required DVN recovers each signer with ECDSA
  for: [what, evidence-2, justification]
- id: ecdsa
  source: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  file: "@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  line: 139
  has: "address signer = ecrecover(hash, v, r, s);"
  says: ECDSA.tryRecover calls ecrecover
  for: [what, evidence-2, justification]
- id: dvn2
  source: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: the second required DVN also recovers its signers with ECDSA
  for: [what, notes]
- id: dvn3
  source: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: the third required DVN also recovers its signers with ECDSA
  for: [what, notes]
- id: dvn4
  source: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: the fourth required DVN also recovers its signers with ECDSA
  for: [what, notes]
- id: quorum1
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: quorum()(uint64)
  is: 2
  says: the first required DVN needs two of its two signers
  for: [what, notes]
- id: quorum2
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: quorum()(uint64)
  is: 2
  says: the second required DVN needs two of its three signers
  for: [what, notes]
- id: quorum3
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: quorum()(uint64)
  is: 1
  says: the third required DVN needs its one signer
  for: [what, notes]
- id: quorum4
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: quorum()(uint64)
  is: 1
  says: the fourth required DVN needs one of its two signers
  for: [what, notes]
- id: size1
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: signerSize()(uint64)
  is: 2
  says: the first required DVN has two signers
  for: [notes]
- id: size2
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: signerSize()(uint64)
  is: 3
  says: the second required DVN has three signers
  for: [notes]
- id: size3
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: signerSize()(uint64)
  is: 1
  says: the third required DVN has one signer
  for: [notes]
- id: size4
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: signerSize()(uint64)
  is: 2
  says: the fourth required DVN has two signers
  for: [notes]
- id: beacon
  call: "0x332ebf8083adacb699328c537eb30a45a2b714b2"
  fn: owner()(address)
  is: "0x74d9fb2b522cf886872ac333480dc4779a4bb214"
  says: the beacon owner can upgrade the implementation
  for: [admin, notes]
---

## What happens

Othentic's L1MessageHandler pays an AVS's operators on Ethereum when a LayerZero message from its Base peer requests a batch payment or rewards submission. Four required DVNs, recovered with ECDSA, verify it. If DVN signers' accounts take real code, payouts stop until the delegate sets a new config.

## Evidence

- [L1MessageHandler](https://etherscan.io/address/0x28219f038f6d5436d34453318f2c2e52ccb0795d#code) pays the operators a message names in `_handleBatchPaymentRequestMessage` and submits their rewards.
- [ReceiveUln302](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#code) requires each of four required DVNs' verifications; each DVN recovers its signers with ECDSA.
- The [endpoint](https://etherscan.io/address/0x1a44076050125825900e736c501f859c50fe728c#code) lets the handler's delegate set a new DVN config with `setConfig`.

## Reviewer notes

### Mechanism

`_lzReceive` (L1MessageHandler line 106) dispatches on the message signature. `BATCH_PAYMENT_SIG` goes to `_handleBatchPaymentRequestMessage` (line 123), which calls `avsGovernance.withdrawBatchRewards(operators, lastPayedTask, remoteId)` (lines 129-130) to pay the operators the message names; `EIGEN_REWARDS_SIG` goes to `_handleEigenRewardsRequestMessage` (line 135), which calls `avsGovernance.createOperatorDirectedAVSRewardsSubmission(...)` (line 141). The OApp's peer for Base (eid 30184) is 0x34ac93cf, the L2 message handler. The endpoint accepts a message only after the receive library checks each required DVN's verification (ReceiveUlnBase line 98): the config needs four required DVNs (0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433). Each DVN recovers its quorum of signers with `ECDSA.tryRecover` (MultiSig line 91 or 104) and requires the recovered signer in its committee. Under EIP-8151 a signer with real code recovers no address, so that DVN cannot verify until its committee or the OApp's DVN config is replaced; the batch payment requests and rewards submissions then fail, and operators are not paid until the config is replaced.

The OApp's delegate is 0xe77aeb1f (an EOA, nonce 37), which the endpoint lets call `setConfig` (EndpointV2 line 356, MessageLibManager line 307); the operations multisig and the factory hold LZ_DELEGATE_ROLE and can call `setDelegate` (OAppCore line 65; MessageHandler line 55); the beacon owner 0x74d9fb2b can upgrade the implementation. The contract holds the AVS's message-fee ETH (0.29 ETH, $435 at the block), which the AVS governance multisig can withdraw (MessageHandler line 60).

### Checks

- Read at block 26,680,000: beacon proxy 0x28219f03 (beacon 0x332ebf80, implementation 0x2c28ec78), beacon owner 0x74d9fb2b, endpoint 0x1a4407…, delegate 0xe77aeb1f, only Base supported (getLzEids [30184]), peer 0x34ac93cf, receive library 0xc02ab4… with four required DVNs and no optional DVN.
- Each required DVN recovers its signers with ECDSA.tryRecover; their quorums are 2 of 2, 2 of 3, 1 of 1 and 1 of 2 (`quorum1`-`quorum4`, `size1`-`size4`).
- The delegate can call `setConfig` directly; the operations multisig holds LZ_DELEGATE_ROLE and can set a new delegate.
- Value counts only ETH and priced tokens; the handler holds 0.29 ETH.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26680000.
