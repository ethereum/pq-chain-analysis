---
id: l1messagehandler-28219f03-rotate-signer-before-migrating
format: 2
title: Othentic L1MessageHandler payouts stop if LayerZero's DVN signers take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if DVN signers take real code; each DVN's admin sends their signatures; the delegate can replace DVNs.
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
impact: liveness
action: Have the endpoint delegate set new DVNs with setConfig if a DVN's signers take real code and do not vouch.
evidence_level: source
sources:
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "fixed: only each required DVN's admin sends the execute that checks its signers' signatures, so their operator can have them vouch in it; the handler's endpoint delegate also replaces the DVN set with setConfig, a direct call behind a plain caller check; the handler's ETH leaves by the AVS governance account's withdraw (#3442, #4535)."
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only each DVN's admin sends its signers' signatures; the delegate replaces DVNs by a direct call; nobody holds LZ_DELEGATE_ROLE; ETH leaves by withdraw. Checks re-ran ok."
  claims: "c29fd0c30ebead1085439ca4986063c6f231987a1a1ff1aeed7c7e41acc45c50"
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
- id: dvn-config-delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: setConfig(address,address,(uint32,uint32,bytes)[])()
  args: ["0x28219f038f6d5436d34453318f2c2e52ccb0795d", "0xc02ab410f0734efa3f14628780e6e695156024c2", []]
  from: "0xe77aeb1fc3573d8e6ffafa3baa06df606f5c0c7f"
  is: "0x"
  says: the endpoint lets the delegate configure the handler, with no signature
  for: [action, evidence-3, justification, what]
- id: dvn-config-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: setConfig(address,address,(uint32,uint32,bytes)[])()
  args: ["0x28219f038f6d5436d34453318f2c2e52ccb0795d", "0xc02ab410f0734efa3f14628780e6e695156024c2", []]
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "0xc4c52593"
  says: another account cannot configure it (LZ_Unauthorized)
  for: [evidence-3, notes]
- id: delegate-live
  nonce: "0xe77aeb1fc3573d8e6ffafa3baa06df606f5c0c7f"
  min: 37
  says: the delegate has sent transactions
  for: [action, notes]
- id: role-id
  source: "0x2c28ec78e4df47aeb9cca712f9e302fcf62326e7"
  file: lib/contracts/src/NetworkManagement/Common/RolesLibrary.sol
  line: 23
  has: 'bytes4 internal constant LZ_DELEGATE_ROLE = bytes4(keccak256("LZ_DELEGATE_ROLE"));'
  says: the role that may change the delegate is 0x1caf4fcf
  for: [notes]
