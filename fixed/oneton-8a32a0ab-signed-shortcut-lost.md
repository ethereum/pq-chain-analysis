---
id: oneton-8a32a0ab-signed-shortcut-lost
format: 2
title: Raiden OneToN IOUs stop counting for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a user migrates, and a user can already claim its whole deposit to a second address
  of its own.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a32a0ab2cb19aedc7e0aa362968ede2c1c4cd7c'
  name: OneToN
  project: raiden-network
  code: verified
  code_url: https://etherscan.io/address/0x8a32a0ab2cb19aedc7e0aa362968ede2c1c4cd7c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users to let services claim their IOUs and withdraw the rest of their deposit before moving an account
  to real code.
evidence_level: source
checks:
- id: raiden
  source: '0x8a32a0ab2cb19aedc7e0aa362968ede2c1c4cd7c'
  file: OneToN.sol
  line: 62
  has: Utils contract for various helpers used by the Raiden Network smart
  says: the verified source is Raiden Network's
  for:
  - what
- id: recover
  source: '0x8a32a0ab2cb19aedc7e0aa362968ede2c1c4cd7c'
  file: OneToN.sol
  line: 38
  has: signature_address = ecrecover(hash, v, r, s);
  says: the IOU signature is recovered with ecrecover
  for:
  - what
- id: nonzero
  source: '0x8a32a0ab2cb19aedc7e0aa362968ede2c1c4cd7c'
  file: OneToN.sol
  line: 41
  has: require(signature_address != address(0x0));
  says: an empty recovery reverts the claim
  for:
  - what
- id: claim-reg
  source: '0x8a32a0ab2cb19aedc7e0aa362968ede2c1c4cd7c'
  file: OneToN.sol
  lines:
  - 829
  - 840
  has: require(service_registry_contract.hasValidRegistration(receiver), "receiver not registered");
  says: claim is public, checks no caller, and needs the receiver to hold a current registration
  for:
  - evidence-1
  - justification
- id: match
  source: '0x8a32a0ab2cb19aedc7e0aa362968ede2c1c4cd7c'
  file: OneToN.sol
  lines:
  - 843
  - 851
  has: require(addressFromSignature == sender, "Signature mismatch");
  says: claim requires the recovered address to be the IOU's sender
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x8a32a0ab2cb19aedc7e0aa362968ede2c1c4cd7c'
  file: OneToN.sol
  lines:
  - 858
  - 865
  has: require(deposit_contract.transfer(sender, receiver, transferable), "deposit did not transfer");
  says: a valid claim moves the sender's deposit to the receiver
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x8a32a0ab2cb19aedc7e0aa362968ede2c1c4cd7c'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the runtime code
  for:
  - notes
- id: ud
  call: '0x8a32a0ab2cb19aedc7e0aa362968ede2c1c4cd7c'
  fn: deposit_contract()(address)
  is: '0x5c46Ebb801dD1423D43d2C75651529f8ce715228'
  says: the UserDeposit this OneToN pays from
  for:
  - what
- id: ud-linked
  call: '0x5c46ebb801dd1423d43d2c75651529f8ce715228'
  fn: one_to_n_address()(address)
  is: '0x8A32a0Ab2Cb19aEdc7e0AA362968EdE2C1c4CD7C'
  says: that UserDeposit trusts this OneToN to move deposits
  for:
  - what
- id: ud-rdn
  call: '0x255aa6df07540cb5d3d297f0d0d4d84cb52bc8e6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5c46Ebb801dD1423D43d2C75651529f8ce715228'
  is: '716000000000000000000'
  says: the UserDeposit holds 716 RDN
  for:
  - evidence-2
- id: credit
  source: '0x8a32a0ab2cb19aedc7e0aa362968ede2c1c4cd7c'
  file: OneToN.sol
  line: 629
  has: balances[beneficiary] += added_deposit;
  says: deposits are credited to the user they are made for
  for:
  - whose
- id: plan
  source: '0x8a32a0ab2cb19aedc7e0aa362968ede2c1c4cd7c'
  file: OneToN.sol
  lines:
  - 677
  - 686
  has: require(balances[msg.sender] >= amount, "withdrawing too much");
  says: planWithdraw plans a withdrawal of the caller's own balance, with no signature
  for:
  - action
  - evidence-2
  - what
