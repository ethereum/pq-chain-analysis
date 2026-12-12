---
id: hyperc20collateral-e78fa49b-multisig-ism-validators
format: 2
title: Hyperlane USDT warp route pays out on three forgeable domain-1983 keys
status: confirmed
severity: MEDIUM
justification: Forging both validators' keys and the relayer's key releases the collateral; fixing it needs the owner and the relayer.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xe78fa49be021e533cd8f6e10931b796d89cd80dd"
  name: "HypERC20Collateral"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe78fa49be021e533cd8f6e10931b796d89cd80dd#code
  proxy_of: "0x821d321297972bb51386fbd9c16ce45fdde88b8b"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xad253da53009a4f52c79d752e87b8347627d85be"
value:
  usd: 306845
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
  is: 307031230509
  says: the route holds about 307,031 USDT
  for:
  - what
  - whose
  - evidence-3
- id: mailbox
  call: '0xe78fa49be021e533cd8f6e10931b796d89cd80dd'
  fn: mailbox()(address)
  is: '0xc005dc82818d67af737725bd4bf75435d065d239'
  says: the route takes messages from Hyperlane's Mailbox
  for:
  - what
  - evidence-1
- id: mailbox-impl
  storage: '0xc005dc82818d67af737725bd4bf75435d065d239'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000007b4d881c122a5e61adcffb56a2e3ce9927d53455'
  says: the Mailbox proxy's implementation is 0x7b4d881c, the address whose source backs the Mailbox evidence and checks
  for:
  - what
  - evidence-1
  - evidence-2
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
  source: '0x821d321297972bb51386fbd9c16ce45fdde88b8b'
  file: Router.sol
  line: 101
  has: ) external payable virtual override onlyMailbox {
  says: the route acts only on a message the Mailbox delivers
  for:
  - what
  - evidence-1
- id: release
  source: '0x821d321297972bb51386fbd9c16ce45fdde88b8b'
  file: HypERC20Collateral.sol
  line: 112
  has: wrappedToken._transferTo(_recipient, _amount);
  says: a received transfer pays the collateral to the recipient in the message
  for:
  - what
  - evidence-1
  - justification
- id: release-lib
  source: '0x821d321297972bb51386fbd9c16ce45fdde88b8b'
  file: TokenCollateral.sol
  lines:
  - 55
  - 60
  has: IERC20 token, address _recipient, uint256 _amount ) internal { token.safeTransfer(_recipient, _amount);
  says: the library sends the token to the recipient
  for:
  - what
  - evidence-1
- id: process
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  lines:
  - 13150
  - 13152
  has: ism.verify(_metadata, _message)
  says: the Mailbox delivers a message only after the recipient's security module verifies it
  for:
  - what
  - evidence-2
- id: ism
  call: '0xe78fa49be021e533cd8f6e10931b796d89cd80dd'
  fn: interchainSecurityModule()(address)
  is: '0x103f0364b4b397808003eff122e1003eb850a357'
  says: the route's own security module is 0x103f0364
  for:
  - what
  - evidence-2
- id: route-1983
  call: '0x103f0364b4b397808003eff122e1003eb850a357'
  fn: module(uint32)(address)
  args:
  - '1983'
  is: '0xbf91d262fdf612ccdc62f7d557b582ccf0c2c5cf'
  says: routing module 0x103f0364 sends a domain-1983 message to 0xbf91d262fd
  for:
  - what
  - evidence-2
- id: agg1
  call: '0xbf91d262fdf612ccdc62f7d557b582ccf0c2c5cf'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000007bf00000000000000000000000059973ae98d340ca0577ed92502402e82e987ba2e00000001000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd'
  is:
  - - '0x0f4457519098a3f16b0b18493c919ae69eb13f78'
    - '0x8889ca7da10f30c548ab4bdaa6df610781bd2bbf'
    - '0xd886e5dea5591791f1bb656058a0378514689c8a'
  - 3
  says: 'module 0xbf91d262fd needs all 3 of: 0x0f4457, 0x8889ca7d, 0xd886e5de'
  for:
  - what
  - evidence-2
- id: route2
  call: '0x0f4457519098a3f16b0b18493c919ae69eb13f78'
  fn: route(bytes)(address)
  args:
  - '0x0300000001000007bf00000000000000000000000059973ae98d340ca0577ed92502402e82e987ba2e00000001000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd'
  is: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  says: routing module 0x0f4457 sends a domain-1983 message to the Mailbox's default module 0x9890de74
  for:
  - what
  - evidence-2
- id: agg2
  call: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000007bf00000000000000000000000059973ae98d340ca0577ed92502402e82e987ba2e00000001000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd'
  is:
  - - '0x123039db6c480f8383e2c6bc6e164233aac94f88'
    - '0x5777ee08c03e71a7381166d263bd67319a323adf'
  - 2
  says: 'module 0x9890de74 needs 2 of 2 modules: 0x123039db, 0x5777ee08'
  for:
  - what
  - evidence-2
- id: route3
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: route(bytes)(address)
  args:
  - '0x0300000001000007bf00000000000000000000000059973ae98d340ca0577ed92502402e82e987ba2e00000001000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd'
  is: '0x602dac35e0159e009abeb6f52958612fba9cc955'
  says: routing module 0x5777ee08 sends a domain-1983 message to 0x602dac35
  for:
  - what
  - evidence-2
- id: agg3
  call: '0x602dac35e0159e009abeb6f52958612fba9cc955'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000007bf00000000000000000000000059973ae98d340ca0577ed92502402e82e987ba2e00000001000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd'
  is:
  - - '0xb4017cb11313da30503e9448724dc9036571dcb0'
    - '0xf1ba8ffa2cf032758d110a6730c242f6e2058fb7'
  - 1
  says: 'module 0x602dac35 needs 1 of 2 modules: 0xb4017cb1, 0xf1ba8ffa'
  for:
  - what
  - evidence-2
- id: validators
  call: '0xb4017cb11313da30503e9448724dc9036571dcb0'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000007bf00000000000000000000000059973ae98d340ca0577ed92502402e82e987ba2e00000001000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd'
  is:
  - - '0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36'
    - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
  - 2
  says: the message-id multisig module needs both of its 2 validators
  for:
  - what
  - evidence-2
  - justification
- id: validators2
  call: '0xf1ba8ffa2cf032758d110a6730c242f6e2058fb7'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000007bf00000000000000000000000059973ae98d340ca0577ed92502402e82e987ba2e00000001000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd'
  is:
  - - '0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36'
    - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
  - 2
  says: the merkle-root multisig module needs the same both of its 2 validators
  for:
  - justification
- id: recover
  source: '0x5371942d3ed75b10d77f0f4184ddc85cc35a1420'
  file: contracts/isms/multisig/AbstractMultisigIsm.sol
  line: 87
  has: address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));
  says: the code behind the message-id multisig module recovers each validator signature with ECDSA
  for:
  - what
  - evidence-2
  - justification
