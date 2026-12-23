---
id: monitoringservice-9a59aee2-own-signature-only-exit
format: 2
title: Raiden nodes lose their monitoring service if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a node that moves to real code loses its defence; it can already withdraw what would pay the
  service.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a59aee20caa038a01cd2ccc016573a03ae26a05'
  name: MonitoringService
  project: raiden-network
  code: verified
  code_url: https://etherscan.io/address/0x9a59aee20caa038a01cd2ccc016573a03ae26a05#code
  copies: 5
  family: da0c35c1e1ea7dcfd0de6838c1e06649
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Settle channels a monitoring service guards, and stop signing reward proofs, before moving a Raiden node's
  account to real code.
evidence_level: source
checks:
- id: raiden
  source: '0x9a59aee20caa038a01cd2ccc016573a03ae26a05'
  file: MonitoringService.sol
  line: 2575
  has: Raiden Service Bundle contract
  says: the verified source is part of the Raiden service contracts
  for:
  - project
  - what
- id: ecverify
  source: '0x9a59aee20caa038a01cd2ccc016573a03ae26a05'
  file: MonitoringService.sol
  lines:
  - 35
  - 38
  has: signature_address = ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover and a zero result reverts
  for:
  - action
  - evidence-1
  - what
- id: reward-check
  source: '0x9a59aee20caa038a01cd2ccc016573a03ae26a05'
  file: MonitoringService.sol
  line: 2956
  has: require(signature_address == non_closing_participant, "Reward proof with wrong non_closing_participant");
  says: the reward proof must recover to the node named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: registered
  source: '0x9a59aee20caa038a01cd2ccc016573a03ae26a05'
  file: MonitoringService.sol
  line: 2800
  has: require(service_registry.hasValidRegistration(monitoring_service_address), "service not registered");
  says: only a service with a valid registration may monitor
  for:
  - what
- id: claim-transfer
  source: '0x9a59aee20caa038a01cd2ccc016573a03ae26a05'
  file: MonitoringService.sol
  lines:
  - 2904
  - 2907
  has: reward.reward_sender_address,
  says: claimReward moves the reward from the node's deposit to the service
  for:
  - what
  - whose
- id: msc
  call: '0x53cc1decdd7d452c8844a5f383e23ad479a1f614'
  fn: msc_address()(address)
  is: '0x9a59aee20caa038a01cd2ccc016573a03ae26a05'
  says: UserDeposit trusts this contract to move deposits
  for:
  - evidence-2
