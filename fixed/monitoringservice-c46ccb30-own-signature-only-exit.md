---
id: monitoringservice-c46ccb30-own-signature-only-exit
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
  address: '0xc46ccb305b35796d5ab0741ee7c1bf8edf0b941b'
  name: MonitoringService
  project: raiden-network
  code: verified
  code_url: https://etherscan.io/address/0xc46ccb305b35796d5ab0741ee7c1bf8edf0b941b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Settle channels a monitoring service guards, and stop signing reward proofs, before moving a Raiden node's
  account to real code.
evidence_level: source
checks:
- id: raiden
  source: '0xc46ccb305b35796d5ab0741ee7c1bf8edf0b941b'
  file: MonitoringService.sol
  line: 2708
  has: Raiden Service Bundle contract
  says: the verified source is part of the Raiden service contracts
  for:
  - project
  - what
- id: ecverify
  source: '0xc46ccb305b35796d5ab0741ee7c1bf8edf0b941b'
  file: MonitoringService.sol
  line: 38
  has: signature_address = ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - action
  - evidence-1
  - what
- id: nonzero
  source: '0xc46ccb305b35796d5ab0741ee7c1bf8edf0b941b'
  file: MonitoringService.sol
  line: 41
  has: require(signature_address != address(0x0));
  says: an empty recovery reverts
  for:
  - what
- id: reward-check
  source: '0xc46ccb305b35796d5ab0741ee7c1bf8edf0b941b'
  file: MonitoringService.sol
  line: 3103
  has: require(signature_address == non_closing_participant, "Reward proof with wrong non_closing_participant");
  says: the reward proof must recover to the node named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: registered
  source: '0xc46ccb305b35796d5ab0741ee7c1bf8edf0b941b'
  file: MonitoringService.sol
  line: 2938
  has: require(service_registry.hasValidRegistration(monitoring_service_address), "service not registered");
  says: only a service with a valid registration may monitor
  for:
  - what
- id: claim-transfer
  source: '0xc46ccb305b35796d5ab0741ee7c1bf8edf0b941b'
  file: MonitoringService.sol
  lines:
  - 3046
  - 3050
  has: reward.reward_sender_address,
  says: claimReward moves the reward from the node's deposit to the service
  for:
  - what
  - whose
- id: msc
  call: '0x5c46ebb801dd1423d43d2c75651529f8ce715228'
  fn: msc_address()(address)
  is: '0xC46Ccb305b35796d5aB0741Ee7c1bf8eDf0B941b'
  says: UserDeposit trusts this contract to move deposits
  for:
  - evidence-2
