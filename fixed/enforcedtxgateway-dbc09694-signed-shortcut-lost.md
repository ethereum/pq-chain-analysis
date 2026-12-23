---
id: enforcedtxgateway-dbc09694-signed-shortcut-lost
format: 2
title: Relayed enforced transactions stop for senders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A sender loses only the relayed signed path, and only by moving its account to real code; the direct
  call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdbc09694a87570904abcfb27ac3b5cb8e85cdfc2'
  name: EnforcedTxGateway
  code: verified
  code_url: https://etherscan.io/address/0x2ed65b27b4f5d769dec6a5676998895b3ff73326#code
  proxy_of: '0x2ed65b27b4f5d769dec6a5676998895b3ff73326'
  copies: 1
  upgradeable: 'yes'
  admin: '0x55d665d51f4ccc89d6a72e4182933c8c44249330'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell senders that relayed enforced transactions stop once their account takes real code; a direct sendTransaction
  call stays open.
evidence_level: source
checks:
- id: signed-recover
  source: '0x2ed65b27b4f5d769dec6a5676998895b3ff73326'
  file: src/L1/gateways/EnforcedTxGateway.sol
  line: 132
  has: address _signer = ECDSAUpgradeable.recover(_hash, _signature);
  says: the signed sendTransaction recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signed-match
  source: '0x2ed65b27b4f5d769dec6a5676998895b3ff73326'
  file: src/L1/gateways/EnforcedTxGateway.sol
  line: 135
  has: require(_signer == _sender, "Incorrect signature");
  says: the recovered address must equal the sender named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signed-call
  source: '0x2ed65b27b4f5d769dec6a5676998895b3ff73326'
  file: src/L1/gateways/EnforcedTxGateway.sol
  line: 137
  has: _sendTransaction(_sender, _target, _value, _gasLimit, _data, _refundAddress);
  says: the signed path appends the transaction for the named sender
  for:
  - what
- id: signed-guard
  source: '0x2ed65b27b4f5d769dec6a5676998895b3ff73326'
  file: src/L1/gateways/EnforcedTxGateway.sol
  line: 119
  has: external payable whenNotPaused
  says: the signed sendTransaction is guarded by whenNotPaused
  for:
  - notes
- id: direct-origin
  source: '0x2ed65b27b4f5d769dec6a5676998895b3ff73326'
  file: src/L1/gateways/EnforcedTxGateway.sol
  line: 95
  has: require(msg.sender == tx.origin, "Only EOA senders are allowed to send enforced transaction");
  says: the direct sendTransaction requires the caller to be tx.origin
  for:
  - action
  - evidence-2
  - what
- id: direct-send
  source: '0x2ed65b27b4f5d769dec6a5676998895b3ff73326'
  file: src/L1/gateways/EnforcedTxGateway.sol
  line: 97
  has: _sendTransaction(msg.sender, _target, _value, _gasLimit, _data, msg.sender);
  says: the direct call sends the same enforced transaction for the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-guard
  source: '0x2ed65b27b4f5d769dec6a5676998895b3ff73326'
  file: src/L1/gateways/EnforcedTxGateway.sol
  line: 93
  has: external payable whenNotPaused
  says: the direct sendTransaction is guarded by whenNotPaused
  for:
  - notes
- id: append
  source: '0x2ed65b27b4f5d769dec6a5676998895b3ff73326'
  file: src/L1/gateways/EnforcedTxGateway.sol
  line: 193
  has: IL1MessageQueue(_messageQueue).appendEnforcedTransaction(_sender, _target, _value, _gasLimit, _data);
  says: both paths append an enforced transaction to the message queue
  for:
  - evidence-2
  - what
- id: recover-zero
  source: '0x2ed65b27b4f5d769dec6a5676998895b3ff73326'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 139
  - 141
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: the ECDSA library recovers through ecrecover and treats an empty result as invalid
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x2ed65b27b4f5d769dec6a5676998895b3ff73326'
  has: 1626ba7e
  absent: true
  says: the implementation code has no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x2ed65b27b4f5d769dec6a5676998895b3ff73326'
  has: 20c13b0b
  absent: true
  says: the implementation code has no legacy isValidSignature selector
  for:
  - what
- id: paused
  call: '0xdbc09694a87570904abcfb27ac3b5cb8e85cdfc2'
  fn: paused()(bool)
  is: true
  says: the gateway is paused at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0xdbc09694a87570904abcfb27ac3b5cb8e85cdfc2'
  fn: owner()(address)
  is: '0xd35befa544826e4d2760bd59e97200b38f7d44f6'
  says: the gateway's owner is 0xd35befa544826E4D2760bD59e97200B38F7D44f6
  for:
  - evidence-3
  - what
