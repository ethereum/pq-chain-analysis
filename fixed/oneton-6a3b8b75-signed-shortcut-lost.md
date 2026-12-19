---
id: oneton-6a3b8b75-signed-shortcut-lost
format: 2
title: Raiden OneToN stops taking IOUs once a user's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A user who moves to real code can already pull its deposit back first, so migrating costs it nothing.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a3b8b754ade680068669815dd2542592cf14f04'
  name: OneToN
  project: raiden-network
  code: verified
  code_url: https://etherscan.io/address/0x6a3b8b754ade680068669815dd2542592cf14f04#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users moving to real code to withdraw via planWithdraw and withdraw before stopping signed IOUs.
evidence_level: source
checks:
- id: raiden
  source: '0x6a3b8b754ade680068669815dd2542592cf14f04'
  file: OneToN.sol
  line: 5
  has: Raiden Network
  says: the verified source is the Raiden Network's contracts
  for:
  - notes
  - project
- id: recover
  source: '0x6a3b8b754ade680068669815dd2542592cf14f04'
  file: OneToN.sol
  lines:
  - 754
  - 762
  has: require(addressFromSignature == sender, "Signature mismatch");
  says: claim recovers the IOU signature and requires it to be the sender's
  for:
  - evidence-1
  - what
- id: srv-match
  source: '0x6a3b8b754ade680068669815dd2542592cf14f04'
  file: OneToN.sol
  line: 762
  has: require(addressFromSignature == sender, "Signature mismatch");
  says: the recovered address must equal the sender named in the IOU
  for:
  - action
  - evidence-1
  - what
- id: ecrecover
  source: '0x6a3b8b754ade680068669815dd2542592cf14f04'
  file: OneToN.sol
  lines:
  - 672
  - 675
  has: signature_address = ecrecover(hash, v, r, s);
  says: the signature is recovered with the ecrecover precompile and a zero result reverts
  for:
  - action
  - what
- id: claim-public
  source: '0x6a3b8b754ade680068669815dd2542592cf14f04'
  file: OneToN.sol
  lines:
  - 739
  - 748
  has: public
  says: claim is public and takes the receiver as an argument
  for:
  - evidence-1
  - justification
- id: registered
  source: '0x6a3b8b754ade680068669815dd2542592cf14f04'
  file: OneToN.sol
  line: 750
  has: require(service_registry_contract.hasValidRegistration(receiver), "receiver not registered");
  says: a claim requires the receiver to hold a valid service registration
  for:
  - evidence-1
  - justification
  - what
- id: key
  source: '0x6a3b8b754ade680068669815dd2542592cf14f04'
  file: OneToN.sol
  line: 765
  has: bytes32 _key = keccak256(abi.encodePacked(receiver, sender, expiration_block));
  says: a settled session is keyed by receiver, sender and expiration block
  for:
  - justification
- id: pay
  source: '0x6a3b8b754ade680068669815dd2542592cf14f04'
  file: OneToN.sol
  lines:
  - 769
  - 776
  has: uint256 transferable = min(amount, deposit_contract.balances(sender));
  says: a valid claim moves up to the IOU amount from the sender's deposit to the receiver
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: sr-open
  source: '0x6a3b8b754ade680068669815dd2542592cf14f04'
  file: OneToN.sol
  lines:
  - 332
  - 362
  has: require(! deprecated, "this contract was deprecated");
  says: the registry's deposit registers any caller that pays the current price while it is not deprecated
  for:
  - evidence-2
  - justification
- id: sr-valid
  source: '0x6a3b8b754ade680068669815dd2542592cf14f04'
  file: OneToN.sol
  lines:
  - 385
  - 387
  has: return now < service_valid_till[_address];
  says: a registration is valid until its end time
  for:
  - evidence-2
  - justification
- id: srv-reg
  call: '0x6a3b8b754ade680068669815dd2542592cf14f04'
  fn: service_registry_contract()(address)
  is: '0x22d1e5d713f37238bfa15eebb2366da08a9d9534'
  says: OneToN asks this ServiceRegistry
  for:
  - evidence-2
  - what
