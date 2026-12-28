---
id: adminupgradeabilityproxy-fa120f80-signer-upgrade-only
format: 2
title: Subscription tickets stop if the ticket signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, subscribers lose the new or changed plan and can''t make it vouch.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa120f80e619318d24d7d46f35c4723aa6bbe7f6'
  name: SubscriptionETH
  code: verified
  code_url: https://etherscan.io/address/0x5f92a7a57d36008fb4af2583de2cf0b4b74c5519#code
  proxy_of: '0x5f92a7a57d36008fb4af2583de2cf0b4b74c5519'
  copies: 25
  family: c20329902318ddb453c320731bef4409
  upgradeable: 'yes'
  admin: '0x69cf20bc28fbc0632f95529e4410a0c2ba25402e'
value:
  usd: 701
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Before account 0x69cf…402e takes real code, use its proxy admin role to upgrade to code that can replace
  the ticket signer, then replace it.
evidence_level: source
checks:
- id: impl
  storage: '0xfa120f80e619318d24d7d46f35c4723aa6bbe7f6'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x5f92a7a57d36008fb4af2583de2cf0b4b74c5519'
  says: the proxy runs SubscriptionETH 0x5f92…5519
  for:
  - proxy_of
  - upgradeable
- id: admin
  storage: '0xfa120f80e619318d24d7d46f35c4723aa6bbe7f6'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: '0x69cf20bc28fbc0632f95529e4410a0c2ba25402e'
  says: the proxy's admin is 0x69cf…402e
  for:
  - action
  - admin
  - evidence-2
  - justification
  - upgradeable
- id: upgrade
  source: '0xfa120f80e619318d24d7d46f35c4723aa6bbe7f6'
  file: AdminUpgradeabilityProxy.sol
  lines:
  - 255
  - 256
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the admin can replace the implementation
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: tp
  call: '0xfa120f80e619318d24d7d46f35c4723aa6bbe7f6'
  fn: ticketProvider()(address)
  is: '0x69cf20bc28fbc0632f95529e4410a0c2ba25402e'
  says: the ticket signer is 0x69cf…402e, the same account as the admin
  for:
  - action
  - evidence-2
  - justification
- id: tpcode
  code: '0x69cf20bc28fbc0632f95529e4410a0c2ba25402e'
  is: empty
  says: the ticket signer has no code
  for:
  - evidence-2
- id: tpnonce
  nonce: '0x69cf20bc28fbc0632f95529e4410a0c2ba25402e'
  is: 0
  says: the ticket signer has never sent a transaction, so it is presumed live
  for:
  - evidence-2
- id: validate
  source: '0x5f92a7a57d36008fb4af2583de2cf0b4b74c5519'
  file: SubscriptionETH.sol
  lines:
  - 1062
  - 1063
  has: require(_ticketProvider == ticketProvider, "ticket signer is invalid");
  says: the call reverts unless the recovered signer is the stored ticket provider
  for:
  - evidence-1
  - what
- id: recover
  source: '0x5f92a7a57d36008fb4af2583de2cf0b4b74c5519'
  file: SubscriptionETH.sol
  line: 259
  has: return ecrecover(hash, v, r, s);
  says: the ticket signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: subscribe
  source: '0x5f92a7a57d36008fb4af2583de2cf0b4b74c5519'
  file: SubscriptionETH.sol
  lines:
  - 725
  - 732
  has: _validateTicket(_plan, _price, _ticketExpiration, _contractAddress, _signature);
  says: subscribe checks a ticket first; upgradePlan, downgradePlan and extendSubscription do the same
  for:
  - what
- id: initwrite
  source: '0x5f92a7a57d36008fb4af2583de2cf0b4b74c5519'
  file: SubscriptionETH.sol
  line: 721
  has: ticketProvider = _ticketProvider;
  says: initialize is the only writer of the ticket provider
  for:
  - action
  - what
