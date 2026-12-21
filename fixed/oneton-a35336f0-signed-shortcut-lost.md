---
id: oneton-a35336f0-signed-shortcut-lost
format: 2
title: Raiden OneToN IOUs stop counting for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a user moves its account to real code; the user still withdraws its deposit directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa35336f004c52d6fd6cc37b1ac1fa2312a3d718c'
  name: OneToN
  project: raiden-network
  code: verified
  code_url: https://etherscan.io/address/0xa35336f004c52d6fd6cc37b1ac1fa2312a3d718c#code
  copies: 3
  family: 9771592f13a8f4531b815a5a9700aa4f
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell users to let services claim their IOUs and withdraw the rest of their deposit before moving an account
  to real code.
evidence_level: source
checks:
- id: raiden
  source: '0xa35336f004c52d6fd6cc37b1ac1fa2312a3d718c'
  file: OneToN.sol
  line: 5
  has: Utils contract for various helpers used by the Raiden Network smart
  says: the verified source is Raiden Network's
  for:
  - what
- id: recover
  source: '0xa35336f004c52d6fd6cc37b1ac1fa2312a3d718c'
  file: OneToN.sol
  line: 663
  has: signature_address = ecrecover(hash, v, r, s);
  says: the IOU signature is recovered with ecrecover
  for:
  - justification
  - what
- id: nonzero
  source: '0xa35336f004c52d6fd6cc37b1ac1fa2312a3d718c'
  file: OneToN.sol
  line: 666
  has: require(signature_address != address(0x0));
  says: an empty recovery reverts the claim
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xa35336f004c52d6fd6cc37b1ac1fa2312a3d718c'
  file: OneToN.sol
  lines:
  - 741
  - 753
  has: require(addressFromSignature == sender, "Signature mismatch");
  says: claim requires the recovered address to be the IOU's sender
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xa35336f004c52d6fd6cc37b1ac1fa2312a3d718c'
  file: OneToN.sol
  lines:
  - 760
  - 767
  has: require(deposit_contract.transfer(sender, receiver, transferable), "deposit did not transfer");
  says: a valid claim moves the sender's deposit to the receiver
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xa35336f004c52d6fd6cc37b1ac1fa2312a3d718c'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the runtime code
  for:
  - notes
- id: claim-public
  source: '0xa35336f004c52d6fd6cc37b1ac1fa2312a3d718c'
  file: OneToN.sol
  lines:
  - 730
  - 741
  has: require(service_registry_contract.hasValidRegistration(receiver), "receiver not registered");
  says: claim is public, checks no caller, and only needs the receiver to be registered
  for:
  - notes
- id: self-key
  source: '0xa35336f004c52d6fd6cc37b1ac1fa2312a3d718c'
  file: OneToN.sol
  line: 756
  has: bytes32 _key = keccak256(abi.encodePacked(receiver, sender, expiration_block));
  says: a settled session is per receiver
  for:
  - notes
- id: bal
  source: '0xa35336f004c52d6fd6cc37b1ac1fa2312a3d718c'
  file: OneToN.sol
  lines:
  - 753
  - 767
  has: uint256 transferable = min(amount, deposit_contract.balances(sender));
  says: claim pays at most the sender's current balance, with no withdraw delay
  for:
  - notes
- id: reg-open
  source: '0xa35336f004c52d6fd6cc37b1ac1fa2312a3d718c'
  file: OneToN.sol
  lines:
  - 323
  - 324
  has: require(! deprecated, "this contract was deprecated");
  says: anyone may register as a service while the registry is not deprecated
  for:
  - notes
- id: reg-live
  call: '0xe614fb95969689afd12e6d316def045fc72260f1'
  fn: deprecated()(bool)
  is: false
  says: this OneToN's service registry still accepts registrations
  for:
  - notes
- id: reg-price
  call: '0xe614fb95969689afd12e6d316def045fc72260f1'
  fn: currentPrice()(uint256)
  is: 400000000000000000000
  says: a registration costs 400 RDN at the block
  for:
  - notes
