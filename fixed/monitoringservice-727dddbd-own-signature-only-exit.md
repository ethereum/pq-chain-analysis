---
id: monitoringservice-727dddbd-own-signature-only-exit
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
  address: '0x727dddbd042d891180a252c7a20634a696a16925'
  name: MonitoringService
  project: raiden-network
  code: verified
  code_url: https://etherscan.io/address/0x727dddbd042d891180a252c7a20634a696a16925#code
  copies: 2
  family: bd161c27a0b85189963fa22023d65007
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
  source: '0x727dddbd042d891180a252c7a20634a696a16925'
  file: data/source/services/MonitoringService.sol
  line: 15
  has: Raiden Service Bundle contract
  says: the verified source is part of the Raiden service contracts
  for:
  - project
  - what
- id: ecverify
  source: '0x727dddbd042d891180a252c7a20634a696a16925'
  file: data/source/lib/ECVerify.sol
  lines:
  - 34
  - 37
  has: signature_address = ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover and a zero result reverts
  for:
  - action
  - evidence-1
  - what
- id: reward-check
  source: '0x727dddbd042d891180a252c7a20634a696a16925'
  file: data/source/services/MonitoringService.sol
  line: 396
  has: require(signature_address == non_closing_participant, "Reward proof with wrong non_closing_participant");
  says: the reward proof must recover to the node named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: registered
  source: '0x727dddbd042d891180a252c7a20634a696a16925'
  file: data/source/services/MonitoringService.sol
  line: 240
  has: require(service_registry.hasValidRegistration(monitoring_service_address), "service not registered");
  says: only a service with a valid registration may monitor
  for:
  - what
- id: claim-transfer
  source: '0x727dddbd042d891180a252c7a20634a696a16925'
  file: data/source/services/MonitoringService.sol
  lines:
  - 344
  - 347
  has: reward.reward_sender_address,
  says: claimReward moves the reward from the node's deposit to the service
  for:
  - what
  - whose