- id: udc-transfer
  source: '0x5c46ebb801dd1423d43d2c75651529f8ce715228'
  file: UserDeposit.sol
  line: 241
  has: if (balances[sender] >= amount && amount > 0) {
  says: a transfer moves the node's own deposit balance, only when it covers the amount
  for:
  - whose
- id: plan-withdraw
  source: '0x5c46ebb801dd1423d43d2c75651529f8ce715228'
  file: UserDeposit.sol
  lines:
  - 259
  - 268
  has: 'withdraw_block: block.number + withdraw_delay'
  says: a depositor plans a withdrawal of its own balance by a direct call
  for:
  - evidence-2
  - justification
- id: withdraw
  source: '0x5c46ebb801dd1423d43d2c75651529f8ce715228'
  file: UserDeposit.sol
  lines:
  - 291
  - 320
  has: balances[deposit_holder] -= withdrawable;
  says: withdraw takes the caller's own planned balance, with no signature
  for:
  - evidence-2
  - justification
- id: delay
  call: '0x5c46ebb801dd1423d43d2c75651529f8ce715228'
  fn: withdraw_delay()(uint256)
  is: '100'
  says: a withdrawal is allowed 100 blocks after it is planned
  for:
  - evidence-2
- id: ever-len
  call: '0x1f54a809480e5e6349f09aacad14ec94c92eecd9'
  fn: everMadeDepositsLen()(uint256)
  is: '1'
  says: one address has ever made a registration deposit
  for:
  - evidence-3
  - what
- id: ever-0
  call: '0x1f54a809480e5e6349f09aacad14ec94c92eecd9'
  fn: ever_made_deposits(uint256)(address)
  args:
  - '0'
  is: '0xe6a7de984AcE0A5fEEE1dD68524dec48E3f3B606'
  says: that registrant is 0xe6a7de98
  for:
  - evidence-3
  - what
- id: valid-till
  call: '0x1f54a809480e5e6349f09aacad14ec94c92eecd9'
  fn: service_valid_till(address)(uint256)
  args:
  - '0xe6a7de984AcE0A5fEEE1dD68524dec48E3f3B606'
  is: '1688905608'
  says: its registration ran until 2023-07-09
  for:
  - evidence-3
  - what
- id: not-valid
  call: '0x1f54a809480e5e6349f09aacad14ec94c92eecd9'
  fn: hasValidRegistration(address)(bool)
  args:
  - '0xe6a7de984AcE0A5fEEE1dD68524dec48E3f3B606'
  is: 'false'
  says: that registration is not valid at the block
  for:
  - what
- id: not-deprecated
  call: '0x1f54a809480e5e6349f09aacad14ec94c92eecd9'
  fn: deprecated()(bool)
  is: 'false'
  says: the registry still accepts deposits
  for:
  - evidence-3
  - what
- id: open-deposit
  source: '0x1f54a809480e5e6349f09aacad14ec94c92eecd9'
  file: ServiceRegistry.sol
  lines:
  - 389
  - 398
  has: require(! deprecated, "this contract was deprecated");
  says: deposit is open to any caller unless the registry is deprecated
  for:
  - evidence-3
  - what
- id: deprecate
  source: '0x1f54a809480e5e6349f09aacad14ec94c92eecd9'
  file: ServiceRegistry.sol
  line: 155
  has: function setDeprecationSwitch() public onlyController returns (bool _success) {
  says: only the controller can deprecate the registry
  for:
  - notes
- id: controller
  call: '0x1f54a809480e5e6349f09aacad14ec94c92eecd9'
  fn: controller()(address)
  is: '0xF8b8E4d2e40714869558EaB5CF08865864Cf0Afd'
  says: the registry's controller
  for:
  - notes
- id: controller-eoa
  code: '0xf8b8e4d2e40714869558eab5cf08865864cf0afd'
  is: empty
  says: the controller is an account without code
  for:
  - notes
- id: service-registry
  call: '0xc46ccb305b35796d5ab0741ee7c1bf8edf0b941b'
  fn: service_registry()(address)
  is: '0x1F54A809480E5E6349F09aaCaD14ec94C92EecD9'
  says: this contract checks registrations in that registry
  for:
  - notes
- id: user-deposit
  call: '0xc46ccb305b35796d5ab0741ee7c1bf8edf0b941b'
  fn: user_deposit()(address)
  is: '0x5c46Ebb801dD1423D43d2C75651529f8ce715228'
  says: this contract pays rewards through that UserDeposit
  for:
  - notes
- id: dai-network
  call: '0x244076b99fb84363d4e7d7b4779bffb7eb4e982d'
  fn: token_to_token_networks(address)(address)
  args:
  - '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  is: '0x2F2630825e4244EffF4369d262E4F46A3467D04a'
  says: the registry this contract trusts lists a DAI token network
  for:
  - notes
- id: tn-counter
  source: '0xc46ccb305b35796d5ab0741ee7c1bf8edf0b941b'
  file: MonitoringService.sol
  line: 949
  has: 'require(non_closing_participant == recovered_non_closing_participant, "TN/update: invalid non-closing sig");'
  says: the bundled token network source also requires the node's counter-signature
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
- who: r-c46ccb30, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Raiden MonitoringService: monitor checks the node''s reward proof with ecrecover in the same call.
    Moved from signature-rechecked (PQ-15, MEDIUM) to own-signature-only-exit (PQ-16), INFORMATIONAL: the node can
    take back its reward by withdrawing its UserDeposit balance after the delay without migrating; like 0x9a59aee2
    and 0x727dddbd. Dormant: its only service expired in 2023, but the registry is open. Refuter agrees.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: monitor checks the proof with ecrecover in the same call; the node withdraws its UserDeposit directly; no ERC-1271"
  claims: "7e15f183500673d14daacd66b552bfcb3d0bad99b6b5d2aa40ffeb29324fa37d"
related: []
---

## What happens

A registered service defends a Raiden node's closed channel, paid later from the node's deposit, on a reward proof the node signed. If the node's account takes real code, the proof fails and the defence is refused. Its only registered service expired in July 2023; anyone can register again.

## Evidence

- [recoverAddressFromRewardProof](https://etherscan.io/address/0xc46ccb305b35796d5ab0741ee7c1bf8edf0b941b#code) requires the reward proof to recover with ecrecover to the node named in the call.
- [UserDeposit](https://etherscan.io/address/0x5c46ebb801dd1423d43d2c75651529f8ce715228#code), which pays the reward, lets a node withdraw its deposit 100 blocks after planning it, by a direct call.
- [ServiceRegistry](https://etherscan.io/address/0x1f54a809480e5e6349f09aacad14ec94c92eecd9#code) holds one registration, expired in July 2023, and still accepts new ones.

## Reviewer notes

### Mechanism

monitor (2859) first calls updateReward (2793), which recovers the reward proof through recoverAddressFromRewardProof: ECVerify.ecverify calls ecrecover with all gas and requires a non-zero result (38, 41), and the result must equal non_closing_participant (3103, 2824). Then firstBlockAllowedToMonitorChannel requires the caller to hold a valid ServiceRegistry registration (2938), and monitor calls updateNonClosingBalanceProof on the token network. claimReward (3001) has no signature check: after settlement it moves the stored reward from the node's UserDeposit balance to the service (3048); UserDeposit.transfer pays only when the balance covers it (UserDeposit 241). The service relies on the proof only in the monitor call that checks it, so a failed check costs it gas and no funds. The node can already void the reward without migrating: planWithdraw and withdraw (UserDeposit 259-320) take its deposit by a direct call after 100 blocks. State at the block: UserDeposit trusts this contract (msc_address); the registry it trusts lists the DAI token network; ServiceRegistry has one registrant, 0xe6a7de98, valid until 2023-07-09, so no service can monitor today; the registry is not deprecated, so anyone paying the current price (about 167 RDN) can register and reopen the path. Its controller, 0xf8b8e4d2, an account without code, can deprecate it (setDeprecationSwitch, ServiceRegistry 155).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a rated signature-rechecked finding: the service relies on the reward proof only in the monitor call that checks it, and the node can already take back the reward by withdrawing its deposit (UserDeposit 259-320) without migrating.
- Ruled out: an ERC-1271 path for a node with real code: recoverAddressFromRewardProof has none (3067-3104).
- Ruled out: a direct path for a migrated node: the token network's updateNonClosingBalanceProof also requires the node's counter-signature (bundled TokenNetwork source, line 949), which is that network's own card.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity's built-in with all gas (line 38).
- Ruled out: the path closed for good: the registry is not deprecated and accepts deposits from anyone (ServiceRegistry 389-409).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