- id: ud
  call: '0xa35336f004c52d6fd6cc37b1ac1fa2312a3d718c'
  fn: deposit_contract()(address)
  is: '0x313fb8b6fa2daed3acf3572b480b4a5b969e2f1d'
  says: the UserDeposit this OneToN pays from
  for:
  - what
- id: ud-unset
  call: '0x313fb8b6fa2daed3acf3572b480b4a5b969e2f1d'
  fn: one_to_n_address()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the UserDeposit has no OneToN set
  for:
  - evidence-2
  - what
- id: msc-unset
  call: '0x313fb8b6fa2daed3acf3572b480b4a5b969e2f1d'
  fn: msc_address()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'the UserDeposit has no monitoring contract set either: init never ran'
  for:
  - what
- id: ud-empty
  call: '0x313fb8b6fa2daed3acf3572b480b4a5b969e2f1d'
  fn: whole_balance()(uint256)
  is: 0
  says: the UserDeposit holds no deposits
  for:
  - what
- id: init-open
  source: '0x313fb8b6fa2daed3acf3572b480b4a5b969e2f1d'
  file: UserDeposit.sol
  lines:
  - 142
  - 157
  has: require(msc_address == address(0x0) && one_to_n_address == address(0x0), "already initialized");
  says: 'init is external with no caller check: anyone sets the trusted contracts while none is set'
  for:
  - what
- id: credit
  source: '0x313fb8b6fa2daed3acf3572b480b4a5b969e2f1d'
  file: UserDeposit.sol
  line: 174
  has: balances[beneficiary] += added_deposit;
  says: deposits are credited to the user they are made for
  for:
  - whose
- id: plan
  source: '0x313fb8b6fa2daed3acf3572b480b4a5b969e2f1d'
  file: UserDeposit.sol
  lines:
  - 218
  - 226
  has: require(balances[msg.sender] >= amount, "withdrawing too much");
  says: planWithdraw plans a withdrawal of the caller's own balance, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw-direct
  source: '0x313fb8b6fa2daed3acf3572b480b4a5b969e2f1d'
  file: UserDeposit.sol
  lines:
  - 237
  - 253
  has: require(token.transfer(msg.sender, withdrawable), "tokens didn't transfer");
  says: withdraw pays the caller its own planned balance once the delay has passed, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: delay
  call: '0x313fb8b6fa2daed3acf3572b480b4a5b969e2f1d'
  fn: withdraw_delay()(uint256)
  is: 100
  says: a withdrawal waits 100 blocks after it is planned
  for:
  - evidence-2
