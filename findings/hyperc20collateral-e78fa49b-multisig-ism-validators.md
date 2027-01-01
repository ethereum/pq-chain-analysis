---
id: hyperc20collateral-e78fa49b-multisig-ism-validators
format: 2
title: Hyperlane USDT warp route pays out on three forgeable domain-1983 keys
status: candidate
severity: MEDIUM
justification: Forging two validators' keys and the relayer's key releases the collateral; fixing it needs the owner and the relayer.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26737400
contract:
  address: "0xe78fa49be021e533cd8f6e10931b796d89cd80dd"
  name: "HypERC20Collateral"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe78fa49be021e533cd8f6e10931b796d89cd80dd#code
  proxy_of: "0x74726d5d0d370eeffbf38295564bef6902593bc1"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xad253da53009a4f52c79d752e87b8347627d85be"
value:
  usd: 299286
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Point domain-1983's module at a PQ verifier and have the relayer migrate its key once possible, or stop accepting domain-1983 transfers.
evidence_level: source
checks:
- id: token
  call: '0xe78fa49be021e533cd8f6e10931b796d89cd80dd'
  fn: wrappedToken()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the route's collateral token is USDT
  for:
  - what
  - evidence-3
- id: symbol
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: symbol()(string)
  is: USDT
  says: the token is USDT
  for:
  - evidence-3
- id: balance
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe78fa49be021e533cd8f6e10931b796d89cd80dd'
  is: 299582645661
  says: the route holds about 299,583 USDT
  for:
  - what
  - whose
  - evidence-3
- id: router-1983
  call: '0xe78fa49be021e533cd8f6e10931b796d89cd80dd'
  fn: routers(uint32)(bytes32)
  args:
  - '1983'
  is: '0x00000000000000000000000059973ae98d340ca0577ed92502402e82e987ba2e'
  says: the route has a router enrolled on domain 1983, so it accepts transfers from it
  for:
  - what
  - evidence-1
  - notes