- id: initializer
  source: '0x5f92a7a57d36008fb4af2583de2cf0b4b74c5519'
  file: SubscriptionETH.sol
  line: 716
  has: ) public initializer {
  says: initialize can run once
  for:
  - what
- id: unsub
  source: '0x5f92a7a57d36008fb4af2583de2cf0b4b74c5519'
  file: SubscriptionETH.sol
  lines:
  - 817
  - 821
  has: function unsubscribe() external {
  says: unsubscribe takes no ticket
  for:
  - what
- id: withdraw
  source: '0x5f92a7a57d36008fb4af2583de2cf0b4b74c5519'
  file: SubscriptionETH.sol
  lines:
  - 1037
  - 1040
  has: function withdraw() public {
  says: withdraw takes no ticket
  for:
  - what
- id: "who-sends"
  source: "0x5f92a7a57d36008fb4af2583de2cf0b4b74c5519"
  file: "SubscriptionETH.sol"
  line: 962
  has: "Subscription storage subscription = subscriptions[msg.sender];"
  says: "extendSubscription acts for its sender: subscribers send it with the signature"
  for:
  - what
  - justification
  - notes
- id: "whose-money"
  call: "0xfa120f80e619318d24d7d46f35c4723aa6bbe7f6"
  fn: "approximateIncome()(uint256)"
  is: "23571964749873160832"
  says: "the provider's unpaid income, 23.57 ETH, is more than the 0.39 ETH held"
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fa120f80, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Subscription proxy: new subscriptions, plan changes and extensions need a ticket signed by the
    ticket signer set once at setup; unsubscribe and withdraw need none. That signer is also the proxy admin and
    can upgrade before migrating. Re-rated HIGH to INFORMATIONAL, PQ-17, liveness. Refuter agreed with no objection.'
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: only new subscriptions, plan changes and extensions stop; unsubscribe and withdraw need no ticket; third-party holds (upgrade-only, subscribers send the ticket)."
  claims: "292bdbc573161c06f44c3f4af98111818b1ba7b45a80f70635527a7116405e61"
related: []
---

## What happens

This subscription contract takes a new subscription, a plan change or an extension only with a ticket its ticket signer signed with ECDSA. If that account takes real code, these calls revert until an upgrade, and subscribers can't make it vouch. Leaving needs no ticket.

## Evidence

- [_validateTicket](https://etherscan.io/address/0x5f92a7a57d36008fb4af2583de2cf0b4b74c5519#code) recovers the signer with ecrecover and reverts unless it is the stored ticket provider.
- The [ticket signer](https://etherscan.io/address/0x69cf20bc28fbc0632f95529e4410a0c2ba25402e) has no code and is also this proxy's admin, which can call upgradeTo.

## Reviewer notes

### Mechanism

The address is a ZeppelinOS AdminUpgradeabilityProxy: its implementation slot keccak('org.zeppelinos.proxy.implementation') holds SubscriptionETH 0x5f92…5519 and its admin slot holds 0x69cf…402e. subscribe, upgradePlan, downgradePlan and extendSubscription call _validateTicket, which requires the ticket to name this address and be unexpired, recovers the signer of the eth-signed hash of (plan, price, expiration, contract) with ecrecover (getSignerAddress, OpenZeppelin ECDSA.recover) and requires it to equal ticketProvider. ticketProvider is written only by initialize (initializer, non-zero required); no setter exists, so only an upgrade by the proxy admin replaces it. The admin is the same account as the ticket provider, an account without code, so it calls upgradeTo itself; a call by the admin works whatever code its account has. unsubscribe, withdraw and disableOldestSubsription need no ticket, so subscribers' refunds and the provider's income keep moving. Amended text: subscribers need the key's signature and lose the new or changed plan when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 25 addresses run this code.
- Ruled out: an ERC-1271 path for a ticket signer with code: _validateTicket has none (SubscriptionETH.sol lines 1053-1064).
- Ruled out: a setter for ticketProvider: it is written only at line 721 in initialize.
- Ruled out: a signature that others relied on before it is checked: the ticket is checked in the same call that uses it, so it is a quote, not a later re-check.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas.
- Ruled out: locked funds: unsubscribe (line 817) and withdraw (line 1037) need no ticket.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-07: header facts re-read after the tool learned the ZeppelinOS proxy slots: name is the implementation's (was the proxy's).
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-28: recorded whose money the contract holds (#6011).