- id: withdraw
  source: '0x8a32a0ab2cb19aedc7e0aa362968ede2c1c4cd7c'
  file: OneToN.sol
  lines:
  - 709
  - 747
  has: withdrawHelper(amount, msg.sender, msg.sender);
  says: withdraw pays the caller its own planned balance once the delay has passed, with no signature
  for:
  - action
  - evidence-2
  - what
  - whose
- id: delay
  call: '0x5c46ebb801dd1423d43d2c75651529f8ce715228'
  fn: withdraw_delay()(uint256)
  is: '100'
  says: a withdrawal waits 100 blocks after it is planned
  for:
  - evidence-2
- id: self-key
  source: '0x8a32a0ab2cb19aedc7e0aa362968ede2c1c4cd7c'
  file: OneToN.sol
  line: 854
  has: bytes32 _key = keccak256(abi.encodePacked(receiver, sender, expiration_block));
  says: a settled session is per receiver
  for:
  - justification
- id: bal
  source: '0x8a32a0ab2cb19aedc7e0aa362968ede2c1c4cd7c'
  file: OneToN.sol
  line: 858
  has: uint256 transferable = min(amount, deposit_contract.balances(sender));
  says: claim pays up to the sender's current balance, with no withdraw delay
  for:
  - justification
- id: reg-open
  source: '0x8a32a0ab2cb19aedc7e0aa362968ede2c1c4cd7c'
  file: OneToN.sol
  lines:
  - 445
  - 465
  has: require(! deprecated, "this contract was deprecated");
  says: any caller registers as a service while the registry is not deprecated
  for:
  - justification
  - what
- id: reg-live
  call: '0x1f54a809480e5e6349f09aacad14ec94c92eecd9'
  fn: deprecated()(bool)
  is: 'false'
  says: this OneToN's service registry still accepts registrations
  for:
  - justification
  - what
- id: reg-price
  call: '0x1f54a809480e5e6349f09aacad14ec94c92eecd9'
  fn: currentPrice()(uint256)
  is: '166666666666667000000'
  says: a registration costs about 166.67 RDN at the block
  for:
  - notes
- id: reg-len
  call: '0x1f54a809480e5e6349f09aacad14ec94c92eecd9'
  fn: everMadeDepositsLen()(uint256)
  is: '1'
  says: one service has ever registered
  for:
  - what
- id: reg0
  call: '0x1f54a809480e5e6349f09aacad14ec94c92eecd9'
  fn: ever_made_deposits(uint256)(address)
  args:
  - '0'
  is: '0xe6a7de984AcE0A5fEEE1dD68524dec48E3f3B606'
  says: the one service that ever registered
  for:
  - what
- id: reg0-expired
  call: '0x1f54a809480e5e6349f09aacad14ec94c92eecd9'
  fn: service_valid_till(address)(uint256)
  args:
  - '0xe6a7de984AcE0A5fEEE1dD68524dec48E3f3B606'
  is: '1688905608'
  says: its registration ran out in July 2023
  for:
  - what
- id: configured-registry
  call: '0x8a32a0ab2cb19aedc7e0aa362968ede2c1c4cd7c'
  fn: service_registry_contract()(address)
  is: '0x1f54a809480e5e6349f09aacad14ec94c92eecd9'
  says: OneToN uses the service registry whose registration state is checked here
  for: [what, notes]
- id: team
  source: '0x8a32a0ab2cb19aedc7e0aa362968ede2c1c4cd7c'
  file: OneToN.sol
  line: 62
  has: Raiden Network
  says: the source names the Raiden Network
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
  pattern: PQ-15
reviews:
- who: r-8a32a0ab, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern/justification: IOUs are relied on by services and checked later; the user''s withdraw
    is delayed 100 blocks so services claim first, which is not a take-back, so the card should be PQ-15, not PQ-19;
    severity: no update path (not upgradeable, UserDeposit init once) and a service that delivered loses its payment:
    CRITICAL, not INFORMATIONAL; whose/title: the loss falls on the receiving services, not on users'' funds; action:
    users claiming first does not protect services from a deliberate mi (the card was edited after this answer)'
