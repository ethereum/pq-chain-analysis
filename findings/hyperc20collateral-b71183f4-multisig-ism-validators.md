---
id: hyperc20collateral-b71183f4-multisig-ism-validators
format: 2
title: "Hyperlane NEX warp route pays out on four forgeable validator keys"
status: confirmed
severity: MEDIUM
justification: "Forging four of six validator keys releases the collateral; the owner can switch modules once a PQ one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xb71183f48f7f7789d40551149be28a51f9a97f9a"
  name: "HypERC20Collateral"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb71183f48f7f7789d40551149be28a51f9a97f9a#code
  proxy_of: "0xdceab3a7d896929f74e595b4cd4514ec787c7ccf"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2166466cfcbaf93f09ee8154a83b33e95bd3b623"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the route's security module at a post-quantum verifier once one exists, or stop accepting domain-56 transfers."
evidence_level: source
checks:
- id: token
  call: '0xb71183f48f7f7789d40551149be28a51f9a97f9a'
  fn: wrappedToken()(address)
  is: '0xf57d49646621f563b0b905afc8336923ac569ec5'
  says: the route's token is NEX
  for:
  - what
  - evidence-3
- id: symbol
  call: '0xf57d49646621f563b0b905afc8336923ac569ec5'
  fn: symbol()(string)
  is: NEX
  says: the token is NEX
  for:
  - evidence-3
- id: balance
  call: '0xf57d49646621f563b0b905afc8336923ac569ec5'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb71183f48f7f7789d40551149be28a51f9a97f9a'
  is: 4563488018491891308151784337036
  says: the route holds about 4,563,488,018,492 NEX
  for:
  - what
  - whose
  - evidence-3
- id: mailbox
  call: '0xb71183f48f7f7789d40551149be28a51f9a97f9a'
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
- id: router-56
  call: '0xb71183f48f7f7789d40551149be28a51f9a97f9a'
  fn: routers(uint32)(bytes32)
  args:
  - '56'
  is: '0x000000000000000000000000365de036a1f7dccb621530d517133521debb2013'
  says: the route has a router enrolled on domain 56, so it accepts transfers from it
  for:
  - what
  - evidence-1