- id: srlen
  call: '0x22d1e5d713f37238bfa15eebb2366da08a9d9534'
  fn: everMadeDepositsLen()(uint256)
  is: '0'
  says: no service has ever registered with the registry this OneToN asks
  for:
  - evidence-2
  - what
- id: srdep
  call: '0x22d1e5d713f37238bfa15eebb2366da08a9d9534'
  fn: deprecated()(bool)
  is: 'false'
  says: the registry is not deprecated, so services can still register
  for:
  - evidence-2
  - justification
- id: price
  call: '0x22d1e5d713f37238bfa15eebb2366da08a9d9534'
  fn: currentPrice()(uint256)
  is: '400000000000000000000'
  says: registering costs 400 RDN at the block
  for:
  - evidence-2
  - justification
- id: udonen
  call: '0x53cc1decdd7d452c8844a5f383e23ad479a1f614'
  fn: one_to_n_address()(address)
  is: '0x6a3b8b754ade680068669815dd2542592cf14f04'
  says: the UserDeposit trusts this OneToN to move deposits
  for:
  - evidence-3
- id: udep
  source: '0x6a3b8b754ade680068669815dd2542592cf14f04'
  file: OneToN.sol
  lines:
  - 507
  - 526
  has: require(token.transferFrom(msg.sender, address(this), added_deposit), "tokens didn't transfer");
  says: UserDeposit holds tokens deposited for users (beneficiaries)
  for:
  - whose
- id: udbal
  call: '0x255aa6df07540cb5d3d297f0d0d4d84cb52bc8e6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x53cc1decdd7d452c8844a5f383e23ad479a1f614'
  is: '24835603163581820510'
  says: the UserDeposit holds about 24.8 RDN of user deposits
  for:
  - evidence-3
- id: delay
  call: '0x53cc1decdd7d452c8844a5f383e23ad479a1f614'
  fn: withdraw_delay()(uint256)
  is: '100'
  says: a user's withdrawal waits 100 blocks after it is planned
  for:
  - evidence-3
- id: plan
  source: '0x6a3b8b754ade680068669815dd2542592cf14f04'
  file: OneToN.sol
  lines:
  - 559
  - 570
  has: 'withdraw_block: block.number + withdraw_delay'
  says: planWithdraw lets a user plan to withdraw its own deposit by a direct call
  for:
  - action
  - evidence-3
  - what
- id: withdraw
  source: '0x6a3b8b754ade680068669815dd2542592cf14f04'
  file: OneToN.sol
  lines:
  - 578
  - 595
  has: require(token.transfer(msg.sender, withdrawable), "tokens didn't transfer");
  says: withdraw sends the planned amount to the caller once the delay has passed, with no signature
  for:
  - action
  - evidence-3
  - what
