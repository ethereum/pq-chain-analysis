---
id: hyperc20collateral-733bc1f0-multisig-ism-validators
format: 2
title: "Hyperlane LITKEY warp route pays out on two forgeable validator keys"
status: confirmed
severity: MEDIUM
justification: "Forging two Polygon validator keys releases the collateral; the owner can switch modules once a PQ one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x733bc1f0d76ab8f0ab7c1c8044ecc4720cd402ad"
  name: "HypERC20Collateral"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x733bc1f0d76ab8f0ab7c1c8044ecc4720cd402ad#code
  proxy_of: "0xe47c9d7423ad7793646bf3e57d180942507fc685"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc52224a2aa936b9174287846254b3e2015542621"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the route's security module at a post-quantum verifier once one exists, or stop accepting Polygon transfers."
evidence_level: source
checks:
- id: token
  call: '0x733bc1f0d76ab8f0ab7c1c8044ecc4720cd402ad'
  fn: wrappedToken()(address)
  is: '0x4d4eb0e8b160f6ebf63cc6d36060ffec09301b42'
  says: the route's token is LITKEY
  for:
  - what
  - evidence-3
- id: symbol
  call: '0x4d4eb0e8b160f6ebf63cc6d36060ffec09301b42'
  fn: symbol()(string)
  is: LITKEY
  says: the token is LITKEY
  for:
  - evidence-3
- id: balance
  call: '0x4d4eb0e8b160f6ebf63cc6d36060ffec09301b42'
  fn: balanceOf(address)(uint256)
  args:
  - '0x733bc1f0d76ab8f0ab7c1c8044ecc4720cd402ad'
  is: 48391320662264432786897706
  says: the route holds about 48,391,321 LITKEY
  for:
  - what
  - whose
  - evidence-3
- id: mailbox
  call: '0x733bc1f0d76ab8f0ab7c1c8044ecc4720cd402ad'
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
  says: the Mailbox proxy runs 0x7b4d881c, whose source backs the Mailbox check
  for:
  - what
  - evidence-1
  - evidence-2
- id: router-8453
  call: '0x733bc1f0d76ab8f0ab7c1c8044ecc4720cd402ad'
  fn: routers(uint32)(bytes32)
  args:
  - '8453'
  is: '0x0000000000000000000000009d132d5678253fd88f7db51ac2ac13fc40a63547'
  says: the route has a router enrolled on domain 8453, so it accepts transfers from it
  for:
  - what
  - evidence-1