- id: recover-merkle
  source: '0xd4dacca08737d2a910b4ad401f805f83d0c170f3'
  file: AbstractMultisigIsm.sol
  line: 87
  has: address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));
  says: the code behind the merkle-root multisig module recovers each validator signature with ECDSA
  for:
  - notes
- id: recover-live
  call: '0xb4017cb11313da30503e9448724dc9036571dcb0'
  data: '0xf7e83aee0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000c400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011111111111111111111111111111111111111111111111111111111111111111ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff1b1111111111111111111111111111111111111111111111111111111111111111ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff1b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005d0300000001000007bf000000000000000000000000000000000000000059973ae98d340ca0577ed92502402e82e987ba2e000000010000000000000000000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd000000'
  reverts_with: "ECDSA: invalid signature 's' value"
  says: the message-id multisig module, given two signatures whose s is too high, fails inside ECDSA's own recovery
  for:
  - notes
- id: module-impl
  bytecode: '0xb4017cb11313da30503e9448724dc9036571dcb0'
  has: '5371942d3ed75b10d77f0f4184ddc85cc35a1420'
  says: the message-id multisig module's code is a minimal proxy to 0x5371942d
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
- id: relayer
  call: '0xd886e5dea5591791f1bb656058a0378514689c8a'
  fn: trustedRelayer()(address)
  is: '0x74cae0ecc47b02ed9b9d32e000fd70b9417970c5'
  says: the trusted-relayer module requires delivery from 0x74cae0ec
  for:
  - what
  - justification
  - evidence-2
  - notes
- id: relayer-verify
  source: '0xd886e5dea5591791f1bb656058a0378514689c8a'
  file: contracts/isms/TrustedRelayerIsm.sol
  line: 35
  has: return mailbox.processor(message.id()) == trustedRelayer;
  says: the trusted-relayer module passes a message only when the Mailbox recorded the trusted relayer as its deliverer
  for:
  - evidence-2
  - notes
- id: relayer-code
  code: '0x74cae0ecc47b02ed9b9d32e000fd70b9417970c5'
  is: empty
  says: the trusted relayer is an externally owned account
  for:
  - justification
  - notes
- id: relayer-nonce
  nonce: '0x74cae0ecc47b02ed9b9d32e000fd70b9417970c5'
  min: 1
  says: the trusted relayer has sent transactions, so its signing key is on chain like any other account's
  for:
  - what
  - justification
