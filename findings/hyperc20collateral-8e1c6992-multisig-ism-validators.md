---
id: hyperc20collateral-8e1c6992-multisig-ism-validators
format: 2
title: Hyperlane SEDA warp route pays out on forgeable Base validator keys
status: confirmed
severity: MEDIUM
justification: Forging three Base validator keys releases the collateral; the owner can switch modules once a post-quantum one exists.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x8e1c6992621f1f647c79a297035b5484b9fb6864"
  name: "HypERC20Collateral"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8e1c6992621f1f647c79a297035b5484b9fb6864#code
  proxy_of: "0x8aa82e2568cefca4e99fae8bf30fccff453a9736"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x3df8a65764d969f7ba787a6fec60a0edb7d2fcfe"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Point the route's security module for Base at a post-quantum verifier once one exists, or stop accepting Base transfers.
evidence_level: source
checks:
- id: token
  call: '0x8e1c6992621f1f647c79a297035b5484b9fb6864'
  fn: wrappedToken()(address)
  is: '0x14862c03a0caccc1ab328b062e64e31b2a1afcd7'
  says: the route's collateral token is SEDA
  for:
  - what
  - evidence-3
- id: symbol
  call: '0x14862c03a0caccc1ab328b062e64e31b2a1afcd7'
  fn: symbol()(string)
  is: SEDA
  says: the token is SEDA
  for:
  - evidence-3
- id: balance
  call: '0x14862c03a0caccc1ab328b062e64e31b2a1afcd7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8e1c6992621f1f647c79a297035b5484b9fb6864'
  is: 34360217017777932810947998
  says: the route holds about 34.36 million SEDA
  for:
  - what
  - whose
  - evidence-3
- id: mailbox
  call: '0x8e1c6992621f1f647c79a297035b5484b9fb6864'
  fn: mailbox()(address)
  is: '0xc005dc82818d67af737725bd4bf75435d065d239'
  says: the route takes messages from Hyperlane's Mailbox
  for:
  - what
  - evidence-1
- id: base-router
  call: '0x8e1c6992621f1f647c79a297035b5484b9fb6864'
  fn: routers(uint32)(bytes32)
  args:
  - '8453'
  is: '0x000000000000000000000000306acd0c07c430abbbb2e74ef7bde94f32a898c0'
  says: the route has a router enrolled on Base, so it accepts transfers from Base
  for:
  - what
  - evidence-1
- id: handle
  source: '0x8aa82e2568cefca4e99fae8bf30fccff453a9736'
  file: Router.sol
  line: 100
  has: ) external payable virtual override onlyMailbox {
  says: the route acts only on a message the Mailbox delivers
  for:
  - what
  - evidence-1
- id: release
  source: '0x8aa82e2568cefca4e99fae8bf30fccff453a9736'
  file: HypERC20Collateral.sol
  line: 83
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
  call: '0x8e1c6992621f1f647c79a297035b5484b9fb6864'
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
- id: pause1
  call: '0x123039db6c480f8383e2c6bc6e164233aac94f88'
  fn: paused()(bool)
  is: false
  says: this pausable module is not paused, so it passes
  for:
  - notes
- id: agg1
  call: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000021050000000000000000000000000000000000000000000000000000000000000001000000010000000000000000000000000000000000000000000000000000000000000001'
  is:
  - - '0x123039db6c480f8383e2c6bc6e164233aac94f88'
    - '0x5777ee08c03e71a7381166d263bd67319a323adf'
  - 2
  says: 'module 0x9890de74 needs 2 of 2 modules: 0x123039db, 0x5777ee08'
  for:
  - what
  - evidence-2
- id: route2
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: route(bytes)(address)
  args:
  - '0x0300000001000021050000000000000000000000000000000000000000000000000000000000000001000000010000000000000000000000000000000000000000000000000000000000000001'
  is: '0x53718f08187a75325fa5383cc1cef135510e48a0'
  says: routing module 0x5777ee08 sends a Base message to 0x53718f08
  for:
  - what
  - evidence-2
- id: agg3
  call: '0x53718f08187a75325fa5383cc1cef135510e48a0'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000021050000000000000000000000000000000000000000000000000000000000000001000000010000000000000000000000000000000000000000000000000000000000000001'
  is:
  - - '0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5'
    - '0xeb2a48ddc7d660ffb79a71b201cb6fd8daba850f'
  - 1
  says: 'module 0x53718f08 needs 1 of 2 modules: 0x5eb42b1b, 0xeb2a48dd'
  for:
  - what
  - evidence-2
- id: validators
  call: '0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000021050000000000000000000000000000000000000000000000000000000000000001000000010000000000000000000000000000000000000000000000000000000000000001'
  is:
  - - '0x34a14934d7c18a21440b59dfe9bf132ce601457d'
    - '0x5450447aee7b544c462c9352bef7cad049b0c2dc'
    - '0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
    - '0xb8cf45d7bab79c965843206d5f4d83bb866d6e86'
    - '0xe957310e17730f29862e896709cce62d24e4b773'
  - 3
  says: the carded multisig module needs 3 of its 5 validators
  for:
  - what
  - evidence-2
  - justification
- id: recover
  source: '0xd4dacca08737d2a910b4ad401f805f83d0c170f3'
  file: AbstractMultisigIsm.sol
  line: 87
  has: address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));
  says: each validator signature is recovered with ECDSA
  for:
  - what
  - evidence-2
  - justification