- id: owner-eoa
  code: '0xd35befa544826e4d2760bd59e97200b38f7d44f6'
  is: empty
  says: the owner address holds no code
  for:
  - what
- id: owner-nonce
  nonce: '0xd35befa544826e4d2760bd59e97200b38f7d44f6'
  min: 1
  says: the owner has sent transactions, so it is a live key
  for:
  - what
- id: set-pause
  source: '0x2ed65b27b4f5d769dec6a5676998895b3ff73326'
  file: src/L1/gateways/EnforcedTxGateway.sol
  line: 155
  has: function setPause(bool _status) external onlyOwner {
  says: setPause is onlyOwner and unpauses when given false
  for:
  - what
- id: unpause-owner
  call: '0xdbc09694a87570904abcfb27ac3b5cb8e85cdfc2'
  fn: setPause(bool)()
  args:
  - false
  from: '0xd35befa544826e4d2760bd59e97200b38f7d44f6'
  is: 0x
  says: a simulated call from the owner unpauses the gateway
  for:
  - evidence-3
  - what
- id: queue
  call: '0xdbc09694a87570904abcfb27ac3b5cb8e85cdfc2'
  fn: messageQueue()(address)
  is: '0x82d6132dccb0d92d883e36f02c190f7f0a0b6075'
  says: the gateway's message queue is 0x82d6132dcCb0d92D883e36F02c190F7F0a0b6075
  for:
  - evidence-3
  - what
- id: queue-gateway
  call: '0x82d6132dccb0d92d883e36f02c190f7f0a0b6075'
  fn: enforcedTxGateway()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the message queue's enforced gateway is unset at the block
  for:
  - evidence-3
  - what
- id: queue-owner
  call: '0x82d6132dccb0d92d883e36f02c190f7f0a0b6075'
  fn: owner()(address)
  is: '0xd35befa544826e4d2760bd59e97200b38f7d44f6'
  says: the message queue has the same owner as the gateway
  for:
  - evidence-3
  - what
- id: queue-set-owner
  call: '0x82d6132dccb0d92d883e36f02c190f7f0a0b6075'
  fn: updateEnforcedTxGateway(address)()
  args:
  - '0xdbc09694a87570904abcfb27ac3b5cb8e85cdfc2'
  from: '0xd35befa544826e4d2760bd59e97200b38f7d44f6'
  is: 0x
  says: a simulated call from the owner sets the queue's enforced gateway
  for:
  - evidence-3
  - what
- id: queue-rejects
  call: '0x82d6132dccb0d92d883e36f02c190f7f0a0b6075'
  fn: appendEnforcedTransaction(address,address,uint256,uint256,bytes)()
  args:
  - '0xd35befa544826e4d2760bd59e97200b38f7d44f6'
  - '0x0000000000000000000000000000000000000001'
  - 0
  - 100000
  - 0x
  from: '0xdbc09694a87570904abcfb27ac3b5cb8e85cdfc2'
  reverts_with: Only callable by the EnforcedTxGateway
  says: the queue rejects the gateway's append while its enforced gateway is unset
  for:
  - notes
- id: impl-slot
  storage: '0xdbc09694a87570904abcfb27ac3b5cb8e85cdfc2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x2ed65b27b4f5d769dec6a5676998895b3ff73326'
  says: the proxy runs the EnforcedTxGateway implementation
  for:
  - notes
- id: impl-owner
  call: '0x2ed65b27b4f5d769dec6a5676998895b3ff73326'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation's own storage has no owner, so it is not used alone
  for:
  - notes
- id: admin-slot
  storage: '0xdbc09694a87570904abcfb27ac3b5cb8e85cdfc2'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x55d665d51f4ccc89d6a72e4182933c8c44249330'
  says: the proxy admin is the ProxyAdmin 0x55d665d51f4ccc89d6a72e4182933c8c44249330
  for:
  - notes
- id: admin-owner
  call: '0x55d665d51f4ccc89d6a72e4182933c8c44249330'
  fn: owner()(address)
  is: '0xd35befa544826e4d2760bd59e97200b38f7d44f6'
  says: the ProxyAdmin has the same owner as the gateway
  for:
  - notes
- id: fee-vault
  call: '0xdbc09694a87570904abcfb27ac3b5cb8e85cdfc2'
  fn: feeVault()(address)
  is: '0xae796082e05aff4b3b91550f44d431fb58bb5a49'
  says: the gateway's fee vault is set at the block
  for:
  - notes
- id: admin-code
  code: '0x55d665d51f4ccc89d6a72e4182933c8c44249330'
  is: contract
  says: the proxy admin address holds contract code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-dbc09694, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EnforcedTxGateway proxy at 0xdbc09694a87570904abcfb27ac3b5cb8e85cdfc2 (EIP-1967 implementation
    0x2ed65b27b4f5d769dec6a5676998895b3ff73326) queues enforced L2 transactions by direct call or by relayed ECDSA
    sendTransaction, with no ERC-1271 path. A sender whose account takes real code loses only the relayed signed
    path while the direct call stays open, so this is INFORMATIONAL PQ-19 (liveness). The gateway is paused at the
    block and its message queue''s enforcedTxGateway is zero, but the same live EOA owner can call setPause(false)
    and updateEnforcedTxGateway. Refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: signed sendTransaction recovers with ECDSA and requires signer == sender, direct sendTransaction is the direct path, no ERC-1271 selector exists, and the paused gateway can be restored by its live owner; the PQ-19 notice and INFORMATIONAL severity follow."
  claims: "25cd05f2b1e4b2aceafb796ab333ab1b6bcc22c1e631f6a7f8d76cdfaf275783"
related: []
---

## What happens

The gateway queues an enforced L2 transaction by direct call or relayed ECDSA signature. A sender whose account takes real code loses the relayed path; the direct call stays open, and EIP-7702 delegations work. It is paused at the block, and its queue's gateway is unset; the owner can restore both.

## Evidence

- The signed [sendTransaction](https://etherscan.io/address/0x2ed65b27b4f5d769dec6a5676998895b3ff73326#code) recovers the signer with ECDSA and requires it to equal the sender named in the call.
- The [direct sendTransaction](https://etherscan.io/address/0x2ed65b27b4f5d769dec6a5676998895b3ff73326#code) appends the same enforced transaction for msg.sender, who must be tx.origin.
- The [gateway](https://etherscan.io/address/0xdbc09694a87570904abcfb27ac3b5cb8e85cdfc2) is paused at the block and its message queue's gateway is unset; the same owner can restore both.

## Reviewer notes

### Mechanism

The proxy 0xdbc09694a87570904abcfb27ac3b5cb8e85cdfc2 delegates to EnforcedTxGateway 0x2ed65b27b4f5d769dec6a5676998895b3ff73326. The signed sendTransaction overload (EnforcedTxGateway.sol lines 110-138) hashes sender, target, value, gas limit, data, nonce and deadline with EIP-712, recovers the signer with ECDSAUpgradeable.recover (line 132), requires it to equal _sender (line 135), then calls _sendTransaction for _sender (line 137). The direct overload (lines 88-98) requires msg.sender == tx.origin (line 95) and calls the same _sendTransaction for msg.sender (line 97). _sendTransaction charges the fee and calls appendEnforcedTransaction on the message queue (line 193). ECDSAUpgradeable.sol lines 139-141 treat a zero ecrecover result as invalid, so under EIP-8151 a sender with real code loses only the signed overload. At the block paused() is true and the message queue's enforcedTxGateway() is zero; the gateway's owner and the queue's owner are the same EOA, 0xd35befa544826E4D2760bD59e97200B38F7D44f6, which can call setPause(false) and updateEnforcedTxGateway. No ERC-1271 call exists: neither selector is in the implementation code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for senders with real code: the implementation has neither isValidSignature selector and the source never calls the sender's account.
- Ruled out: Signature rechecked later: the signed overload checks the signature in the same call that appends the transaction, and no other party relies on it first.
- Ruled out: Fixed gas on the recovery: ECDSAUpgradeable.recover is called with all gas; there is no fixed-gas call to ecrecover.
- Ruled out: Direct path: sendTransaction(address,uint256,uint256,bytes) appends the same enforced transaction for msg.sender when msg.sender == tx.origin, so the act stays open by a direct call.
- Ruled out: Path closed for good: the gateway is paused at the block and the message queue's enforcedTxGateway is zero, but the owner 0xd35befa544826E4D2760bD59e97200B38F7D44f6 is a live EOA (nonce 67, no code) and simulated calls show it can call setPause(false) and updateEnforcedTxGateway; the proxy admin 0x55d665d51f4ccc89d6a72e4182933c8c44249330 is a contract whose owner() is the same EOA.
- Ruled out: Unused implementation: this address is the initialized proxy (owner, messageQueue and feeVault set; paused), not the implementation 0x2ed65b27b4f5d769dec6a5676998895b3ff73326, whose own storage has no owner.
- Ruled out: Value: the scaffold reads 0 ETH and no priced tokens at the block; unpriced tokens and logs were not checked.
- Ruled out: No replay: the dossier holds no replays for this row, and no call fails under EIP-8151 with nobody migrating; the signed overload needs a migrated sender.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