- id: udc-transfer
  source: '0x727dddbd042d891180a252c7a20634a696a16925'
  file: data/source/services/UserDeposit.sol
  line: 137
  has: if (balances[sender] >= amount && amount > 0) {
  says: a transfer moves the node's own deposit balance, and fails when it is short
  for:
  - whose
- id: plan-withdraw
  source: '0x727dddbd042d891180a252c7a20634a696a16925'
  file: data/source/services/UserDeposit.sol
  line: 151
  has: function planWithdraw(uint256 amount)
  says: a depositor plans a withdrawal by a direct call
  for:
  - evidence-2
  - justification
- id: withdraw
  source: '0x727dddbd042d891180a252c7a20634a696a16925'
  file: data/source/services/UserDeposit.sol
  line: 177
  has: balances[msg.sender] -= withdrawable;
  says: withdraw takes the caller's own balance, with no signature
  for:
  - evidence-2
  - justification
- id: msc
  call: '0x1c62ff66af8aad410065e02338f5bfbbe23e1f10'
  fn: msc_address()(address)
  is: '0x727DDdBD042d891180A252C7A20634a696A16925'
  says: UserDeposit trusts this contract to move deposits
  for:
  - evidence-2
- id: user-deposit
  call: '0x727dddbd042d891180a252c7a20634a696a16925'
  fn: user_deposit()(address)
  is: '0x1c62fF66aF8aaD410065E02338F5bFbbe23e1f10'
  says: this contract pays rewards through that UserDeposit
  for:
  - notes
- id: delay
  call: '0x1c62ff66af8aad410065e02338f5bfbbe23e1f10'
  fn: withdraw_delay()(uint256)
  is: '100'
  says: a withdrawal is allowed 100 blocks after it is planned
  for:
  - evidence-2
- id: service-registry
  call: '0x727dddbd042d891180a252c7a20634a696a16925'
  fn: service_registry()(address)
  is: '0xa80aEc9eebD8058A1468e563C025999590F32C08'
  says: this contract checks registrations in that registry
  for:
  - notes
- id: ever-len
  call: '0xa80aec9eebd8058a1468e563c025999590f32c08'
  fn: everMadeDepositsLen()(uint256)
  is: '7'
  says: seven addresses have ever made a registration deposit
  for:
  - evidence-3
  - what
- id: reg-0
  call: '0xa80aec9eebd8058a1468e563c025999590f32c08'
  fn: hasValidRegistration(address)(bool)
  args:
  - '0x9EbdEf568b3fB8a09C26Cc467a6f2ecBb7cb6aEF'
  is: 'false'
  says: the first registrant's registration has expired
  for:
  - evidence-3
  - what
- id: reg-1
  call: '0xa80aec9eebd8058a1468e563c025999590f32c08'
  fn: hasValidRegistration(address)(bool)
  args:
  - '0x60eAE5572D7094B63cA8C854eE8132EDc65570b3'
  is: 'false'
  says: the second registrant's registration has expired
  for:
  - evidence-3
  - what
- id: reg-2
  call: '0xa80aec9eebd8058a1468e563c025999590f32c08'
  fn: hasValidRegistration(address)(bool)
  args:
  - '0x54f17eC70f3a65f10b52ECa24f9e56871395174a'
  is: 'false'
  says: the third registrant's registration has expired
  for:
  - evidence-3
  - what
- id: reg-3
  call: '0xa80aec9eebd8058a1468e563c025999590f32c08'
  fn: hasValidRegistration(address)(bool)
  args:
  - '0x025dCC9F2964C1D7F886f7cB55061115e334bF56'
  is: 'false'
  says: the fourth registrant's registration has expired
  for:
  - evidence-3
  - what
- id: reg-4
  call: '0xa80aec9eebd8058a1468e563c025999590f32c08'
  fn: hasValidRegistration(address)(bool)
  args:
  - '0x526D91f818387f1Ffc7a504ec3c7302caC1cC09C'
  is: 'false'
  says: the fifth registrant's registration has expired
  for:
  - evidence-3
  - what
- id: reg-5
  call: '0xa80aec9eebd8058a1468e563c025999590f32c08'
  fn: hasValidRegistration(address)(bool)
  args:
  - '0xA4924990BAb23345f5Ab4CA095e3df39955Ddbab'
  is: 'false'
  says: the sixth registrant's registration has expired
  for:
  - evidence-3
  - what
- id: reg-6
  call: '0xa80aec9eebd8058a1468e563c025999590f32c08'
  fn: hasValidRegistration(address)(bool)
  args:
  - '0xbAA3627AB24b9cf6814F57073686fd59C6b0Af61'
  is: 'false'
  says: the seventh registrant's registration has expired
  for:
  - evidence-3
  - what
- id: latest-till
  call: '0xa80aec9eebd8058a1468e563c025999590f32c08'
  fn: service_valid_till(address)(uint256)
  args:
  - '0xbAA3627AB24b9cf6814F57073686fd59C6b0Af61'
  is: '1650792966'
  says: the last registrant's registration ran until 24 April 2022
  for:
  - notes
- id: not-deprecated
  call: '0xa80aec9eebd8058a1468e563c025999590f32c08'
  fn: deprecated()(bool)
  is: 'false'
  says: the registry still accepts deposits
  for:
  - evidence-3
  - what
- id: open-deposit
  source: '0x727dddbd042d891180a252c7a20634a696a16925'
  file: data/source/services/ServiceRegistry.sol
  line: 265
  has: require(! deprecated, "this contract was deprecated");
  says: deposit is open to any caller unless the registry is deprecated
  for:
  - evidence-3
  - what
- id: dai-network
  call: '0x6d07a2ef8de5d7d48337510bceb9feea5424b20c'
  fn: token_to_token_networks(address)(address)
  args:
  - '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  is: '0xEA92bD481e54BBB9Bb6C927970a54E82eE26c6B4'
  says: the registry this contract trusts lists the DAI token network
  for:
  - notes
- id: tn-registry
  call: '0x727dddbd042d891180a252c7a20634a696a16925'
  fn: token_network_registry()(address)
  is: '0x6d07A2ef8De5d7D48337510BCEb9FEEa5424b20c'
  says: this contract accepts token networks listed in that registry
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
- who: r-727dddbd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Raiden MonitoringService: monitor checks the node''s reward proof with ecrecover in the same call
    that uses it, no ERC-1271. Moved from signature-rechecked (PQ-15, MEDIUM) to own-signature-only-exit (PQ-16),
    INFORMATIONAL: the node can already take back the reward by withdrawing its UserDeposit balance after the delay,
    without migrating; matches the settled sibling 0x9a59aee2. The TokenNetwork''s own check is that contract''s
    card. Refuter agrees.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: monitor checks the reward proof with ecrecover in the same call; UserDeposit withdraw is a direct exit; no ERC-1271"
  claims: "fde5ee3e5526f29ba6cdf4ab43206d9cb1af709736c7088820a2d74bca9a50d6"
related: []
---

## What happens

This Raiden contract lets a registered service defend a node's closed channel, paid later from the node's deposit, against a reward proof the node signed. If the node's account takes real code, the proof fails and the defence is refused. No service is registered now, though anyone can register.

## Evidence

- [recoverAddressFromRewardProof](https://etherscan.io/address/0x727dddbd042d891180a252c7a20634a696a16925#code) requires the reward proof to recover with ecrecover to the node named in the call.
- [UserDeposit](https://etherscan.io/address/0x1c62ff66af8aad410065e02338f5bfbbe23e1f10#code), which pays the reward, lets a node withdraw its deposit 100 blocks after planning it, by a direct call.
- [ServiceRegistry](https://etherscan.io/address/0xa80aec9eebd8058a1468e563c025999590f32c08#code) has had seven registrations, none valid now, and still accepts new ones.

## Reviewer notes

### Mechanism

monitor (167-228) first calls updateReward (102-155), which recovers the reward proof through recoverAddressFromRewardProof (362-397): ECVerify.ecverify calls ecrecover with all gas and requires a non-zero result (34-37), and the result must equal non_closing_participant (396, 134). Only then does isAllowedToMonitor require the caller to hold a valid ServiceRegistry registration (240) and monitor call updateNonClosingBalanceProof on the token network. claimReward (303-360) has no signature check: after settlement it moves the stored reward from the node's UserDeposit balance to the service (344-348); UserDeposit.transfer moves only what the node's balance holds (137). The service acts on chain only in the monitor call that checks the proof, so a failed check costs it gas and no funds. The node can already void the reward without migrating: planWithdraw and withdraw (UserDeposit 151-186) take its deposit by a direct call after 100 blocks. State at the block: UserDeposit 0x1c62ff66 names this contract as msc_address; the registry it trusts lists the DAI token network 0xea92bd48; ServiceRegistry 0xa80aec9e has seven registrants, all expired (the latest in April 2022), and is not deprecated, so a new deposit reopens the path.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a rated signature-rechecked finding: the service relies on the reward proof only in the monitor call that checks it, and the node can already take back the reward by withdrawing its UserDeposit balance (151-186) without migrating.
- Ruled out: an ERC-1271 path for a node with real code: recoverAddressFromRewardProof and ECVerify have none (362-397; ECVerify 5-40).
- Ruled out: a fixed gas amount: ecrecover is called through Solidity's built-in with all gas (ECVerify 34).
- Ruled out: the path closed for good: the registry is not deprecated and its deposit is open to any caller (ServiceRegistry 264-276).
- Ruled out: a direct path for a migrated node: the token network's updateNonClosingBalanceProof also needs the node's counter-signature; that is the token network's own card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