- id: delivery-order
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  lines:
  - 13139
  - 13140
  has: deliveries[_id] = Delivery({
  says: the Mailbox records the delivering account before it calls verify
  for:
  - notes
- id: pause
  call: '0x123039db6c480f8383e2c6bc6e164233aac94f88'
  fn: paused()(bool)
  is: false
  says: this pausable module is not paused, so it passes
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
  source: '0x821d321297972bb51386fbd9c16ce45fdde88b8b'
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
  - '0x426c22de133106edb32d4ef3190bad14fe768035'
  - '0x3acae3fdff34b959040fc33ae05c88709fbe3df4'
  - '0x7b71d2373d922b41c3a87576ef4befd6612e0824'
  - '0x78cda5b66fd05a24693ec52a12f1589dbaf4ea06'
  says: the owner Safe has 4 signers, confirming its 3-of-4 threshold
  for:
  - notes
- id: routing-owner
  call: '0x103f0364b4b397808003eff122e1003eb850a357'
  fn: owner()(address)
  is: '0x3ea04c1cddebf600da09e6fe0654835f27258f30'
  says: the routing module on the route's security path is owned by the same Safe
  for:
  - notes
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
related: []
---

## What happens

This Hyperlane warp route holds about 307,031 USDT. Releasing it on a forged domain-1983 transfer needs three ECDSA keys: both validators' signatures on the message, and the trusted relayer's own key to deliver it (the Mailbox checks delivery came from that relayer).

## Evidence

- The [route](https://etherscan.io/address/0x821d321297972bb51386fbd9c16ce45fdde88b8b#code) pays its collateral to the recipient in a message the [Mailbox](https://etherscan.io/address/0x7b4d881c122a5e61adcffb56a2e3ce9927d53455#code) delivers, and has a router enrolled on domain 1983.
- For a domain-1983 message its security modules reach the [multisig module](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code), needing both validators' signatures, and the TrustedRelayerIsm, needing the relayer's own delivery.
- It holds about 307,031 [USDT](https://etherscan.io/token/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0xe78fa49be021e533cd8f6e10931b796d89cd80dd).

## Reviewer notes

### Mechanism

Mailbox.process checks version/destination/novelty, records deliveries[_id]={processor: msg.sender}, requires ism.verify, then calls handle. Router.handle is onlyMailbox; HypERC20Collateral._transferTo pays the decoded recipient/amount. For domain 1983 the ISM path (0x103f0364 -> 0xbf91d262fd -> 0x0f4457 -> 0x9890de74 -> 0x5777ee08 -> 0x602dac35 -> 0xb4017cb1/0xf1ba8ffa, each 2-of-2) needs both validators' ECDSA signatures (0x4f977a59, 0xa5962efa); the other two 3-of-3 legs are policy gates: blacklist (message-ID allowlist) and TrustedRelayerIsm, requiring delivery from 0x74cae0ec (EOA), since the Mailbox records msg.sender before verify. A forger with both validator keys and the relayer's key signs a checkpoint and delivers it.

### Checks

- Read with a dummy domain-1983 message: version 3, origin 1983, sender the enrolled router, recipient the route; routing modules decide by origin only.
- The aggregation/multisig modules are MetaProxy clones; thresholds/sets read via modulesAndThreshold/validatorsAndThreshold, cross-checked against runtime-code metadata.
- The TrustedRelayerIsm is a delivery allowlist: verify passes only for deliveries from the trusted relayer.
- The message-id (0xb4017cb1) and merkle-root (0xf1ba8ffa) modules are each a minimal proxy (EIP-1167) to their own implementation (0x5371942d, 0xd4dacca0).
- A malformed signature (s above n/2) on the message-id module reverts inside ECDSA.recover, confirming real signature recovery.
- The proxy's EIP-1967 admin (0xad253da5) and owner (0x3ea04c1c, also the routing module's owner) are the same 3-of-4 Safe; consistent with the header.
- The route is the proxy 0xE78fA49b over verified implementation 0x821d3212 (HypERC20Collateral).
- Rated MEDIUM: the owner can swap the ISM once a PQ one exists, but the TrustedRelayerIsm leg also needs the relayer to migrate its own key; fixing it needs both parties, not one operator.
- The domain-1983 path is live: its router is enrolled and the pausable module on its way is not paused; nothing read closes it.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: judgment and checks written (parithosh:01a25f3a-cd7a).
- 2026-12-12: #1973: second reader re-read the card against the node: corrected the message-id module's implementation (module-impl), made the relayer's key the third forgeable key (relayer-nonce), added mailbox-impl, safe-owners and the liveness bullet; MEDIUM stands.
- 2026-12-12: #1973: confirmed after an independent reviewer pass (second reader; not the finder).