- id: handle
  source: '0xdceab3a7d896929f74e595b4cd4514ec787c7ccf'
  file: Router.sol
  line: 101
  has: ) external payable virtual override onlyMailbox {
  says: the route acts only on a message the Mailbox delivers
  for:
  - what
  - evidence-1
- id: release
  source: '0xdceab3a7d896929f74e595b4cd4514ec787c7ccf'
  file: HypERC20Collateral.sol
  line: 113
  has: wrappedToken._transferTo(_recipient, _amount);
  says: a received transfer pays the collateral to the recipient in the message
  for:
  - what
  - evidence-1
  - justification
- id: release-2
  source: '0xdceab3a7d896929f74e595b4cd4514ec787c7ccf'
  file: TokenCollateral.sol
  line: 60
  has: token.safeTransfer(_recipient, _amount);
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
  call: '0xb71183f48f7f7789d40551149be28a51f9a97f9a'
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
- id: p56-0
  call: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000000100000038000000000000000000000000365de036a1f7dccb621530d517133521debb201300000001000000000000000000000000b71183f48f7f7789d40551149be28a51f9a97f9a'
  is:
  - - '0x123039db6c480f8383e2c6bc6e164233aac94f88'
    - '0x5777ee08c03e71a7381166d263bd67319a323adf'
  - 2
  says: 'module 0x9890de74 needs 2 of 2 modules: 0x123039db, 0x5777ee08'
  for: &id001
  - what
  - evidence-2
- id: p56-1
  call: '0x123039db6c480f8383e2c6bc6e164233aac94f88'
  fn: paused()(bool)
  is: false
  says: pausable module 0x123039db is not paused, so it passes
  for:
  - notes
- id: p56-2
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: route(bytes)(address)
  args:
  - '0x030000000100000038000000000000000000000000365de036a1f7dccb621530d517133521debb201300000001000000000000000000000000b71183f48f7f7789d40551149be28a51f9a97f9a'
  is: '0x1982b03dbbcd3e96b6951755574b80d56da298fa'
  says: routing module 0x5777ee08 sends a domain-56 message to 0x1982b03d
  for: *id001
- id: p56-3
  call: '0x1982b03dbbcd3e96b6951755574b80d56da298fa'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000000100000038000000000000000000000000365de036a1f7dccb621530d517133521debb201300000001000000000000000000000000b71183f48f7f7789d40551149be28a51f9a97f9a'
  is:
  - - '0x7dc64c96f11eeb76ae8a24c8006261d7c753fcf2'
    - '0x969e8a227e1547658c4e2ce46559fda67da69806'
  - 1
  says: 'module 0x1982b03d needs 1 of 2 modules: 0x7dc64c96, 0x969e8a22'
  for: *id001
- id: p56-4
  call: '0x7dc64c96f11eeb76ae8a24c8006261d7c753fcf2'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000000100000038000000000000000000000000365de036a1f7dccb621530d517133521debb201300000001000000000000000000000000b71183f48f7f7789d40551149be28a51f9a97f9a'
  is:
  - - '0x0d4c1394a255568ec0ecd11795b28d1bda183ca4'
    - '0x24c1506142b2c859aee36474e59ace09784f71e8'
    - '0x2d74f6edfd08261c927ddb6cb37af57ab89f0eff'
    - '0x5450447aee7b544c462c9352bef7cad049b0c2dc'
    - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
    - '0xc67789546a7a983bf06453425231ab71c119153f'
  - 4
  says: multisig module 0x7dc64c96 needs 4 of its 6 validators
  for:
  - what
  - evidence-2
  - justification
- id: p56-4-code
  bytecode: '0x7dc64c96f11eeb76ae8a24c8006261d7c753fcf2'
  has: 73d4dacca08737d2a910b4ad401f805f83d0c170f35af4
  says: module 0x7dc64c96 delegates to the multisig code 0xd4dacca0
  for:
  - notes
- id: p56-5
  call: '0x969e8a227e1547658c4e2ce46559fda67da69806'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000000100000038000000000000000000000000365de036a1f7dccb621530d517133521debb201300000001000000000000000000000000b71183f48f7f7789d40551149be28a51f9a97f9a'
  is:
  - - '0x0d4c1394a255568ec0ecd11795b28d1bda183ca4'
    - '0x24c1506142b2c859aee36474e59ace09784f71e8'
    - '0x2d74f6edfd08261c927ddb6cb37af57ab89f0eff'
    - '0x5450447aee7b544c462c9352bef7cad049b0c2dc'
    - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
    - '0xc67789546a7a983bf06453425231ab71c119153f'
  - 4
  says: multisig module 0x969e8a22 needs 4 of its 6 validators
  for:
  - what
  - evidence-2
  - justification
- id: p56-5-code
  bytecode: '0x969e8a227e1547658c4e2ce46559fda67da69806'
  has: 735371942d3ed75b10d77f0f4184ddc85cc35a14205af4
  says: module 0x969e8a22 delegates to the multisig code 0x5371942d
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
  call: '0xb71183f48f7f7789d40551149be28a51f9a97f9a'
  fn: owner()(address)
  is: '0x4bc951f5b063449a49e20e181c62c6523c0d0474'
  says: the route's owner 0x4bc951f5 can set its security module
  for:
  - action
  - notes
- id: set-ism
  source: '0xdceab3a7d896929f74e595b4cd4514ec787c7ccf'
  file: MailboxClient.sol
  line: 101
  has: function setInterchainSecurityModule(
  says: the owner can point the route at another security module
  for:
  - action
  - notes
- id: g-domains
  call: '0xb71183f48f7f7789d40551149be28a51f9a97f9a'
  fn: domains()(uint32[])
  says: the route enrolls 1 origin domains
  is:
  - '56'
  for:
  - what
  - evidence-1
  - notes
- id: g-owner-threshold
  call: '0x4bc951f5b063449a49e20e181c62c6523c0d0474'
  fn: getThreshold()(uint256)
  says: the route owner 0x4bc951f5 is a Safe that needs 3 of its 5 owners
  is: 3
  for:
  - notes
- id: g-admin-owner
  call: '0x2166466cfcbaf93f09ee8154a83b33e95bd3b623'
  fn: owner()(address)
  says: the proxy admin is owned by the same owner 0x4bc951f5, which can upgrade the route
  is: '0x4bc951f5b063449a49e20e181c62c6523c0d0474'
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
  note: "tools/verify_card.py, another model, from --prepare: Checks show the default module routes domain 56, the only origin, to 4-of-6 ECDSA multisigs; handle pays the NEX held; route Safe can set the module; path not paused."
  claims: "32eaae745170245ac7b457a725582e7b0b3d72810de635db3939365765c74e46"
related: []
---

## What happens

This Hyperlane warp route holds about 4,563,488,018,492 NEX as collateral and pays it to the recipient of a transfer message. Its only enrolled domain, 56, passes when 4 of 6 validators sign with ECDSA, so a quantum attacker who derives four keys can release the collateral.

## Evidence

- The [route](https://etherscan.io/address/0xdceab3a7d896929f74e595b4cd4514ec787c7ccf#code) pays its collateral to the recipient in a message the [Mailbox](https://etherscan.io/address/0x7b4d881c122a5e61adcffb56a2e3ce9927d53455#code) delivers, and has a router enrolled on domain 56.
- It sets no module of its own; the Mailbox default reaches [a 4-of-6 multisig](https://etherscan.io/address/0x7dc64c96f11eeb76ae8a24c8006261d7c753fcf2) or its twin, both checking [ECDSA](https://etherscan.io/address/0xd4dacca08737d2a910b4ad401f805f83d0c170f3#code) signatures.
- It holds about 4,563,488,018,492 [NEX](https://etherscan.io/token/0xf57d49646621f563b0b905afc8336923ac569ec5?a=0xb71183f48f7f7789d40551149be28a51f9a97f9a).

## Reviewer notes

### Mechanism

Mailbox.process requires recipientIsm(recipient).verify(metadata, message), then calls handle. Router.handle is onlyMailbox and requires the origin's enrolled router as sender; TokenRouter._handle decodes recipient and amount and the collateral transfer pays them from the route's balance. Path: domain 56: 0x9890de74 (2 of 2), 0x123039db (gate, passes), 0x5777ee08 (routing), 0x1982b03d (1 of 2), 0x7dc64c96 (4-of-6 multisig), 0x969e8a22 (4-of-6 multisig). The pausable module on the way is not paused. Each multisig module recovers validator signatures with ECDSA; a forger who holds a threshold of keys signs a checkpoint for any message, sender included. The route's owner 0x4bc951f5 can set another security module, which is the fix once a post-quantum verifier exists. Guards: the pausable module 0x123039db is not paused and is owned by 0x60cc386c, an account without code; the Mailbox owner 0x562dfaac, a Safe needing 6 signatures, owns the default module and the default routing module 0x5777ee08, so it can reroute any origin; the route owner, a Safe needing 3 of 5, also owns the proxy admin. The path is live: the routers are enrolled and nothing on it is paused.

### Checks

- eth_getCode at block 26,590,000: 2,840 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xdceab3a7d896929f74e595b4cd4514ec787c7ccf
- EIP-1967 admin slot at block 26,590,000: 0x2166466cfcbaf93f09ee8154a83b33e95bd3b623
- Sourcify/Blockscout/Routescan for 0xb71183f48f7f7789d40551149be28a51f9a97f9a: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout/Routescan for 0xdceab3a7d896929f74e595b4cd4514ec787c7ccf: verified, name HypERC20Collateral
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Read with a message from each listed domain: version 3, sender the enrolled router, recipient the route; the routing modules decide by origin.
- NEX is not in the price table, so value.usd is 0; the amount is the balance check.
- The 4-of-6 validator set (0x7dc64c96 and its message-id twin 0x969e8a22) has no card of its own, so related stays empty.
- Rated MEDIUM like the sibling routes: the owner's setting is the fix, but it needs a post-quantum verifier that does not exist yet.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment and checks written (casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99).
- 2026-12-13: #2332 (parithosh:01a257b2-46d3): read every enrolled origin (the card names the cheapest set) and the guards: owners, pause gates, proxy admin; checks g-* added. Confirmed.
