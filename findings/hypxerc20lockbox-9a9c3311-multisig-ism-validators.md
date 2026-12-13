---
id: hypxerc20lockbox-9a9c3311-multisig-ism-validators
format: 2
title: "Hyperlane XAUt route releases lockbox XAUt on forgeable Base validator keys"
status: confirmed
severity: MEDIUM
justification: "Forging three Base validator keys releases the lockbox XAUt; the owner can switch modules once a PQ one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x9a9c33115455a929d3d821cee4a01e38241bf375"
  name: "HypXERC20Lockbox"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9a9c33115455a929d3d821cee4a01e38241bf375#code
  proxy_of: "0x1ea3f7b45c93f1ab05b100c7310496821039a96b"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2f7ae0908abbbbba15387f34b7c9985020e436ba"
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the route's security module at a post-quantum verifier once one exists, or lower the route's mint limit."
evidence_level: source
checks:
- id: token
  call: '0x9a9c33115455a929d3d821cee4a01e38241bf375'
  fn: wrappedToken()(address)
  is: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  says: the route's token is XAUt
  for:
  - what
  - evidence-3
- id: symbol
  call: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  fn: symbol()(string)
  is: XAUt
  says: the token is XAUt
  for:
  - evidence-3
- id: lockbox
  call: '0x9a9c33115455a929d3d821cee4a01e38241bf375'
  fn: lockbox()(address)
  is: '0x0797c6f55f5c9005996a55959a341018cf69a963'
  says: the route releases through the lockbox 0x0797c6f5
  for:
  - what
  - evidence-1
  - evidence-3
- id: xerc20
  call: '0x9a9c33115455a929d3d821cee4a01e38241bf375'
  fn: xERC20()(address)
  is: '0x30974f73a4ac9e606ed80da928e454977ac486d2'
  says: the route mints the bridged token oXAUT (0x30974f73)
  for:
  - what
  - notes
- id: lockbox-balance
  call: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0797c6f55f5c9005996a55959a341018cf69a963'
  is: 28073464
  says: the lockbox holds about 28.07 XAUt
  for:
  - what
  - whose
  - evidence-3
- id: mint-limit
  call: '0x30974f73a4ac9e606ed80da928e454977ac486d2'
  fn: mintingCurrentLimitOf(address)(uint256)
  args:
  - '0x9a9c33115455a929d3d821cee4a01e38241bf375'
  is: 20000000000000
  says: the route may mint 20,000,000 oXAUT now, more than the lockbox holds
  for:
  - what
  - justification
  - evidence-3
- id: mint-limit-src
  source: '0x30974f73a4ac9e606ed80da928e454977ac486d2'
  file: XERC20.sol
  line: 282
  has: if (_currentLimit < _amount) revert IXERC20_NotHighEnoughLimits();
  says: a mint draws down the bridge's limit, which caps one release
  for:
  - notes
- id: lockbox-pay
  source: '0x0797c6f55f5c9005996a55959a341018cf69a963'
  file: XERC20Lockbox.sol
  line: 119
  has: ERC20.safeTransfer(_to, _amount);
  says: the lockbox pays out the XAUt it holds
  for:
  - what
  - evidence-1
- id: mailbox
  call: '0x9a9c33115455a929d3d821cee4a01e38241bf375'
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
  call: '0x9a9c33115455a929d3d821cee4a01e38241bf375'
  fn: routers(uint32)(bytes32)
  args:
  - '8453'
  is: '0x0000000000000000000000000fcf8dae34efb101e7df535550370da4e53ab960'
  says: the route has a router enrolled on domain 8453, so it accepts transfers from it
  for:
  - what
  - evidence-1
