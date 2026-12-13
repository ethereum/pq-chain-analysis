---
id: pollcrosschainbridge-03ba1274-validator-key
format: 2
title: Poll cross-chain bridge pays claims on one validator's ECDSA signature
status: confirmed
severity: MEDIUM
justification: One forged validator key pays out the bridge's pool; no upgrade, so the owner must withdraw and redeploy.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x03ba12742f39f80ae4f50f5c7eec269afa75dba0"
  name: "PollCrossChainBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x03ba12742f39f80ae4f50f5c7eec269afa75dba0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x6a755b19bda3081f04e8d0ef64f8046580ba11ec"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Withdraw the pool with the owner's emergency withdrawal and deploy a bridge that checks post-quantum signatures.
evidence_level: source
checks:
- id: recover
  source: '0x03ba12742f39f80ae4f50f5c7eec269afa75dba0'
  file: PollCrossChainBridge.sol
  line: 3807
  has: address signer = ethSignedMessageHash.recover(signature);
  says: the claim signature is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: member
  source: '0x03ba12742f39f80ae4f50f5c7eec269afa75dba0'
  file: PollCrossChainBridge.sol
  line: 3808
  has: require(validators[signer], "Invalid signature");
  says: the recovered address must be a stored validator
  for:
  - what
  - evidence-1
- id: pay
  source: '0x03ba12742f39f80ae4f50f5c7eec269afa75dba0'
  file: PollCrossChainBridge.sol
  line: 3820
  has: IERC20(message.token).safeTransfer(message.recipient, transferAmount);
  says: a signed claim pays the token to the recipient
  for:
  - what
  - evidence-2
  - justification
- id: deposit
  source: '0x03ba12742f39f80ae4f50f5c7eec269afa75dba0'
  file: PollCrossChainBridge.sol
  line: 3756
  has: IERC20(message.token).safeTransferFrom(
  says: users deposit tokens into the bridge
  for:
  - whose
  - evidence-2
- id: paused
  call: '0x03ba12742f39f80ae4f50f5c7eec269afa75dba0'
  fn: paused()(bool)
  is: 'false'
  says: the bridge is not paused
  for:
  - notes
- id: setter
  source: '0x03ba12742f39f80ae4f50f5c7eec269afa75dba0'
  file: PollCrossChainBridge.sol
  line: 3679
  has: function addValidator(address validator) external onlyOwner {
  says: the owner adds validators, which are ECDSA keys
  for:
  - evidence-3
  - notes
- id: emergency
  source: '0x03ba12742f39f80ae4f50f5c7eec269afa75dba0'
  file: PollCrossChainBridge.sol
  line: 3833
  has: function emergencyWithdraw(address token, uint256 amount)
  says: the owner can withdraw any token without a signature
  for:
  - evidence-3
  - action
- id: noupgrade
  source: '0x03ba12742f39f80ae4f50f5c7eec269afa75dba0'
  file: PollCrossChainBridge.sol
  line: 3583
  has: contract PollCrossChainBridge is Ownable, ReentrancyGuard, Pausable {
  says: the bridge inherits no upgrade mechanism
  for:
  - evidence-3
  - justification
- id: polltoken
  call: '0x03ba12742f39f80ae4f50f5c7eec269afa75dba0'
  fn: pollToken()(address)
  is: '0x4b0f027d0b694aae2761ed2d426295d4f949f5d0'
  says: the bridge's only token is 0x4b0f027d0b694aae2761ed2d426295d4f949f5d0
  for:
  - what
- id: pollsymbol
  call: '0x4b0f027d0b694aae2761ed2d426295d4f949f5d0'
  fn: symbol()(string)
  is: POLL
  says: that token is POLL
  for:
  - what
- id: pool
  call: '0x4b0f027d0b694aae2761ed2d426295d4f949f5d0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x03ba12742f39f80ae4f50f5c7eec269afa75dba0'
  is: '19999000000000000000000'
  says: the bridge holds 19,999 POLL at the block
  for:
  - evidence-2
  - what
- id: refundoff
  call: '0x03ba12742f39f80ae4f50f5c7eec269afa75dba0'
  fn: isRefundActive()(bool)
  is: false
  says: refunds are off at the block
  for:
  - notes
- id: validators
  call: '0x03ba12742f39f80ae4f50f5c7eec269afa75dba0'
  fn: validatorCount()(uint256)
  is: '1'
  says: one validator is set
  for:
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a262dd-75f5-7758-8658-351f94a2aa31, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: processClaim recovers one stored validator's ECDSA signature (3807-3808) and pays the caller from the pool (3820); not paused, one validator, 19,999 POLL at the block"
  claims: "3891d7e1d5c8a742b10b1937f5d8acffa117296fd1246c1c3174213d14bf03cc"
related: []
---

## What happens

Users deposit POLL into this bridge, and processClaim pays POLL out to its caller when one stored validator signs the claim with ECDSA. A quantum attacker who derives a validator key can sign claims to itself that pay out the bridge's pool.

## Evidence

- [processClaim](https://etherscan.io/address/0x03ba12742f39f80ae4f50f5c7eec269afa75dba0#code) recovers the claim signature with ECDSA and requires a stored validator.
- It then [pays the token](https://etherscan.io/address/0x03ba12742f39f80ae4f50f5c7eec269afa75dba0#code) to the recipient, who must be the caller; users' deposits fill the pool, 19,999 POLL at the block.
- The [bridge](https://etherscan.io/address/0x03ba12742f39f80ae4f50f5c7eec269afa75dba0#code) has no upgrade; the owner adds ECDSA validators and can withdraw any token.

## Reviewer notes

### Mechanism

processClaim (PollCrossChainBridge.sol 3775-3831, whenNotPaused) requires recipient == msg.sender, an unexpired message from the partner chain and an unprocessed deposit hash, recovers the eth-signed message hash with ECDSA (3807) and requires validators[signer] (3808): one signature is enough. It then pays amount times the exchange rate of the token to the recipient (3820). processDeposit takes users' tokens in (3756); processRefund also pays on one validator's signature, but refunds are off at the block (isRefundActive false; the owner can turn them on). The only token is POLL, and the bridge holds 19,999 POLL; one validator is set. addValidator (3679) and emergencyWithdraw (3833) are onlyOwner; the contract inherits Ownable, ReentrancyGuard and Pausable, with no upgrade. Rated MEDIUM (exposure rubric, step 3): no upgrade; the fix is the owner moving the pool out and a new bridge.

### Checks

- eth_getCode at block 26,600,000: 9,228 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x6a755b19bda3081f04e8d0ef64f8046580ba11ec
- Sourcify/Blockscout for 0x03ba12742f39f80ae4f50f5c7eec269afa75dba0: verified, name PollCrossChainBridge
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Project left empty: no check names the team.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked by a second reader (task #1578): pool token and balance, refund switch and validator count read; MEDIUM kept, confirmed.