- id: configured-deposit
  call: '0x6a3b8b754ade680068669815dd2542592cf14f04'
  fn: deposit_contract()(address)
  is: '0x53cc1decdd7d452c8844a5f383e23ad479a1f614'
  says: OneToN uses the UserDeposit whose direct withdrawal path is checked here
  for: [action, evidence-3, what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
  pattern: PQ-15
reviews:
- who: r-6a3b8b75, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-10, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Raiden OneToN (dormant: no service ever registered in its ServiceRegistry, which is not deprecated).
    claim() pays a registered service from a user''s deposit on an IOU the user signed. Moved from PQ-15 CRITICAL
    to PQ-19 signed-shortcut-lost, INFORMATIONAL. The first author kept PQ-15 on the 100-block withdrawal delay;
    before a refuter I sent it back (redo) to test every take-back path: claim() is public, sessions are keyed by
    receiver and the registry registers anyone (400 RDN), so a user can already claim its whole balance at once
    to a second address of its own; the user also withdraws directly (planWithdraw, withdraw). The second author
    wrote the notice with those checks; the refuter agreed with every part. Same judgment as the lane''s OneToN
    row 0xa35336f0.'
- who: "reader-10"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok: claim ecrecovers the IOU and requires the sender (OneToN.sol:672,762), no ERC-1271 path; planWithdraw/withdraw stay direct; registry open, 0 registered"
  claims: "d444b7e05edc18a83aaa5380ebd9a6bbf377bb881b55a0b4bbd1581401d781cb"
- who: "skylenet:T-01a25ad7-9948-701d-aed5-6bc66b39c13b, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OneToN.sol:672-675,739-776 requires ECDSA IOUs; lines 559-595 preserve direct withdrawal. Pinned reads show registration remains open with no past registrants; no duplicate is listed."
  claims: "58b17b8bc2329070d6ea82f57f697eb0008eaabd1ba41329ddca8c2044d81e5f"
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: OneToN.sol line 5 names the Raiden Network; the contract's creator 0xbbf11c2f...4c0f (Blockscout) is the depre"
  claims: "df37cef83b180eb71dbd42ddbf837e65411619043c417f83cbbc235112e165d5"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: raiden-network: OneToN.sol:5 reads \"Raiden Network\"; all 21 checks and the header facts hold on the node"
  claims: "511702e530f41e761d27883ab5aebfb80c659f980d4523b1d6b68dafd60f8474"
related: []
---

## What happens

OneToN pays a registered service from a Raiden user's deposit against an IOU the user signed. A user whose account takes real code can no longer sign IOUs; an EIP-7702 delegation still works, and direct withdrawal stays open. No service has ever registered.

## Evidence

- [claim](https://etherscan.io/address/0x6a3b8b754ade680068669815dd2542592cf14f04#code) recovers the IOU, requires the sender, and pays the registered receiver it names up to the sender's balance.
- The [registry](https://etherscan.io/address/0x6a3b8b754ade680068669815dd2542592cf14f04#code) it asks is not deprecated and registers anyone who pays 400 RDN; nobody has registered.
- The [UserDeposit](https://etherscan.io/address/0x53cc1decdd7d452c8844a5f383e23ad479a1f614#code) lets a user withdraw its own deposit after 100 blocks and holds 24.8 RDN.

## Reviewer notes

### Mechanism

claim (lines 739-779) is public and takes the sender and the receiver as arguments. It requires the receiver to hold a valid registration in the ServiceRegistry (line 750; hasValidRegistration, lines 385-387, only compares the registration's end with now) and the IOU not to be expired (line 751). It recovers the IOU with ecrecover (ECVerify, line 672) and requires the sender (line 762). The settled session is keyed by (receiver, sender, expiration_block) (line 765), and it moves min(amount, the sender's deposit balance) to the receiver (lines 769-776). The registry's deposit (lines 332-368) checks only that it is not deprecated and that the caller pays currentPrice (400 RDN at the block); it is not deprecated. So a sender can already sign an IOU for its whole balance to a second address of its own, register that address, and claim it at once; a service's later claim then pays nothing. Migrating adds nothing to what a service risks, so this is a migration notice. Under EIP-8151 a sender whose account has real code recovers nothing and its IOUs revert; the same user still leaves by planWithdraw and withdraw (UserDeposit lines 559-595, withdraw_delay 100 blocks) and can pay a service directly. No service has ever registered with this registry, so no claim can run at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: PQ-15 (a signature a service relies on, checked later): at the block the sender can take its balance back without migrating, by a self-addressed claim to a second registered address (registry open, not deprecated, price 400 RDN), so the service never holds an IOU it cannot lose.
- Ruled out: an ERC-1271 or code-size path for a sender with real code: claim and ecverify have none (lines 643-677, 739-779).
- Ruled out: a fixed gas amount to the precompile: the Solidity ecrecover builtin (0.5.4) forwards the remaining gas (line 672).
- Ruled out: a path closed for good: the registry is not deprecated and anyone can still register; its controller 0xbBF11c2f66E1887681C902095CEfB1018C854c0f (an account without code, nonce 44) could deprecate it.
- Ruled out: the monitoring service contract also moves deposits through its own signed messages; it is another address and another row.
- Team: OneToN.sol line 5 names the Raiden Network; the contract's creator 0xbbf11c2f...4c0f (Blockscout) is the deprecation executor in Raiden's own deployment data (raiden-network/raiden-contracts, raiden_contracts/data_0.37.0/deployment_mainnet.json line 35 at ce3d253c).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team name checked for #582.
