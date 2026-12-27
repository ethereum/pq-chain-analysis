---
id: hyperc20collateral-3c43c421-multisig-ism-validators
format: 2
title: Hyperlane USDC warp route pays out on forgeable Base validator keys
status: confirmed
severity: MEDIUM
justification: Forging three Base validator keys releases the collateral; the owner can switch modules once a post-quantum one exists.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x3c43c421f08e2a48889ea3f75a747b7a7a366a0b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3c43c421f08e2a48889ea3f75a747b7a7a366a0b#code
  proxy_of: "0x5c4afb7e23b1dc1b409dc1702f89c64527b25975"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x6dc4af96ecebe27d0cd56cf524cff95d57429df4"
value:
  usd: 52921
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Point the route's security module for Base at a post-quantum verifier once one exists, or stop accepting Base transfers.
evidence_level: bytecode
checks:
- id: token
  call: '0x3c43c421f08e2a48889ea3f75a747b7a7a366a0b'
  fn: wrappedToken()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the route's collateral token is USDC
  for:
  - what
  - evidence-3
- id: symbol
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: symbol()(string)
  is: USDC
  says: the token is USDC
  for:
  - evidence-3
- id: balance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3c43c421f08e2a48889ea3f75a747b7a7a366a0b'
  is: 52924334654
  says: the route holds about 52,924 USDC
  for:
  - what
  - whose
  - evidence-3
- id: mailbox
  call: '0x3c43c421f08e2a48889ea3f75a747b7a7a366a0b'
  fn: mailbox()(address)
  is: '0xc005dc82818d67af737725bd4bf75435d065d239'
  says: the route takes messages from Hyperlane's Mailbox
  for:
  - what
  - evidence-1
- id: base-router
  call: '0x3c43c421f08e2a48889ea3f75a747b7a7a366a0b'
  fn: routers(uint32)(bytes32)
  args:
  - '8453'
  is: '0x00000000000000000000000026af973a5b256f9b9bc0b1a3c566de1566568a87'
  says: the route has a router enrolled on Base, so it accepts transfers from Base
  for:
  - what
  - evidence-1
- id: handle
  source: "0xdc7c8d8b408c50879379c5ce8210f8e268bb6e32"
  file: Router.sol
  line: 100
  has: ) external payable virtual override onlyMailbox {
  says: the route acts only on a message the Mailbox delivers
  for:
  - what
  - evidence-1
- id: release
  source: "0xdc7c8d8b408c50879379c5ce8210f8e268bb6e32"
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
  call: '0x3c43c421f08e2a48889ea3f75a747b7a7a366a0b'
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
  call: '0x3c43c421f08e2a48889ea3f75a747b7a7a366a0b'
  fn: owner()(address)
  is: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  says: the route's owner 0x3965ac3d can set its security module
  for:
  - action
  - notes
- id: set-ism
  source: "0xdc7c8d8b408c50879379c5ce8210f8e268bb6e32"
  file: MailboxClient.sol
  line: 101
  has: function setInterchainSecurityModule(
  says: the owner can point the route at another security module
  for:
  - action
  - notes
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000005c4afb7e23b1dc1b409dc1702f89c64527b25975"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x8943ea4cb033504d713f7a1fc2db45d7d7fc0286bff323a1a05f7e5c2d8dfd12"
  says: "this contract's code hashes to this"
  for: [action, evidence-1, justification, notes, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000dc7c8d8b408c50879379c5ce8210f8e268bb6e32"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x8943ea4cb033504d713f7a1fc2db45d7d7fc0286bff323a1a05f7e5c2d8dfd12"
  says: "so does the code of the contract the source lines are read at: the same code"
  for: [action, evidence-1, justification, notes, what]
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
  claims: "ba7cbec7b908028876287572594e47724ea13c792807bddb268fdda2779545af"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code facts corrected: this code has no verified source of its own. The hashes match the verified twin the source lines are read at; the issue, rating and other claims hold as the checks show."
  claims: "e8aa200d969ffe05f5d89933ef09af99134beae40b29ab552e1ff071ce034eaa"
related:
- contract-5eb42b1b-hyperlane-multisig-ism-validators
---

## What happens

This Hyperlane warp route holds about 52,924 USDC as collateral and pays it to the recipient of a transfer message from another chain. A message from Base passes when 3 of 5 validators sign it with ECDSA, so a quantum attacker who derives three keys can release the collateral.

## Evidence

- The [route](https://etherscan.io/address/0xdc7c8d8b408c50879379c5ce8210f8e268bb6e32#code) pays its collateral to the recipient in a message the [Mailbox](https://etherscan.io/address/0x7b4d881c122a5e61adcffb56a2e3ce9927d53455#code) delivers, and has a router enrolled on Base.
- For a Base message its security modules reach the [multisig module](https://etherscan.io/address/0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5), which needs 3 of 5 validators' [ECDSA signatures](https://etherscan.io/address/0xd4dacca08737d2a910b4ad401f805f83d0c170f3#code).
- It holds about 52,924 [USDC](https://etherscan.io/token/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x3c43c421f08e2a48889ea3f75a747b7a7a366a0b).

## Reviewer notes

### Mechanism

Mailbox.process checks the message's version, destination and novelty, then requires recipientIsm(recipient).verify(metadata, message) and calls handle on the recipient. Router.handle is onlyMailbox and requires the origin's enrolled router as sender; TokenRouter._handle decodes recipient and amount and HypERC20Collateral._transferTo pays them from the route's balance. For a message from Base (domain 8453) the module path is 0x9890de74 (aggregation, 2 of 2) -> 0x5777ee08 (routing) -> 0x53718f08 (aggregation, 1 of 2) -> 0x5eb42b1b (multisig); the pausable modules on the way are not paused. The multisig module recovers signatures with ECDSA and needs 3 of its 5 validators; a forger who holds three keys signs a checkpoint for any message, sender included. The route's owner 0x3965ac3d can set another security module, which is the fix once a post-quantum verifier exists; the Mailbox owner can change the default.

### Checks

- eth_getCode at block 26,600,000: 2,882 bytes
- EIP-1967 implementation slot at block 26,600,000: 0x5c4afb7e23b1dc1b409dc1702f89c64527b25975
- EIP-1967 admin slot at block 26,600,000: 0x6dc4af96ecebe27d0cd56cf524cff95d57429df4
- Sourcify/Blockscout for 0x3c43c421f08e2a48889ea3f75a747b7a7a366a0b: verified, name TransparentUpgradeableProxy
- Etherscan shows source for 0x5c4afb7e23b1dc1b409dc1702f89c64527b25975 only as a Similar Match of 0xdc7c8d8b408c50879379c5ce8210f8e268bb6e32, which is verified. The two codes are the same (`same-code`, `same-code-twin`), so the source lines are read there.
- value at block 26,600,000: 0.00 ETH + 1 priced token = $52,921
- Found as a recipient in the Mailbox's Process logs in six 1,000-block windows between blocks 26,149,001 and 26,600,000.
- Routes read with a dummy message from Base to Ethereum: the routing modules on the path decide by origin only.
- The verifier itself is carded (contract-5eb42b1b-hyperlane-multisig-ism-validators); this entry covers a contract holding money behind it.
- Rated MEDIUM like the LayerZero lockbox adapters: the owner's setting is the fix, but it needs a post-quantum verifier that does not exist yet.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-27: code facts corrected (#5760): the implementation has no verified source of its own. Nothing else changes.