- who: reader-10, the reader who settled the row (also its author)
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Raiden OneToN (dormant: its one service''s registration ran out in 2023; its ServiceRegistry 0x1f54a809
    is not deprecated and registers anyone for about 167 RDN). claim() pays a registered service from a user''s
    deposit on an IOU the user signed. Moved from PQ-15 CRITICAL to PQ-19 signed-shortcut-lost, INFORMATIONAL, the
    same judgment as the lane''s OneToN rows 0xa35336f0 and 0x6a3b8b75: claim is public, sessions are keyed by receiver,
    so a user can already claim its whole deposit at once to a second registered address of its own. The refuter
    argued PQ-15 CRITICAL from the 100-block withdrawal delay alone and did not weigh that self-addressed claim,
    which the card''s ruled-out note and checks carry (claim-reg, self-key, bal, reg-open, reg-live). Correction:
    the justification now states that take-back instead of the direct withdrawal; resubmitted. whose (users) and
    the action (addressed to users before they migrate) kept, as for the sibling cards.'
- who: "reader-10"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block: claim needs ecrecover to equal the sender (OneToN.sol:851), and the user withdraws its own deposit (677-747); registration is open, so it is not PQ-15."
  claims: "452f2f67b5b17ece453bd167be3a0364fb1186aeab8693cf6a7e7817d1034a6b"
- who: "skylenet:T-01a25ad7-9948-701d-aed5-6bc66b39c13b, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OneToN.sol:38-41,843-865 requires the sender's ECDSA recovery; lines 677-747 preserve direct withdrawal, and pinned registry reads show registration can reopen the dormant IOU path."
  claims: "1c4a7561b870eb5f397c4ae4be8b9916fecbaf2aba063c210747a2b260fc702d"
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: Raiden's own deployment data lists this address as OneToN (raiden-network/raiden-contracts, raiden_contracts/d"
  claims: "1569800588ff4524713bf2b8de40ec347d3886d9194780c3d6271144324916d8"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: raiden-network: OneToN.sol:62 reads \"Raiden Network\"; all 24 checks and the header facts hold on the node"
  claims: "de435cb91dad36073f2ac43cea6166d6629daa02f58c8b8fe26e08c957f56876"
related: []
---

## What happens

This Raiden OneToN pays services from a user's deposit on IOUs the user signs; IOUs of a user whose account takes real code stop counting (an EIP-7702 delegation still works). The user still withdraws directly. It is dormant: its only service's registration ran out in 2023, but anyone can register.

## Evidence

- [claim](https://etherscan.io/address/0x8a32a0ab2cb19aedc7e0aa362968ede2c1c4cd7c#code) pays a registered service only when the IOU's ECDSA signature recovers to the user named as sender.
- [UserDeposit](https://etherscan.io/address/0x5c46Ebb801dD1423D43d2C75651529f8ce715228#code) holds 716 RDN of user deposits; a user withdraws its own 100 blocks after planning it.

## Reviewer notes

### Mechanism

claim (lines 829-868; bulkClaim does the same per IOU) requires the receiver to hold a current ServiceRegistry registration and the IOU to be unexpired, recovers the IOU signature with ECVerify.ecverify, which calls ecrecover and reverts on a zero result (lines 38-41), and requires the recovered address to equal the sender named in the call (line 851). It then moves min(amount, sender's balance) in UserDeposit 0x5c46ebb8 from sender to receiver (lines 858-865); that UserDeposit names this OneToN as its trusted claimer. Under EIP-8151 the recovery returns nothing once the sender's account has real code, so that user can no longer pay services by IOU. The user keeps its deposit: planWithdraw and withdraw act for msg.sender with a 100-block delay (lines 677-748), and no signature. At the block no receiver can claim: the registry's only ever registered service (0xe6a7de98) expired at timestamp 1688905608 (July 2023); the registry is not deprecated, so anyone can register again (166.67 RDN at the block).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: PQ-15 (a service's earned IOU voided by migration): the user can already take back what a service relies on without migrating. claim is public and only needs a registered receiver (line 839), a settled session is keyed by receiver (line 854), and the ServiceRegistry still registers anyone (deprecated() false, 166.67 RDN), so a user can claim its whole balance at once to a second registered address of its own; migrating adds nothing. Same reading as the confirmed card for the sibling deployment 0xa35336f0.
- Ruled out: an ERC-1271 or code-size path for a sender with code: ecverify and claim have none, and the runtime code holds no isValidSignature selector.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the available gas.
- Ruled out: the path being closed for good: the ServiceRegistry is not deprecated and deposit() registers any caller, so a service can register and claim again.
- Ruled out: the monitoring service contract 0xc46ccb30 that this UserDeposit also trusts is another address and not judged here.
- Team: Raiden's own deployment data lists this address as OneToN (raiden-network/raiden-contracts, raiden_contracts/data_0.40.0/deployment_services_mainnet.json line 44 at ce3d253c).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team name checked for #582.