- id: handle
  source: '0x74726d5d0d370eeffbf38295564bef6902593bc1'
  file: Router.sol
  line: 101
  has: ) external payable virtual override onlyMailbox {
  says: the route acts only on a message the Mailbox delivers
  for:
  - what
  - evidence-1
- id: release
  source: '0x74726d5d0d370eeffbf38295564bef6902593bc1'
  file: HypERC20Collateral.sol
  line: 112
  has: wrappedToken._transferTo(_recipient, _amount);
  says: a received transfer pays the collateral to the recipient in the message
  for:
  - what
  - evidence-1
  - justification
- id: release-lib
  source: '0x74726d5d0d370eeffbf38295564bef6902593bc1'
  file: TokenCollateral.sol
  lines:
  - 55
  - 60
  has: IERC20 token, address _recipient, uint256 _amount ) internal { token.safeTransfer(_recipient, _amount);
  says: the library sends the token to the recipient
  for:
  - what
  - evidence-1
- id: mailbox
  call: '0xe78fa49be021e533cd8f6e10931b796d89cd80dd'
  fn: mailbox()(address)
  is: '0x90f5ffc163f909809f905a2fbff43e4a4a2f43a0'
  says: the route takes messages from the Mailbox 0x90f5ffc1
  for:
  - what
  - evidence-1
- id: mailbox-impl
  storage: '0x90f5ffc163f909809f905a2fbff43e4a4a2f43a0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ed3c1999e96e850568a08c06554825d9915647e4'
  says: the Mailbox proxy's implementation is 0xed3c1999, whose source backs the Mailbox checks
  for:
  - what
  - evidence-1
  - evidence-2
- id: process
  source: '0xed3c1999e96e850568a08c06554825d9915647e4'
  file: contracts/Mailbox.sol
  line: 236
  has: ism.verify(_metadata, _message),
  says: the Mailbox delivers a message only after the recipient's security module verifies it
  for:
  - what
  - evidence-2
- id: delivery-order
  source: '0xed3c1999e96e850568a08c06554825d9915647e4'
  file: contracts/Mailbox.sol
  line: 225
  has: deliveries[_id] = Delivery({
  says: the Mailbox records the delivering account before it calls verify
  for:
  - notes
- id: ism
  call: '0xe78fa49be021e533cd8f6e10931b796d89cd80dd'
  fn: interchainSecurityModule()(address)
  is: '0x32d749490f72ea5f547f0668085c2d12867b01c0'
  says: the route's own security module is 0x32d74949
  for:
  - what
  - evidence-2
- id: ism-type
  call: '0x32d749490f72ea5f547f0668085c2d12867b01c0'
  fn: moduleType()(uint8)
  is: 2
  says: that module is an aggregation module
  for:
  - what
  - evidence-2
- id: agg
  call: '0x32d749490f72ea5f547f0668085c2d12867b01c0'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000007bf00000000000000000000000059973ae98d340ca0577ed92502402e82e987ba2e00000001000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd'
  is:
  - - '0x073f3229299f0bb0cbacdc76e2dd5dd1cac28bb4'
    - '0x532071c12e05c7b7ec8e2b648d225de48b63abc8'
    - '0x74615bbd0416b5b17b5225a3f9ce2de560b94238'
    - '0xbc8b8846884711ce17a41eae9e0fb60b5e7da7c5'
    - '0x8889ca7da10f30c548ab4bdaa6df610781bd2bbf'
  - 5
  says: 'for a domain-1983 message it needs all 5 of: 0x073f3229, 0x532071c1, 0x74615bbd, 0xbc8b8846, 0x8889ca7d'
  for:
  - what
  - evidence-2
- id: validators
  call: '0x532071c12e05c7b7ec8e2b648d225de48b63abc8'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000007bf00000000000000000000000059973ae98d340ca0577ed92502402e82e987ba2e00000001000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd'
  is:
  - - '0x1eab724985f60b37938422c5a6ddad28e517c0d1'
    - '0x20e3c4203ffcdf9314575e4210dbece68cbb2aff'
    - '0x31c79d6aaae68e4d06e57504b19058396785c3c5'
  - 2
  says: the message-id multisig module needs 2 of its 3 validators
  for:
  - what
  - evidence-2
  - justification
- id: validators-type
  call: '0x532071c12e05c7b7ec8e2b648d225de48b63abc8'
  fn: moduleType()(uint8)
  is: 5
  says: that module is a message-id multisig module
  for:
  - evidence-2
- id: module-impl
  bytecode: '0x532071c12e05c7b7ec8e2b648d225de48b63abc8'
  has: 'aefde662d985da17ca8bd04de0b0b0f80bff54d7'
  says: the multisig module's code is a proxy to 0xaefde662, whose source is not verified
  for:
  - notes
- id: recover-const
  bytecode: '0xaefde662d985da17ca8bd04de0b0b0f80bff54d7'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: that code carries ECDSA's upper bound on a signature's s
  for:
  - notes
- id: recover-live
  call: '0x532071c12e05c7b7ec8e2b648d225de48b63abc8'
  data: '0xf7e83aee0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000c400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111111111111111111111111111111ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff1b1111111111111111111111111111111111111111111111111111111111111111ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff1b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005d0300000001000007bf000000000000000000000000000000000000000059973ae98d340ca0577ed92502402e82e987ba2e000000010000000000000000000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd000000'
  reverts_with: "ECDSA: invalid signature 's' value"
  says: the multisig module, given two signatures whose s is too high, fails inside ECDSA's own recovery
  for:
  - what
  - evidence-2
  - justification
- id: relayer
  call: '0x073f3229299f0bb0cbacdc76e2dd5dd1cac28bb4'
  fn: trustedRelayer()(address)
  is: '0xcad7d3dd0cf13b1d884ee0f0c98616169fc62102'
  says: the trusted-relayer module requires delivery from 0xcad7d3dd
  for:
  - what
  - justification
  - evidence-2
  - notes
- id: relayer-mailbox
  call: '0x073f3229299f0bb0cbacdc76e2dd5dd1cac28bb4'
  fn: mailbox()(address)
  is: '0x90f5ffc163f909809f905a2fbff43e4a4a2f43a0'
  says: the trusted-relayer module reads the route's Mailbox
  for:
  - notes
- id: relayer-verify
  source: '0x073f3229299f0bb0cbacdc76e2dd5dd1cac28bb4'
  file: contracts/isms/TrustedRelayerIsm.sol
  line: 35
  has: return mailbox.processor(message.id()) == trustedRelayer;
  says: the trusted-relayer module passes a message only when the Mailbox recorded the trusted relayer as its deliverer
  for:
  - evidence-2
  - notes
- id: relayer-code
  code: '0xcad7d3dd0cf13b1d884ee0f0c98616169fc62102'
  is: empty
  says: the trusted relayer is an externally owned account
  for:
  - justification
  - notes
- id: relayer-nonce
  nonce: '0xcad7d3dd0cf13b1d884ee0f0c98616169fc62102'
  min: 18
  says: the trusted relayer has sent transactions, so its signing key is on chain like any other account's
  for:
  - what
  - justification
- id: pause
  call: '0x74615bbd0416b5b17b5225a3f9ce2de560b94238'
  fn: paused()(bool)
  is: false
  says: the pausable module is not paused, so it passes
  for:
  - notes
- id: pause-gate
  source: '0x74615bbd0416b5b17b5225a3f9ce2de560b94238'
  file: contracts/isms/PausableIsm.sol
  line: 31
  has: ') external view whenNotPaused returns (bool) {'
  says: the pausable module refuses only while paused
  for:
  - notes
- id: blacklist
  source: '0x8889ca7da10f30c548ab4bdaa6df610781bd2bbf'
  file: contracts/isms/BlacklistIsm.sol
  line: 45
  has: return !blacklistedIds[_message.id()];
  says: the blacklist module rejects only message IDs its owner has blacklisted
  for:
  - notes
- id: rate-capacity
  call: '0xbc8b8846884711ce17a41eae9e0fb60b5e7da7c5'
  fn: maxCapacity()(uint256)
  is: 49999939200
  says: the fifth module, whose source is not verified, answers a capacity of 49,999.94 USDT
  for:
  - notes
- id: rate-recipient
  call: '0xbc8b8846884711ce17a41eae9e0fb60b5e7da7c5'
  fn: recipient()(address)
  is: '0xe78fa49be021e533cd8f6e10931b796d89cd80dd'
  says: and names this route as its recipient
  for:
  - notes
- id: rate-owner
  call: '0xbc8b8846884711ce17a41eae9e0fb60b5e7da7c5'
  fn: owner()(address)
  is: '0x3ea04c1cddebf600da09e6fe0654835f27258f30'
  says: the route's owner Safe owns it
  for:
  - notes
- id: owner
  call: '0xe78fa49be021e533cd8f6e10931b796d89cd80dd'
  fn: owner()(address)
  is: '0x3ea04c1cddebf600da09e6fe0654835f27258f30'
  says: the route's owner 0x3ea04c1c can set its security module
  for:
  - action
  - notes
- id: set-ism
  source: '0x74726d5d0d370eeffbf38295564bef6902593bc1'
  file: MailboxClient.sol
  line: 101
  has: function setInterchainSecurityModule(
  says: the owner can point the route at another security module
  for:
  - action
  - notes
- id: admin-slot
  storage: '0xe78fa49be021e533cd8f6e10931b796d89cd80dd'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000ad253da53009a4f52c79d752e87b8347627d85be'
  says: the proxy's admin is 0xad253da5
  for:
  - notes
- id: admin-owner
  call: '0xad253da53009a4f52c79d752e87b8347627d85be'
  fn: owner()(address)
  is: '0x3ea04c1cddebf600da09e6fe0654835f27258f30'
  says: the proxy admin is owned by 0x3ea04c1c, the route's owner
  for:
  - notes
- id: owner-threshold
  call: '0x3ea04c1cddebf600da09e6fe0654835f27258f30'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner 0x3ea04c1c is a Safe that needs 3 signatures
  for:
  - notes
- id: safe-owners
  call: '0x3ea04c1cddebf600da09e6fe0654835f27258f30'
  fn: getOwners()(address[])
  is:
  - '0x1cf8058e4728baec53f14eae626ad0c0ac1a21b1'
  - '0x3acae3fdff34b959040fc33ae05c88709fbe3df4'
  - '0x7b71d2373d922b41c3a87576ef4befd6612e0824'
  - '0x78cda5b66fd05a24693ec52a12f1589dbaf4ea06'
  says: the owner Safe has 4 signers, confirming its 3-of-4 threshold
  for:
  - notes
- id: rate-full
  call: "0xbc8b8846884711ce17a41eae9e0fb60b5e7da7c5"
  from: "0x90f5ffc163f909809f905a2fbff43e4a4a2f43a0"
  data: "0xf7e83aee000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008d0300000001000007bf00000000000000000000000059973ae98d340ca0577ed92502402e82e987ba2e00000001000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd00000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000000000000000000000000000000000000ba43a868000000000000000000000000000000000000000"
  override:
    "0x90f5ffc163f909809f905a2fbff43e4a4a2f43a0":
      code: "0x600160005260206000f3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with the Mailbox answering that the message is delivered, the fifth module passes a release of its whole capacity, 49,999.94 USDT"
  for: [what, notes]
- id: rate-over
  call: "0xbc8b8846884711ce17a41eae9e0fb60b5e7da7c5"
  from: "0x90f5ffc163f909809f905a2fbff43e4a4a2f43a0"
  data: "0xf7e83aee000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008d0300000001000007bf00000000000000000000000059973ae98d340ca0577ed92502402e82e987ba2e00000001000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd00000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000000000000000000000000000000000000ba43a868100000000000000000000000000000000000000"
  override:
    "0x90f5ffc163f909809f905a2fbff43e4a4a2f43a0":
      code: "0x600160005260206000f3"
  reverts_with: "RateLimitExceeded"
  says: "one unit more is refused"
  for: [what, notes]
- id: rate-day
  call: "0xbc8b8846884711ce17a41eae9e0fb60b5e7da7c5"
  fn: DURATION()(uint256)
  is: 86400
  says: "the capacity refills over one day"
  for: [what, notes]
- id: rate-refill
  call: "0xbc8b8846884711ce17a41eae9e0fb60b5e7da7c5"
  fn: refillRate()(uint256)
  is: 578703
  says: "at 0.578703 USDT a second"
  for: [notes]
sources:
- who: "parithosh:01a25f3a-cd7a"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: Mailbox delivery (impl slot 0x7b4d881c), 3-of-3 aggregation with 2-of-2 ECDSA validators (recover), TrustedRelayerIsm EOA relayer (nonce 299972), live and unpaused, owner Safe 3-of-4."
  claims: "e64f25d8f23513458df3c79d5075dba9cda5b6624ef7c30da7aa6999193359e3"
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: 3-of-3 ISM with 2-of-2 ECDSA validators (Mailbox.sol, AbstractMultisigIsm.sol:87) plus EOA TrustedRelayerIsm; USDT 307,031 held; liveness stated (enrolled router, unpaused)."
  claims: "019bacfb957333eff83027c286edba2b6c326499bd26fa6b1ad0f8bdc2138ee8"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The new runs settle the cap: with a stubbed Mailbox the rate module passes 49,999.94 USDT and refuses one unit more (rate-full, rate-over); it refills over 86,400 s, so about five days. MEDIUM holds."
  claims: "683088d3bc8a69356a79f9ee6cfa0ac60b28ba456f7c24ac0733b1fb24b5e240"
related: []
---
## What happens

This Hyperlane warp route holds about 299,583 USDT. A forged domain-1983 transfer needs three ECDSA keys: two of its three validators' signatures and the trusted relayer's key to deliver it. A rate limit lets it take at most 49,999.94 USDT a day, so the whole balance in about five days.

## Evidence

- The [route](https://etherscan.io/address/0x74726d5d0d370eeffbf38295564bef6902593bc1#code) pays its collateral to the recipient in a message the [Mailbox](https://etherscan.io/address/0xed3c1999e96e850568a08c06554825d9915647e4#code) delivers, and has a router enrolled on domain 1983.
- For a domain-1983 message its security module needs all five of its modules, among them a [multisig module](https://etherscan.io/address/0x532071c12e05c7b7ec8e2b648d225de48b63abc8#code) needing 2 of 3 validators' signatures and a TrustedRelayerIsm needing the relayer's delivery.
- It holds about 299,583 [USDT](https://etherscan.io/token/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0xe78fa49be021e533cd8f6e10931b796d89cd80dd).

## Reviewer notes

### Mechanism

Mailbox.process records deliveries[_id] with msg.sender (line 225), requires ism.verify (236), then calls handle. Router.handle is onlyMailbox; HypERC20Collateral._transferTo pays the decoded recipient and amount. The route's module 0x32d74949 is an aggregation needing all five of: TrustedRelayerIsm 0x073f3229 (delivery from 0xcad7d3dd, an EOA), the message-id multisig 0x532071c1 (2 of 3 validators: 0x1eab7249, 0x20e3c420, 0x31c79d6a), PausableIsm 0x74615bbd (not paused), BlacklistIsm 0x8889ca7d (message-ID blacklist) and 0xbc8b8846, a rate limit whose source is not verified. It limits releases to 49,999.94 USDT, refilling over a day, so the whole balance takes about five days. The multisig module's code is unverified; a high-s signature fails inside ECDSA's recovery, so it recovers validator signatures with ECDSA. A forger with two validator keys and the relayer's key signs a checkpoint and delivers it.

### Checks

- Read with a dummy domain-1983 message: version 3, origin 1983, sender the enrolled router, recipient the route.
- eth_getCode at block 26,737,400: 2,882 bytes; implementation 0x74726d5d (HypERC20Collateral, verified); admin 0xad253da5, owned by the route's owner 0x3ea04c1c, a 3-of-4 Safe.
- value at block 26,737,400: 0.00 ETH + 1 priced token = $299,286.
- 0xbc8b8846 run with the Mailbox's code replaced to answer delivered: 49,999.94 USDT passes, one unit more reverts with RateLimitExceeded (rate-full, rate-over).
- Rated MEDIUM: the owner can swap the module once a PQ one exists, but the TrustedRelayerIsm leg also needs the relayer to migrate its own key; fixing it needs both parties, not one operator.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: judgment and checks written (parithosh:01a25f3a-cd7a).
- 2026-12-12: #1973: second reader re-read the card against the node: corrected the message-id module's implementation (module-impl), made the relayer's key the third forgeable key (relayer-nonce), added mailbox-impl, safe-owners and the liveness bullet; MEDIUM stands.
- 2026-12-12: #1973: confirmed after an independent reviewer pass (second reader; not the finder).
- 2026-12-29: #6492: the route was upgraded at block 26,718,179 to 0x74726d5d, with a new Mailbox 0x90f5ffc1 and security module 0x32d74949 (2-of-3 validators, a new relayer, a fifth module with no verified source). Re-read at block 26,737,400; MEDIUM kept; back to candidate with one question.
- 2026-12-29: #6503: the fifth module is a daily rate limit of 49,999.94 USDT (parithosh's run of its verify); the question is closed. Value stays what the route holds; MEDIUM kept.