- id: handle
  source: '0x1ea3f7b45c93f1ab05b100c7310496821039a96b'
  file: Router.sol
  line: 100
  has: ) external payable virtual override onlyMailbox {
  says: the route acts only on a message the Mailbox delivers
  for:
  - what
  - evidence-1
- id: release
  source: '0x1ea3f7b45c93f1ab05b100c7310496821039a96b'
  file: HypXERC20Lockbox.sol
  line: 76
  has: xERC20.mint(address(this), _amount);
  says: a received transfer first mints the bridged token to the route
  for:
  - what
  - evidence-1
  - justification
- id: release-2
  source: '0x1ea3f7b45c93f1ab05b100c7310496821039a96b'
  file: HypXERC20Lockbox.sol
  line: 78
  has: lockbox.withdrawTo(_recipient, _amount);
  says: then swaps it at the lockbox for XAUt paid to the recipient in the message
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
  call: '0x9a9c33115455a929d3d821cee4a01e38241bf375'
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
  - '0x0300000001000021050000000000000000000000000fcf8dae34efb101e7df535550370da4e53ab960000000010000000000000000000000009a9c33115455a929d3d821cee4a01e38241bf375'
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
  - '0x0300000001000021050000000000000000000000000fcf8dae34efb101e7df535550370da4e53ab960000000010000000000000000000000009a9c33115455a929d3d821cee4a01e38241bf375'
  is: '0x53718f08187a75325fa5383cc1cef135510e48a0'
  says: routing module 0x5777ee08 sends a domain-8453 message to 0x53718f08
  for: *id001
- id: p8453-3
  call: '0x53718f08187a75325fa5383cc1cef135510e48a0'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000021050000000000000000000000000fcf8dae34efb101e7df535550370da4e53ab960000000010000000000000000000000009a9c33115455a929d3d821cee4a01e38241bf375'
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
  - '0x0300000001000021050000000000000000000000000fcf8dae34efb101e7df535550370da4e53ab960000000010000000000000000000000009a9c33115455a929d3d821cee4a01e38241bf375'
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
  - '0x0300000001000021050000000000000000000000000fcf8dae34efb101e7df535550370da4e53ab960000000010000000000000000000000009a9c33115455a929d3d821cee4a01e38241bf375'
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
  call: '0x9a9c33115455a929d3d821cee4a01e38241bf375'
  fn: owner()(address)
  is: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  says: the route's owner 0x3965ac3d can set its security module
  for:
  - action
  - notes
- id: set-ism
  source: '0x1ea3f7b45c93f1ab05b100c7310496821039a96b'
  file: MailboxClient.sol
  line: 101
  has: function setInterchainSecurityModule(
  says: the owner can point the route at another security module
  for:
  - action
  - notes
- id: g-domains
  call: '0x9a9c33115455a929d3d821cee4a01e38241bf375'
  fn: domains()(uint32[])
  says: the route enrolls 4 origin domains
  is:
  - '42220'
  - '480'
  - '43114'
  - '8453'
  for:
  - what
  - evidence-1
  - notes
- id: g-owner-threshold
  call: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  fn: getThreshold()(uint256)
  says: the route owner 0x3965ac3d is a Safe that needs 3 of its 7 owners
  is: 3
  for:
  - notes
- id: g-admin-owner
  call: '0x2f7ae0908abbbbba15387f34b7c9985020e436ba'
  fn: owner()(address)
  says: the proxy admin is owned by the same owner 0x3965ac3d, which can upgrade the route
  is: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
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

- id: g-xerc20-owner
  call: '0x30974f73a4ac9e606ed80da928e454977ac486d2'
  fn: owner()(address)
  is: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  says: the bridged token, which sets the route's mint limit, is owned by the route's Safe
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
  note: "tools/verify_card.py, another model, from --prepare: Checks show the default module routes Base to 3-of-5 ECDSA multisigs; the mint limit exceeds the lockbox's XAUt and withdrawTo pays it; the route's Safe owns the setter."
  claims: "7d4aa650ceb3b7b56f900f38249fb57aad86f29c10991c6b1e416c2b05360391"
related:
- contract-5eb42b1b-hyperlane-multisig-ism-validators
- contract-eb2a48dd-hyperlane-multisig-ism-validators
---

## What happens

This Hyperlane route pays XAUt out of a lockbox holding about 28.07 XAUt when a transfer message arrives. A message from Base passes when 3 of 5 validators sign with ECDSA, and the route may mint 20,000,000 oXAUT now, so three forged keys can empty the lockbox.

## Evidence

- The [route](https://etherscan.io/address/0x1ea3f7b45c93f1ab05b100c7310496821039a96b#code) mints oXAUT and swaps it at the [lockbox](https://etherscan.io/address/0x0797c6f55f5c9005996a55959a341018cf69a963#code) for XAUt paid to the message's recipient.
- It sets no module of its own; for Base the Mailbox default reaches the [3-of-5 multisig](https://etherscan.io/address/0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5), checking [ECDSA](https://etherscan.io/address/0xd4dacca08737d2a910b4ad401f805f83d0c170f3#code) signatures.
- The [lockbox](https://etherscan.io/token/0x68749665ff8d2d112fa859aa293f07a622782f38?a=0x0797c6f55f5c9005996a55959a341018cf69a963) holds about 28.07 XAUt; the route may mint 20,000,000 oXAUT now.

## Reviewer notes

### Mechanism

Mailbox.process requires recipientIsm(recipient).verify(metadata, message), then calls handle. Router.handle is onlyMailbox; HypXERC20Lockbox._transferTo mints the bridged token to the route, then lockbox.withdrawTo burns it and pays the underlying token from the lockbox. The mint draws down the route's minting limit, which here exceeds what the lockbox holds. Path: domain 8453: 0x9890de74 (2 of 2), 0x123039db (gate, passes), 0x5777ee08 (routing), 0x53718f08 (1 of 2), 0x5eb42b1b (3-of-5 multisig), 0xeb2a48dd (3-of-5 multisig). The pausable module on the way is not paused. Each multisig module recovers validator signatures with ECDSA; a forger who holds a threshold of keys signs a checkpoint for any message, sender included. The route's owner 0x3965ac3d can set another security module, which is the fix once a post-quantum verifier exists. Guards: the pausable module 0x123039db is not paused and is owned by 0x60cc386c, an account without code; the Mailbox owner 0x562dfaac, a Safe needing 6 signatures, owns the default module and the default routing module 0x5777ee08, so it can reroute any origin; the route owner, a Safe needing 3 of 7, also owns the proxy admin. The path is live: the routers are enrolled and nothing on it is paused. The same Safe owns the bridged token, which sets the mint limit.

### Checks

- eth_getCode at block 26,590,000: 2,882 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x1ea3f7b45c93f1ab05b100c7310496821039a96b
- EIP-1967 admin slot at block 26,590,000: 0x2f7ae0908abbbbba15387f34b7c9985020e436ba
- Sourcify/Blockscout/Routescan for 0x9a9c33115455a929d3d821cee4a01e38241bf375: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout/Routescan for 0x1ea3f7b45c93f1ab05b100c7310496821039a96b: verified, name HypXERC20Lockbox
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Read with a message from each listed domain: version 3, sender the enrolled router, recipient the route; the routing modules decide by origin.
- value.usd is 0: the route holds nothing itself. The basis is escrow: the lockbox's XAUt, below the minting limit.
- Every enrolled origin (42220, 480, 43114, Base) was read with its router as sender: none passes on fewer than three keys.
- Rated MEDIUM like the sibling routes: the owner's setting is the fix, but it needs a post-quantum verifier that does not exist yet.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment and checks written (casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99).
- 2026-12-13: #2332 (parithosh:01a257b2-46d3): read the other three origins (none cheaper than Base) and the guards: owners, pause gates, proxy admin, the mint limit's owner; checks g-* added. Confirmed.