- id: owner
  call: '0x8e1c6992621f1f647c79a297035b5484b9fb6864'
  fn: owner()(address)
  is: '0x88396516003372f45cb298b2a1c605578e825c0e'
  says: the route's owner 0x88396516 can set its security module
  for:
  - action
  - notes
- id: set-ism
  source: '0x8aa82e2568cefca4e99fae8bf30fccff453a9736'
  file: MailboxClient.sol
  line: 92
  has: function setInterchainSecurityModule(
  says: the owner can point the route at another security module
  for:
  - action
  - notes
sources:
- who: "skylenet:T-01a26074-f07d-72b8-b09c-487647808bac"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2617d-053f-7132-a702-957a7ced904a, Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the route's own module path for Base reaches the 3-of-5 multisig ISM that recovers ECDSA; release pays collateral to the message's recipient"
  claims: "4e66c5c1638488c26d28d67ecbf4e9da6f9f27ea2ec3dc57ebdde26ca9b5f911"
related:
- contract-5eb42b1b-hyperlane-multisig-ism-validators
---

## What happens

This Hyperlane warp route holds about 34.36 million SEDA as collateral and pays it to the recipient of a transfer message from another chain. A message from Base passes when 3 of 5 validators sign it with ECDSA, so a quantum attacker who derives three keys can release the collateral.

## Evidence

- The [route](https://etherscan.io/address/0x8aa82e2568cefca4e99fae8bf30fccff453a9736#code) pays its collateral to the recipient in a message the [Mailbox](https://etherscan.io/address/0x7b4d881c122a5e61adcffb56a2e3ce9927d53455#code) delivers, and has a router enrolled on Base.
- For a Base message its security modules reach the [multisig module](https://etherscan.io/address/0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5), which needs 3 of 5 validators' [ECDSA signatures](https://etherscan.io/address/0xd4dacca08737d2a910b4ad401f805f83d0c170f3#code).
- It holds about 34.36 million [SEDA](https://etherscan.io/token/0x14862c03a0caccc1ab328b062e64e31b2a1afcd7?a=0x8e1c6992621f1f647c79a297035b5484b9fb6864).

## Reviewer notes

### Mechanism

Mailbox.process checks the message's version, destination and novelty, then requires recipientIsm(recipient).verify(metadata, message) and calls handle on the recipient. Router.handle is onlyMailbox and requires the origin's enrolled router as sender; TokenRouter._handle decodes recipient and amount and HypERC20Collateral._transferTo pays them from the route's balance. For a message from Base (domain 8453) the module path is 0x9890de74 (aggregation, 2 of 2) -> 0x5777ee08 (routing) -> 0x53718f08 (aggregation, 1 of 2) -> 0x5eb42b1b (multisig); the pausable modules on the way are not paused. The multisig module recovers signatures with ECDSA and needs 3 of its 5 validators; a forger who holds three keys signs a checkpoint for any message, sender included. The route's owner 0x88396516 can set another security module, which is the fix once a post-quantum verifier exists; the Mailbox owner can change the default.

### Checks

- eth_getCode at block 26,600,000: 2,882 bytes
- EIP-1967 implementation slot at block 26,600,000: 0x8aa82e2568cefca4e99fae8bf30fccff453a9736
- EIP-1967 admin slot at block 26,600,000: 0x3df8a65764d969f7ba787a6fec60a0edb7d2fcfe
- Sourcify/Blockscout for 0x8e1c6992621f1f647c79a297035b5484b9fb6864: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x8aa82e2568cefca4e99fae8bf30fccff453a9736: verified, name HypERC20Collateral
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Found as a recipient in the Mailbox's Process logs in six 1,000-block windows between blocks 26,149,001 and 26,600,000.
- Routes read with a dummy message from Base to Ethereum: the routing modules on the path decide by origin only.
- The verifier itself is carded (contract-5eb42b1b-hyperlane-multisig-ism-validators); this entry covers a contract holding money behind it.
- Rated MEDIUM like the LayerZero lockbox adapters: the owner's setting is the fix, but it needs a post-quantum verifier that does not exist yet.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