- id: role-admin
  call: "0x28219f038f6d5436d34453318f2c2e52ccb0795d"
  fn: getRoleAdmin(bytes32)(bytes32)
  args: ["0x1caf4fcf00000000000000000000000000000000000000000000000000000000"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: only the default admin role could grant that role
  for: [notes]
- id: role-ops
  call: "0x28219f038f6d5436d34453318f2c2e52ccb0795d"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x1caf4fcf00000000000000000000000000000000000000000000000000000000", "0x74d9fb2b522cf886872ac333480dc4779a4bb214"]
  is: false
  says: the operations multisig does not hold it
  for: [notes]
- id: role-factory
  call: "0x28219f038f6d5436d34453318f2c2e52ccb0795d"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x1caf4fcf00000000000000000000000000000000000000000000000000000000", "0x64ea2f2dee9eed5439468e92cf8af8cd9ea0a994"]
  is: false
  says: the factory does not hold it
  for: [notes]
- id: grants-init
  logs: "0x28219f038f6d5436d34453318f2c2e52ccb0795d"
  topic: "0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d"
  from: 21129889
  to: 21129889
  count: 7
  says: the handler granted seven roles when it was created
  for: [notes]
- id: grants-init-delegate
  logs: "0x28219f038f6d5436d34453318f2c2e52ccb0795d"
  topic: "0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d"
  from: 21129889
  to: 21129889
  topics: ["0x1caf4fcf00000000000000000000000000000000000000000000000000000000"]
  count: 0
  says: the role that may change the delegate was not among them
  for: [notes]
- id: grants-init-admin
  logs: "0x28219f038f6d5436d34453318f2c2e52ccb0795d"
  topic: "0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d"
  from: 21129889
  to: 21129889
  topics: ["0x0000000000000000000000000000000000000000000000000000000000000000"]
  count: 0
  says: nor was the default admin role
  for: [notes]
- id: grant-later
  logs: "0x28219f038f6d5436d34453318f2c2e52ccb0795d"
  topic: "0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d"
  from: 21901995
  to: 21901995
  topics: ["0xf168802600000000000000000000000000000000000000000000000000000000", "0x000000000000000000000000c70bab353e53a7d8b178b3b846926cc70bc3fa3d"]
  count: 1
  says: the one later grant gave the AVS governance role to 0xc70bab35
  for: [notes]
- id: fee-withdraw
  source: "0x2c28ec78e4df47aeb9cca712f9e302fcf62326e7"
  file: lib/contracts/src/NetworkManagement/Common/MessageHandler.sol
  lines: [60, 63]
  has: "function withdraw() external onlyRole(RolesLibrary.AVS_GOVERNANCE_MULTISIG) {"
  says: the AVS governance account withdraws the handler's ETH with no message
  for: [whose, notes]
- id: fee-withdraw-ok
  call: "0x28219f038f6d5436d34453318f2c2e52ccb0795d"
  fn: withdraw()()
  from: "0xc70bab353e53a7d8b178b3b846926cc70bc3fa3d"
  is: "0x"
  says: that withdrawal succeeds at the block, so the ETH does not lock
  for: [whose, notes]
- id: dvnexec1
  source: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  file: contracts/uln/dvn/DVN.sol
  line: 171
  has: "function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {"
  says: only required DVN 1's admin submits its signers' signatures
  for: [what, evidence-2, justification, notes]
- id: dvnadmin1
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775", "0xb8ff877ed78ba520ece21b1de7843a8a57ca47cb"]
  is: true
  says: 0xb8ff877e, which sends these verifications, is an admin of required DVN 1
  for: [notes]
- id: dvnexec2
  source: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  file: contracts/uln/dvn/DVN.sol
  line: 171
  has: "function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {"
  says: only required DVN 2's admin submits its signers' signatures
  for: [what, evidence-2, justification, notes]
- id: dvnadmin2
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775", "0xb8ff877ed78ba520ece21b1de7843a8a57ca47cb"]
  is: true
  says: 0xb8ff877e, which sends these verifications, is an admin of required DVN 2
  for: [notes]
- id: dvnexec3
  source: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  file: contracts/uln/dvn/DVN.sol
  line: 176
  has: "function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {"
  says: only required DVN 3's admin submits its signers' signatures
  for: [what, evidence-2, justification, notes]
- id: dvnadmin3
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775", "0xb8ff877ed78ba520ece21b1de7843a8a57ca47cb"]
  is: true
  says: 0xb8ff877e, which sends these verifications, is an admin of required DVN 3
  for: [notes]
- id: dvnexec4
  source: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  file: contracts/uln/dvn/DVN.sol
  line: 171
  has: "function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {"
  says: only required DVN 4's admin submits its signers' signatures
  for: [what, evidence-2, justification, notes]
- id: dvnadmin4
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775", "0xb8ff877ed78ba520ece21b1de7843a8a57ca47cb"]
  is: true
  says: 0xb8ff877e, which sends these verifications, is an admin of required DVN 4
  for: [notes]
- id: beacon
  call: "0x332ebf8083adacb699328c537eb30a45a2b714b2"
  fn: owner()(address)
  is: "0x74d9fb2b522cf886872ac333480dc4779a4bb214"
  says: the beacon owner can upgrade the implementation
  for: [admin, notes]
---

## What happens

Othentic's L1MessageHandler pays an AVS's operators when a LayerZero message from Base asks for it. Four DVNs must verify the message with ECDSA signatures, which each DVN's own admin sends. If their signers take real code, payouts stop until the signers vouch or the delegate sets new DVNs.

## Evidence

- [L1MessageHandler](https://etherscan.io/address/0x28219f038f6d5436d34453318f2c2e52ccb0795d#code) pays the operators a message names in `_handleBatchPaymentRequestMessage` and submits their rewards.
- [ReceiveUln302](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#code) requires all four DVNs' verifications; each DVN recovers its signers with ECDSA in a call only its admin can send.
- The [endpoint](https://etherscan.io/address/0x1a44076050125825900e736c501f859c50fe728c#code) lets the handler's delegate set other DVNs with `setConfig`, by a direct call and without a signature.

## Reviewer notes

### Mechanism

`_lzReceive` (L1MessageHandler 106) sends a batch payment request to `_handleBatchPaymentRequestMessage` (123), which calls `avsGovernance.withdrawBatchRewards` (129-130), and an EigenLayer request to `createOperatorDirectedAVSRewardsSubmission` (141). The peer on Base (eid 30184) is 0x34ac93cf. The endpoint accepts a message only once the receive library finds each required DVN's verification (ReceiveUlnBase 98): 0x38027580, 0x589dedbd, 0xa4fe5a5b and 0xa59ba433. A DVN verifies in `execute`, which recovers its quorum of signers with `ECDSA.tryRecover` (MultiSig 91 or 104). With real code at a signer the recovery is empty, and that DVN cannot verify.

Two ways cover it. First, only a DVN's admin sends `execute` (DVN.sol 171 or 176), so the signers' operator sends the checking transaction and can have them vouch in it; no user submits their signatures (the owner's third ruling on #3442). Second, the handler's endpoint delegate 0xe77aeb1f replaces the DVNs with `setConfig`, behind a plain caller check (EndpointV2 356, MessageLibManager 307). The beacon owner 0x74d9fb2b can also upgrade the handler.

The delegate itself cannot be changed today: `setDelegate` needs LZ_DELEGATE_ROLE, which nobody holds, and only the default admin role, which nobody holds either, could grant it. The current code grants the role when a handler is initialised (MessageHandler 54-55), but this one was initialised without it.

### Checks

- Read at block 26,680,000: beacon proxy (beacon 0x332ebf80, implementation 0x2c28ec78), delegate 0xe77aeb1f (no code, nonce 37), one source chain, four required DVNs and no optional one, with quorums 2 of 2, 2 of 3, 1 of 1 and 1 of 2.
- Role holders: eight RoleGranted logs up to the block, seven at creation (block 21,129,889) and one in block 21,901,995; none is for LZ_DELEGATE_ROLE or the default admin role. #4426's reader found the same eight.
- Ruled out: funds locked: the handler holds only 0.29 ETH for message fees, which the AVS governance account 0xc70bab35 withdraws by a direct call (MessageHandler 60-63).
- Ruled out: `third-party`: no user submits a DVN signer's signature, and all four admin gates were read.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-22: #4535: the claim that the operations multisig can call setDelegate removed (nobody holds the role); impact funds-locked to liveness; confirmed and moved to fixed/, since each DVN's admin sends its signers' signatures and the delegate replaces the DVNs by a direct call.