- id: handle
  source: '0xe47c9d7423ad7793646bf3e57d180942507fc685'
  file: Router.sol
  line: 100
  has: ) external payable virtual override onlyMailbox {
  says: the route acts only on a message the Mailbox delivers
  for:
  - what
  - evidence-1
- id: release
  source: '0xe47c9d7423ad7793646bf3e57d180942507fc685'
  file: HypERC20Collateral.sol
  line: 100
  has: wrappedToken.safeTransfer(_recipient, _amount);
  says: a received transfer pays the collateral to the recipient in the message
  for:
  - what
  - evidence-1
  - justification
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
  call: '0x733bc1f0d76ab8f0ab7c1c8044ecc4720cd402ad'
  fn: interchainSecurityModule()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the route sets no security module of its own, so the Mailbox's default applies
  for:
  - what
  - evidence-2
- id: default
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  fn: defaultIsm()(address)
  is: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  says: the Mailbox's default security module
  for:
  - what
  - evidence-2
- id: p8453-0
  call: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000021050000000000000000000000009d132d5678253fd88f7db51ac2ac13fc40a6354700000001000000000000000000000000733bc1f0d76ab8f0ab7c1c8044ecc4720cd402ad'
  is:
  - - '0x123039db6c480f8383e2c6bc6e164233aac94f88'
    - '0x5777ee08c03e71a7381166d263bd67319a323adf'
  - 2
  says: 'module 0x9890de74 needs 2 of 2 modules: 0x123039db, 0x5777ee08'
  for: &id001
  - what
  - evidence-2
- id: p8453-1
  call: '0x123039db6c480f8383e2c6bc6e164233aac94f88'
  fn: paused()(bool)
  is: false
  says: pausable module 0x123039db is not paused, so it passes
  for:
  - notes
- id: p8453-2
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: route(bytes)(address)
  args:
  - '0x0300000001000021050000000000000000000000009d132d5678253fd88f7db51ac2ac13fc40a6354700000001000000000000000000000000733bc1f0d76ab8f0ab7c1c8044ecc4720cd402ad'
  is: '0x53718f08187a75325fa5383cc1cef135510e48a0'
  says: routing module 0x5777ee08 sends a domain-8453 message to 0x53718f08
  for: *id001
- id: p8453-3
  call: '0x53718f08187a75325fa5383cc1cef135510e48a0'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000021050000000000000000000000009d132d5678253fd88f7db51ac2ac13fc40a6354700000001000000000000000000000000733bc1f0d76ab8f0ab7c1c8044ecc4720cd402ad'
  is:
  - - '0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5'
    - '0xeb2a48ddc7d660ffb79a71b201cb6fd8daba850f'
  - 1
  says: 'module 0x53718f08 needs 1 of 2 modules: 0x5eb42b1b, 0xeb2a48dd'
  for: *id001
- id: p8453-4
  call: '0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000021050000000000000000000000009d132d5678253fd88f7db51ac2ac13fc40a6354700000001000000000000000000000000733bc1f0d76ab8f0ab7c1c8044ecc4720cd402ad'
  is:
  - - '0x34a14934d7c18a21440b59dfe9bf132ce601457d'
    - '0x5450447aee7b544c462c9352bef7cad049b0c2dc'
    - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
    - '0xb8cf45d7bab79c965843206d5f4d83bb866d6e86'
    - '0xe957310e17730f29862e896709cce62d24e4b773'
  - 3
  says: multisig module 0x5eb42b1b needs 3 of its 5 validators
  for:
  - what
  - evidence-2
  - justification
- id: p8453-4-code
  bytecode: '0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5'
  has: 73d4dacca08737d2a910b4ad401f805f83d0c170f35af4
  says: module 0x5eb42b1b delegates to the multisig code 0xd4dacca0
  for:
  - notes
- id: p8453-5
  call: '0xeb2a48ddc7d660ffb79a71b201cb6fd8daba850f'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000021050000000000000000000000009d132d5678253fd88f7db51ac2ac13fc40a6354700000001000000000000000000000000733bc1f0d76ab8f0ab7c1c8044ecc4720cd402ad'
  is:
  - - '0x34a14934d7c18a21440b59dfe9bf132ce601457d'
    - '0x5450447aee7b544c462c9352bef7cad049b0c2dc'
    - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
    - '0xb8cf45d7bab79c965843206d5f4d83bb866d6e86'
    - '0xe957310e17730f29862e896709cce62d24e4b773'
  - 3
  says: multisig module 0xeb2a48dd needs 3 of its 5 validators
  for:
  - what
  - evidence-2
  - justification
- id: p8453-5-code
  bytecode: '0xeb2a48ddc7d660ffb79a71b201cb6fd8daba850f'
  has: 735371942d3ed75b10d77f0f4184ddc85cc35a14205af4
  says: module 0xeb2a48dd delegates to the multisig code 0x5371942d
  for:
  - notes
- id: recover-5371942d
  source: '0x5371942d3ed75b10d77f0f4184ddc85cc35a1420'
  file: AbstractMultisigIsm.sol
  line: 87
  has: address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));
  says: the multisig code 0x5371942d recovers each validator signature with ECDSA
  for:
  - what
  - evidence-2
  - justification
- id: recover-d4dacca0
  source: '0xd4dacca08737d2a910b4ad401f805f83d0c170f3'
  file: AbstractMultisigIsm.sol
  line: 87
  has: address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));
  says: the multisig code 0xd4dacca0 recovers each validator signature with ECDSA
  for:
  - what
  - evidence-2
  - justification
- id: owner
  call: '0x733bc1f0d76ab8f0ab7c1c8044ecc4720cd402ad'
  fn: owner()(address)
  is: '0x4a49b859c481a300ac7c732f7d64edd61392dc8e'
  says: the route's owner 0x4a49b859 can set its security module
  for:
  - action
  - notes