- id: team
  source: '0xa35336f004c52d6fd6cc37b1ac1fa2312a3d718c'
  file: OneToN.sol
  line: 5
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
- who: r-a35336f0-2, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-15, not PQ-19: the IOU is a voucher a service holds and claim redeems later; withdraw
    is the sender''s take-back, not the same act; severity: rated under voided-by-migration (no admin, OneToN immutable:
    CRITICAL by the table), not INFORMATIONAL; dormancy and $0 do not lower it; justification: migrating voids outstanding
    IOUs at once, while a withdrawal waits 100 blocks in which claim still pays the receiver; action: address the
    receiving services and the team (fixed OneToN, init still'
- who: reader-10, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Raiden OneToN (a dormant deployment: its UserDeposit 0x313fb8b6 was never initialized, holds nothing,
    and init has no caller check). claim() pays a registered service from a user''s deposit on an IOU the user signed.
    Moved from PQ-15 CRITICAL to PQ-19 signed-shortcut-lost, INFORMATIONAL. Judgment between two refuters: the first
    author''s PQ-15 card drew the first refuter''s objection that the user can already take back what a service
    relies on without migrating (patterns.md, Choosing between patterns, step 2): claim() is public, a settled session
    is keyed by receiver, and this OneToN''s ServiceRegistry still registers anyone (deprecated() false, 400 RDN),
    so a user can claim its whole balance at once to a second registered address of its own and a service''s later
    claim pays nothing. I sent it back (redo); the second author wrote the PQ-19 notice with those checks (claim-public,
    self-key, bal, reg-open, reg-live, reg-price) and the user''s direct withdraw (planWithdraw, withdraw after
    100 blocks). The second refuter argued PQ-15 CRITICAL on the 100-block withdrawal delay, but did not address
    the self-addressed claim, which needs no delay; I kept the notice. The study lead may weigh the registration
    cost (400 RDN, refundable deposit) as a reason to treat it as PQ-15 instead.'
- who: "reader-10"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds: claim needs ecrecover to equal sender (OneToN.sol:663-753), no 1271, UserDeposit planWithdraw/withdraw act for msg.sender; no other card for this address"
  claims: "2939cea74f6501a403af214259ab15631cf47f73450e24f2e5930d2d32a1f889"
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: OneToN.sol line 5 names the Raiden Network; the contract's creator 0xbbf11c2f...4c0f (Blockscout) is the depre"
  claims: "1c319f33f43b4c54bfc25d23d709482fa984706e089ab9f0e5e50941771f97d3"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: raiden-network: OneToN.sol:5 reads \"Raiden Network\"; all 22 checks and the header facts hold on the node"
  claims: "b2de9505b92ac218ca6c73b936584752180606057fdcadeca8dbe2cf53169ea2"
related: []
---

## What happens

This Raiden OneToN pays services from a user's deposit on IOUs the user signs; IOUs of a user whose account takes real code stop counting (an EIP-7702 delegation still works). The user still withdraws directly. It is dormant: its deposit contract was never set up, but anyone can set it up.

## Evidence

- [claim](https://etherscan.io/address/0xa35336f004c52d6fd6cc37b1ac1fa2312a3d718c#code) pays a service only when the IOU's ECDSA signature recovers to the user named as sender.
- [UserDeposit](https://etherscan.io/address/0x313fB8b6fA2DaEd3ACf3572B480B4A5B969E2f1d#code) lets a user withdraw its own deposit directly, 100 blocks after planning it; it has no OneToN set.

## Reviewer notes

### Mechanism

claim (OneToN.sol, lines 730-770; bulkClaim does the same per IOU) requires the receiver to hold a current registration in the ServiceRegistry and the IOU to be unexpired, recovers the IOU signature with ECVerify.ecverify, which calls ecrecover and reverts on a zero result (lines 655-669), and requires the recovered address to equal the sender named in the call (line 753). It then moves min(amount, sender's balance) in UserDeposit from sender to receiver (lines 760-767). Under EIP-8151 the recovery returns nothing once the sender's account has real code, so that user can no longer pay services by IOU. The same user keeps its deposit: UserDeposit.planWithdraw and withdraw act for msg.sender, with a 100-block delay (UserDeposit.sol lines 218-253), so a direct call still takes the deposit out. Dormant at the block: UserDeposit's one_to_n_address and msc_address are zero (init never ran) and it holds nothing; init is external with no caller check, so anyone can initialize it, and the team cannot keep it uninitialized.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: PQ-15 (a service's earned IOU voided by migration): at the block the user can already take back what a service relies on without migrating. claim is public and only needs a registered receiver (lines 730-741), a settled session is keyed by receiver (line 756), and the ServiceRegistry is not deprecated (registration 400 RDN), so a user can claim its whole balance to a second registered address of its own; migrating adds nothing.
- Ruled out: an ERC-1271 or code-size path for a sender with code: ecverify and claim have none, and the runtime code holds no isValidSignature selector.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the available gas.
- Ruled out: the path being closed for good: UserDeposit.init has no caller check and nothing is set, and the ServiceRegistry still registers, so anyone can start the deployment.
- Team: OneToN.sol line 5 names the Raiden Network; the contract's creator 0xbbf11c2f...4c0f (Blockscout) is the deprecation executor in Raiden's own deployment data (raiden-network/raiden-contracts, raiden_contracts/data_0.37.0/deployment_mainnet.json line 35 at ce3d253c).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team name checked for #582.