- id: udc-transfer
  source: '0x53cc1decdd7d452c8844a5f383e23ad479a1f614'
  file: UserDeposit.sol
  line: 204
  has: if (balances[sender] >= amount && amount > 0) {
  says: a transfer moves the node's own deposit balance, and fails when it is short
  for:
  - whose
- id: plan-withdraw
  source: '0x53cc1decdd7d452c8844a5f383e23ad479a1f614'
  file: UserDeposit.sol
  line: 218
  has: function planWithdraw(uint256 amount)
  says: a depositor plans a withdrawal by a direct call
  for:
  - evidence-2
  - justification
- id: withdraw
  source: '0x53cc1decdd7d452c8844a5f383e23ad479a1f614'
  file: UserDeposit.sol
  line: 244
  has: balances[msg.sender] -= withdrawable;
  says: withdraw takes the caller's own balance, with no signature
  for:
  - evidence-2
  - justification
- id: delay
  call: '0x53cc1decdd7d452c8844a5f383e23ad479a1f614'
  fn: withdraw_delay()(uint256)
  is: 100
  says: a withdrawal is allowed 100 blocks after it is planned
  for:
  - evidence-2
- id: ever-len
  call: '0x22d1e5d713f37238bfa15eebb2366da08a9d9534'
  fn: everMadeDepositsLen()(uint256)
  is: 0
  says: no address has ever made a registration deposit
  for:
  - evidence-3
  - what
- id: push
  source: '0x22d1e5d713f37238bfa15eebb2366da08a9d9534'
  file: ServiceRegistry.sol
  line: 340
  has: ever_made_deposits.push(msg.sender);
  says: every first-time registrant is appended to the list
  for:
  - evidence-3
  - what
- id: not-deprecated
  call: '0x22d1e5d713f37238bfa15eebb2366da08a9d9534'
  fn: deprecated()(bool)
  is: false
  says: the registry still accepts deposits
  for:
  - evidence-3
  - what
- id: open-deposit
  source: '0x22d1e5d713f37238bfa15eebb2366da08a9d9534'
  file: ServiceRegistry.sol
  line: 332
  has: require(! deprecated, "this contract was deprecated");
  says: deposit is open to any caller unless the registry is deprecated
  for:
  - evidence-3
  - what
- id: service-registry
  call: '0x9a59aee20caa038a01cd2ccc016573a03ae26a05'
  fn: service_registry()(address)
  is: '0x22d1e5D713f37238BfA15eEbb2366dA08a9d9534'
  says: this contract checks registrations in that registry
  for:
  - notes
- id: user-deposit
  call: '0x9a59aee20caa038a01cd2ccc016573a03ae26a05'
  fn: user_deposit()(address)
  is: '0x53Cc1decDD7d452c8844a5f383e23AD479A1f614'
  says: this contract pays rewards through that UserDeposit
  for:
  - notes
- id: weth-network
  call: '0x8d7b9c6655d3e2d7e36a55434885e620349be5df'
  fn: token_to_token_networks(address)(address)
  args:
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  is: '0x2178756434b4C8cD3c277D9CFe3808c6959797D1'
  says: the registry this contract trusts lists the WETH token network
  for:
  - notes
- id: tn-counter
  source: '0x2178756434b4c8cd3c277d9cfe3808c6959797d1'
  file: TokenNetwork.sol
  line: 806
  has: require(non_closing_participant == recovered_non_closing_participant);
  says: the token network also requires the node's counter-signature
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-15
reviews:
- who: r-9a59aee2, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Raiden MonitoringService (verified): monitor checks the node''s reward proof by ecrecover (all gas,
    no ERC-1271) in the same call that uses it, and the node can already take back the reward deposit without migrating
    (plan a UserDeposit withdrawal, withdraw 100 blocks later), so it is not PQ-15. Moved from signature-rechecked
    (rated MEDIUM) to own-signature-only-exit, PQ-16, INFORMATIONAL. Dormant: no monitoring service ever registered
    (everMadeDepositsLen 0), but the registry is open at 400 RDN. Refuter agreed; no correction by the reader.'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Raiden MonitoringService (verified): monitor checks the node's reward proof by ecrecover (all gas, no ERC-1271) in the same call that uses it, and the node can already take back the reward deposit ..."
  claims: "fe5e5f0cea596595fbd7f4d391bd1e4bde8e750df89f54124542b83b035295c1"
related: []
---

## What happens

This Raiden contract lets a registered service defend a node's closed channel, paid later from the node's deposit, against a reward proof the node signed. If the node's account takes real code, the proof fails and the defence is refused. No service has registered yet, though anyone can.

## Evidence

- [recoverAddressFromRewardProof](https://etherscan.io/address/0x9a59aee20caa038a01cd2ccc016573a03ae26a05#code) requires the reward proof to recover with ecrecover to the node named in the call.
- [UserDeposit](https://etherscan.io/address/0x53cc1decdd7d452c8844a5f383e23ad479a1f614#code), which pays the reward, lets a node withdraw its deposit 100 blocks after planning it, by a direct call.
- [ServiceRegistry](https://etherscan.io/address/0x22d1e5d713f37238bfa15eebb2366da08a9d9534#code) has never taken a registration deposit, and it still accepts them.

## Reviewer notes

### Mechanism

monitor (2727) first calls updateReward (2662), which recovers the reward proof through recoverAddressFromRewardProof (2922-2957): ECVerify.ecverify calls ecrecover and requires a non-zero result (35-38), and the result must equal non_closing_participant (2956, 2694). Only then does isAllowedToMonitor require the caller to hold a valid ServiceRegistry registration (2800) and monitor call updateNonClosingBalanceProof on the token network. claimReward (2863-2920) has no signature check: after settlement it moves the stored reward from the node's UserDeposit balance to the service (2904); UserDeposit.transfer returns false when the balance is short (204), which reverts claimReward. The service acts on chain only in the monitor call that checks the proof, so a failed check costs it gas and no funds. The node can already void the reward without migrating: planWithdraw and withdraw (UserDeposit 218-250) take its deposit by a direct call after 100 blocks. State at the block: UserDeposit trusts this contract (msc_address), the WETH token network 0x21787564 is registered, and ServiceRegistry's ever_made_deposits is empty, so no service has ever registered; it is not deprecated, so anyone paying the price (400 RDN) can register and reopen the path; its controller, an EOA, can deprecate it.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: a rated signature-rechecked finding: the service relies on the reward proof only in the monitor call that checks it, and the node can already take back the reward by withdrawing its deposit (UserDeposit 218-250) without migrating.
- Ruled out: an ERC-1271 path for a node with real code: recoverAddressFromRewardProof has none (2922-2957).
- Ruled out: a direct path for a migrated node: the token network's updateNonClosingBalanceProof also requires the node's counter-signature (0x21787564, line 806), which is that network's own card.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity's built-in with all gas (35).
- Ruled out: the path closed for good: the registry is not deprecated and accepts deposits from anyone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