- id: set-ism
  source: '0xe47c9d7423ad7793646bf3e57d180942507fc685'
  file: MailboxClient.sol
  line: 101
  has: function setInterchainSecurityModule(
  says: the owner can point the route at another security module
  for:
  - action
  - notes
- id: p137-router
  call: '0x733bc1f0d76ab8f0ab7c1c8044ecc4720cd402ad'
  fn: routers(uint32)(bytes32)
  args:
  - '137'
  is: '0x0000000000000000000000005bed1a06b26853360d9d1a6a27eace1b85206867'
  says: the route has a router enrolled on domain 137, so it accepts transfers from it
  for:
  - what
- id: p137-1
  call: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000000890000000000000000000000005bed1a06b26853360d9d1a6a27eace1b8520686700000001000000000000000000000000733bc1f0d76ab8f0ab7c1c8044ecc4720cd402ad'
  is:
  - - '0x123039db6c480f8383e2c6bc6e164233aac94f88'
    - '0x5777ee08c03e71a7381166d263bd67319a323adf'
  - 2
  says: 'module 0x9890de74 needs 2 of 2 modules: 0x123039db, 0x5777ee08'
  for:
  - what
  - evidence-2
- id: p137-2
  call: '0x123039db6c480f8383e2c6bc6e164233aac94f88'
  fn: paused()(bool)
  is: false
  says: pausable module 0x123039db is not paused, so it passes
  for:
  - notes
- id: p137-3
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: route(bytes)(address)
  args:
  - '0x0300000001000000890000000000000000000000005bed1a06b26853360d9d1a6a27eace1b8520686700000001000000000000000000000000733bc1f0d76ab8f0ab7c1c8044ecc4720cd402ad'
  is: '0xf31e242e0be22595a809086e8cb1d4e70fb7d2f9'
  says: routing module 0x5777ee08 sends a domain-137 message to 0xf31e242e
  for:
  - what
  - evidence-2
- id: p137-4
  call: '0xf31e242e0be22595a809086e8cb1d4e70fb7d2f9'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000000890000000000000000000000005bed1a06b26853360d9d1a6a27eace1b8520686700000001000000000000000000000000733bc1f0d76ab8f0ab7c1c8044ecc4720cd402ad'
  is:
  - - '0x4712e96086e3f79da18c32425b2220e82ef9fe28'
    - '0x6ff31fdea233b938f0dd8e6d16c8b8fb6bf03474'
  - 1
  says: 'module 0xf31e242e needs 1 of 2 modules: 0x4712e960, 0x6ff31fde'
  for:
  - what
  - evidence-2
- id: p137-5
  call: '0x4712e96086e3f79da18c32425b2220e82ef9fe28'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000000890000000000000000000000005bed1a06b26853360d9d1a6a27eace1b8520686700000001000000000000000000000000733bc1f0d76ab8f0ab7c1c8044ecc4720cd402ad'
  is:
  - - '0x008f24cbb1cc30ad0f19f2516ca75730e37efb5f'
    - '0x5450447aee7b544c462c9352bef7cad049b0c2dc'
    - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
  - 2
  says: multisig module 0x4712e960 needs 2 of its 3 validators
  for:
  - what
  - evidence-2
  - justification
- id: p137-5-code
  bytecode: '0x4712e96086e3f79da18c32425b2220e82ef9fe28'
  has: 73d4dacca08737d2a910b4ad401f805f83d0c170f35af4
  says: module 0x4712e960 delegates to the multisig code 0xd4dacca0
  for:
  - notes
- id: p137-6
  call: '0x6ff31fdea233b938f0dd8e6d16c8b8fb6bf03474'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000000890000000000000000000000005bed1a06b26853360d9d1a6a27eace1b8520686700000001000000000000000000000000733bc1f0d76ab8f0ab7c1c8044ecc4720cd402ad'
  is:
  - - '0x008f24cbb1cc30ad0f19f2516ca75730e37efb5f'
    - '0x5450447aee7b544c462c9352bef7cad049b0c2dc'
    - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
  - 2
  says: multisig module 0x6ff31fde needs 2 of its 3 validators
  for:
  - what
  - evidence-2
  - justification
- id: p137-6-code
  bytecode: '0x6ff31fdea233b938f0dd8e6d16c8b8fb6bf03474'
  has: 735371942d3ed75b10d77f0f4184ddc85cc35a14205af4
  says: module 0x6ff31fde delegates to the multisig code 0x5371942d
  for:
  - notes
- id: g-domains
  call: '0x733bc1f0d76ab8f0ab7c1c8044ecc4720cd402ad'
  fn: domains()(uint32[])
  says: the route enrolls 7 origin domains
  is:
  - '42161'
  - '43114'
  - '8453'
  - '56'
  - '59144'
  - '10'
  - '137'
  for:
  - what
  - evidence-1
  - notes
- id: g-owner-threshold
  call: '0x4a49b859c481a300ac7c732f7d64edd61392dc8e'
  fn: getThreshold()(uint256)
  says: the route owner 0x4a49b859 is a Safe that needs 2 of its 3 owners
  is: 2
  for:
  - notes
- id: g-admin-owner
  call: '0xc52224a2aa936b9174287846254b3e2015542621'
  fn: owner()(address)
  says: the proxy admin is owned by the same owner 0x4a49b859, which can upgrade the route
  is: '0x4a49b859c481a300ac7c732f7d64edd61392dc8e'
  for:
  - notes
- id: g-mailbox-owner
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  fn: owner()(address)
  says: the Mailbox, which sets the default module, is owned by 0x562dfaac
  is: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  for:
  - notes
- id: g-mailbox-threshold
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: getThreshold()(uint256)
  says: the Mailbox owner 0x562dfaac is a Safe needing 6 owners
  is: 6
  for:
  - notes
- id: g-default-routing-owner
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: owner()(address)
  says: the default routing module 0x5777ee08, which picks each origin's validator set, is owned by the Mailbox owner
  is: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  for:
  - notes
- id: g-pauser
  call: '0x123039db6c480f8383e2c6bc6e164233aac94f88'
  fn: owner()(address)
  says: the default path's pausable module 0x123039db is owned by 0x60cc386c, which can pause it
  is: '0x60cc386c85717cb51c2827a75e14826883df5da4'
  for:
  - notes
- id: g-pauser-eoa
  code: '0x60cc386c85717cb51c2827a75e14826883df5da4'
  is: empty
  says: the pauser 0x60cc386c is an account without code
  for:
  - notes
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99"
  date: 2026-12-13
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show the default module routes Polygon to 2-of-3 ECDSA multisigs, Base to 3-of-5; handle pays the LITKEY held; seven origins enrolled; owner Safe can set the module."
  claims: "eec6165a9b44edefb19ba7842d6f8a952166ba80761ba35d3392362945ebd6a6"
related:
- contract-5eb42b1b-hyperlane-multisig-ism-validators
- contract-eb2a48dd-hyperlane-multisig-ism-validators
---

## What happens

This Hyperlane warp route holds about 48,391,321 LITKEY as collateral and pays it to the recipient of a transfer message. It accepts seven origins; a Polygon message passes when 2 of 3 validators sign with ECDSA, so two forged keys can release the collateral.

## Evidence

- The [route](https://etherscan.io/address/0xe47c9d7423ad7793646bf3e57d180942507fc685#code) pays its collateral to the recipient in a message the [Mailbox](https://etherscan.io/address/0x7b4d881c122a5e61adcffb56a2e3ce9927d53455#code) delivers, and has routers enrolled on seven origins, Polygon and Base among them.
- It sets no module of its own; for Polygon the Mailbox default reaches [a 2-of-3 multisig](https://etherscan.io/address/0x4712e96086e3f79da18c32425b2220e82ef9fe28), checking [ECDSA](https://etherscan.io/address/0xd4dacca08737d2a910b4ad401f805f83d0c170f3#code) signatures.
- It holds about 48,391,321 [LITKEY](https://etherscan.io/token/0x4d4eb0e8b160f6ebf63cc6d36060ffec09301b42?a=0x733bc1f0d76ab8f0ab7c1c8044ecc4720cd402ad).

## Reviewer notes

### Mechanism

Mailbox.process requires recipientIsm(recipient).verify(metadata, message), then calls handle. Router.handle is onlyMailbox and requires the origin's enrolled router as sender; TokenRouter._handle decodes recipient and amount and the collateral transfer pays them from the route's balance. Paths: domain 137 (Polygon): 0x9890de74 (2 of 2), 0x123039db (gate, passes), 0x5777ee08 (routing), 0xf31e242e (1 of 2), 0x4712e960 (2-of-3 multisig), 0x6ff31fde (2-of-3 multisig); domain 8453: 0x9890de74 (2 of 2), 0x123039db (gate, passes), 0x5777ee08 (routing), 0x53718f08 (1 of 2), 0x5eb42b1b (3-of-5 multisig), 0xeb2a48dd (3-of-5 multisig). The pausable module on the way is not paused. Each multisig module recovers validator signatures with ECDSA; a forger who holds a threshold of keys signs a checkpoint for any message, sender included. The route's owner 0x4a49b859 can set another security module, which is the fix once a post-quantum verifier exists. Guards: the pausable module 0x123039db is not paused and is owned by 0x60cc386c, an account without code; the Mailbox owner 0x562dfaac, a Safe needing 6 signatures, owns the default module and the default routing module 0x5777ee08, so it can reroute any origin; the route owner, a Safe needing 2 of 3, also owns the proxy admin. The path is live: the routers are enrolled and nothing on it is paused.

### Checks

- eth_getCode at block 26,590,000: 2,882 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xe47c9d7423ad7793646bf3e57d180942507fc685
- EIP-1967 admin slot at block 26,590,000: 0xc52224a2aa936b9174287846254b3e2015542621
- Sourcify/Blockscout/Routescan for 0x733bc1f0d76ab8f0ab7c1c8044ecc4720cd402ad: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout/Routescan for 0xe47c9d7423ad7793646bf3e57d180942507fc685: verified, name HypERC20Collateral
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Read with a message from each listed domain: version 3, sender the enrolled router, recipient the route; the routing modules decide by origin.
- LITKEY is not in the price table, so value.usd is 0; the amount is the balance check.
- Every enrolled origin was read with its router as sender: Polygon needs the fewest keys, two; Arbitrum, Avalanche, Base and Optimism three; BSC and Linea four.
- Rated MEDIUM like the sibling routes: the owner's setting is the fix, but it needs a post-quantum verifier that does not exist yet.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment and checks written (casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99).
- 2026-12-13: #2332 (parithosh:01a257b2-46d3): read all seven origins: Polygon passes on 2 of 3 keys, fewer than the Base set the card named; title, what, evidence, justification and action now name it. Guards read (checks g-*). Confirmed.
