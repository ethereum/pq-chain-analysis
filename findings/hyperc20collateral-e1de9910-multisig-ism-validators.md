---
id: hyperc20collateral-e1de9910-multisig-ism-validators
format: 2
title: Hyperlane USDC warp route pays out on two forgeable validator keys
status: confirmed
severity: MEDIUM
justification: Forging two validator keys releases the collateral; the owner can switch modules once a PQ one exists.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xe1de9910fe71cc216490ac7fcf019e13a34481d7"
  name: "HypERC20Collateral"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe1de9910fe71cc216490ac7fcf019e13a34481d7#code
  proxy_of: "0x81622ed0711b6a3800eae7005a22cdc9e0d7b454"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x692e50577faabf10f824dc8ce581e3af93785175"
value:
  usd: 97334
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Point the route's security module at a post-quantum verifier once one exists, or stop accepting Base and Arbitrum transfers.
evidence_level: source
checks:
- id: token
  call: '0xe1de9910fe71cc216490ac7fcf019e13a34481d7'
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
  - '0xe1de9910fe71cc216490ac7fcf019e13a34481d7'
  is: 97340031411
  says: the route holds about 97,340 USDC
  for:
  - what
  - whose
  - evidence-3
- id: mailbox
  call: '0xe1de9910fe71cc216490ac7fcf019e13a34481d7'
  fn: mailbox()(address)
  is: '0xc005dc82818d67af737725bd4bf75435d065d239'
  says: the route takes messages from Hyperlane's Mailbox
  for:
  - what
  - evidence-1
- id: base-router
  call: '0xe1de9910fe71cc216490ac7fcf019e13a34481d7'
  fn: routers(uint32)(bytes32)
  args:
  - '8453'
  is: '0x00000000000000000000000037e637891a558b5b621723cbf8fc771525f280c1'
  says: the route has a router enrolled on Base, so it accepts transfers from Base
  for:
  - what
  - evidence-1
- id: handle
  source: '0x81622ed0711b6a3800eae7005a22cdc9e0d7b454'
  file: Router.sol
  line: 101
  has: ) external payable virtual override onlyMailbox {
  says: the route acts only on a message the Mailbox delivers
  for:
  - what
  - evidence-1
- id: release
  source: '0x81622ed0711b6a3800eae7005a22cdc9e0d7b454'
  file: HypERC20Collateral.sol
  line: 112
  has: wrappedToken._transferTo(_recipient, _amount);
  says: a received transfer pays the collateral to the recipient in the message
  for:
  - what
  - evidence-1
  - justification
- id: release-lib
  source: '0x81622ed0711b6a3800eae7005a22cdc9e0d7b454'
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
  call: '0xe1de9910fe71cc216490ac7fcf019e13a34481d7'
  fn: interchainSecurityModule()(address)
  is: '0xa6ee6d81d31f202b1ded93b22c031998e6aecbb5'
  says: the route's own security module is 0xa6ee6d81
  for:
  - what
  - evidence-2
- id: agg1
  call: '0xa6ee6d81d31f202b1ded93b22c031998e6aecbb5'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000021050000000000000000000000000000000000000000000000000000000000000001000000010000000000000000000000000000000000000000000000000000000000000001'
  is:
  - - '0x7ff375ef23c1e6e4a46c53766d2eed62ceffe54b'
    - '0xa61604fb6a247dd5c1f8395c81f104b1a72bf61d'
  - 1
  says: 'module 0xa6ee6d81 needs 1 of 2 modules: 0x7ff375ef, 0xa61604fb'
  for:
  - what
  - evidence-2
- id: route2
  call: '0x7ff375ef23c1e6e4a46c53766d2eed62ceffe54b'
  fn: route(bytes)(address)
  args:
  - '0x0300000001000021050000000000000000000000000000000000000000000000000000000000000001000000010000000000000000000000000000000000000000000000000000000000000001'
  is: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  says: routing module 0x7ff375ef sends a Base message to 0x9890de74
  for:
  - what
  - evidence-2
- id: pause3
  call: '0x123039db6c480f8383e2c6bc6e164233aac94f88'
  fn: paused()(bool)
  is: false
  says: this pausable module is not paused, so it passes
  for:
  - notes
- id: agg3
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
- id: route4
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: route(bytes)(address)
  args:
  - '0x0300000001000021050000000000000000000000000000000000000000000000000000000000000001000000010000000000000000000000000000000000000000000000000000000000000001'
  is: '0x53718f08187a75325fa5383cc1cef135510e48a0'
  says: routing module 0x5777ee08 sends a Base message to 0x53718f08
  for:
  - what
  - evidence-2
- id: agg5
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
  call: '0xe1de9910fe71cc216490ac7fcf019e13a34481d7'
  fn: owner()(address)
  is: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  says: the route's owner 0x3965ac3d can set its security module
  for:
  - action
  - notes
- id: set-ism
  source: '0x81622ed0711b6a3800eae7005a22cdc9e0d7b454'
  file: MailboxClient.sol
  line: 101
  has: function setInterchainSecurityModule(
  says: the owner can point the route at another security module
  for:
  - action
  - notes
- id: set-ism-guard
  source: '0x81622ed0711b6a3800eae7005a22cdc9e0d7b454'
  file: MailboxClient.sol
  line: 103
  has: ) public onlyContractOrNull(_module) onlyOwner {
  says: only the owner can call setInterchainSecurityModule
  for:
  - action
  - notes
- id: arb-router
  call: '0xe1de9910fe71cc216490ac7fcf019e13a34481d7'
  fn: routers(uint32)(bytes32)
  args:
  - '42161'
  is: '0x000000000000000000000000ad4350ee0f9f5b85bab115425426086ae8384ebb'
  says: the route has a router enrolled on Arbitrum, so it accepts transfers from Arbitrum
  for:
  - what
  - evidence-1
- id: a616-route-base
  call: '0xa61604fb6a247dd5c1f8395c81f104b1a72bf61d'
  fn: route(bytes)(address)
  args:
  - '0x0300000001000021050000000000000000000000000000000000000000000000000000000000000001000000010000000000000000000000000000000000000000000000000000000000000001'
  is: '0xfc0fd06da7c556d2d9957aa734ff5f4ed55abcd3'
  says: the second module 0xa61604fb sends a Base message to the multisig 0xfc0fd06d
  for:
  - what
  - evidence-2
  - justification
- id: a616-route-arb
  call: '0xa61604fb6a247dd5c1f8395c81f104b1a72bf61d'
  fn: route(bytes)(address)
  args:
  - '0x03000000010000a4b10000000000000000000000000000000000000000000000000000000000000001000000010000000000000000000000000000000000000000000000000000000000000001'
  is: '0xfc0fd06da7c556d2d9957aa734ff5f4ed55abcd3'
  says: the second module 0xa61604fb sends an Arbitrum message to the same multisig
  for:
  - what
  - evidence-2
- id: fc0f-validators-base
  call: '0xfc0fd06da7c556d2d9957aa734ff5f4ed55abcd3'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000021050000000000000000000000000000000000000000000000000000000000000001000000010000000000000000000000000000000000000000000000000000000000000001'
  is:
  - - '0x93911a19cd8914220f6287d515187e7751817683'
    - '0xee56ba244c9e9bbead3a30c3d51a93d8da4ad7f3'
    - '0xf9c6519dbd9a42bc6a60ea8daec3fa3830f40241'
  - 2
  says: for a Base message the multisig 0xfc0fd06d needs 2 of its 3 validators
  for:
  - what
  - evidence-2
  - justification
- id: fc0f-validators-arb
  call: '0xfc0fd06da7c556d2d9957aa734ff5f4ed55abcd3'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x03000000010000a4b10000000000000000000000000000000000000000000000000000000000000001000000010000000000000000000000000000000000000000000000000000000000000001'
  is:
  - - '0x93911a19cd8914220f6287d515187e7751817683'
    - '0xee56ba244c9e9bbead3a30c3d51a93d8da4ad7f3'
    - '0xf9c6519dbd9a42bc6a60ea8daec3fa3830f40241'
  - 2
  says: for an Arbitrum message the same multisig needs the same 2 of 3 validators
  for:
  - what
  - evidence-2
- id: fc0f-impl
  bytecode: '0xfc0fd06da7c556d2d9957aa734ff5f4ed55abcd3'
  has: 5371942d3ed75b10d77f0f4184ddc85cc35a1420
  says: the multisig 0xfc0fd06d is a clone of the implementation 0x5371942d
  for:
  - evidence-2
  - notes
- id: fc0f-recover
  source: '0x5371942d3ed75b10d77f0f4184ddc85cc35a1420'
  file: AbstractMultisigIsm.sol
  line: 87
  has: address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));
  says: the implementation recovers each validator signature with ECDSA
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner-threshold
  call: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner is a Safe that needs 3 signatures
  for:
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
  claims: "e124631d8dc8cb334f987b7a478e278f9836fd6e3eba7ac66f6faf5d6dfa2090"
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show Mailbox ism.verify gates handle, which pays USDC (balance 97,340); module 0xa61604fb routes Base/Arbitrum to a 2-of-3 ECDSA multisig; owner-only setter; live state stated."
  claims: "7ac2c25d9bb346c7a347a382483ad9a7e53c535a93965759e530531fef333bdb"
related:
- contract-5eb42b1b-hyperlane-multisig-ism-validators
---

## What happens

This Hyperlane warp route holds about 97,340 USDC as collateral and pays it to the recipient of a transfer message from Base or Arbitrum. Two of three validators' ECDSA signatures are enough, so a quantum attacker who derives two keys can release the collateral.

## Evidence

- The [route](https://etherscan.io/address/0x81622ed0711b6a3800eae7005a22cdc9e0d7b454#code) pays its collateral to the recipient in a message the [Mailbox](https://etherscan.io/address/0x7b4d881c122a5e61adcffb56a2e3ce9927d53455#code) delivers, and has routers enrolled on Base and Arbitrum.
- For a Base or Arbitrum message one of its security modules reaches a [multisig module](https://etherscan.io/address/0xfc0fd06da7c556d2d9957aa734ff5f4ed55abcd3) that needs 2 of 3 validators' [ECDSA signatures](https://etherscan.io/address/0x5371942d3ed75b10d77f0f4184ddc85cc35a1420#code).
- It holds about 97,340 [USDC](https://etherscan.io/token/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0xe1de9910fe71cc216490ac7fcf019e13a34481d7).

## Reviewer notes

### Mechanism

Mailbox.process requires the recipient's security module to verify the message (check process), then calls handle on the route, which pays the recipient (checks handle, release, release-lib). The route's module 0xa6ee6d81 (check agg1) accepts a message that 1 of its 2 modules accepts: 0x7ff375ef and 0xa61604fb. Through 0x7ff375ef a Base message goes 0x9890de74 (2 of 2) -> 0x5777ee08 -> 0x53718f08 (1 of 2) -> the 3-of-5 multisig 0x5eb42b1b (checks route2, agg3, route4, agg5, validators). Through 0xa61604fb a Base and an Arbitrum message both go to the 2-of-3 multisig 0xfc0fd06d (checks a616-route-base, a616-route-arb, fc0f-validators-base, fc0f-validators-arb), a clone of an implementation that recovers each signature with ECDSA (checks fc0f-impl, fc0f-recover; the 3-of-5 module recovers the same way, check recover). So the cheapest set that releases the collateral is any 2 of the 3 validators of 0xfc0fd06d; the 3-of-5 set is dearer. Only the owner 0x3965ac3d can set another module (checks owner, set-ism, set-ism-guard); it is a Safe needing 3 signatures (check owner-threshold). The path is live now: the route holds the USDC it would pay (check balance), Base and Arbitrum routers are enrolled (checks base-router, arb-router), and the pausable module is not paused (check pause3).

### Checks

- eth_getCode at block 26,600,000: 2,882 bytes
- EIP-1967 implementation slot at block 26,600,000: 0x81622ed0711b6a3800eae7005a22cdc9e0d7b454
- EIP-1967 admin slot at block 26,600,000: 0x692e50577faabf10f824dc8ce581e3af93785175
- Sourcify/Blockscout for 0xe1de9910fe71cc216490ac7fcf019e13a34481d7: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x81622ed0711b6a3800eae7005a22cdc9e0d7b454: verified, name HypERC20Collateral
- value at block 26,600,000: 0.00 ETH + 1 priced token = $97,334
- The pausable module on the Base path is not paused (check pause3).
- The verifier 0x5eb42b1b is carded (contract-5eb42b1b-hyperlane-multisig-ism-validators); this entry covers a contract holding money behind it.
- Rated MEDIUM like the LayerZero lockbox adapters: the owner's setting is the fix, but it needs a post-quantum verifier that does not exist yet. A reader who takes the Safe's setting alone as the fix would rate LOW (AGENTS.md: a team multisig changing a setting).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-12: #1973: the module 0xa6ee6d81 accepts either of two modules; the second (0xa61604fb) routes Base and Arbitrum to a 2-of-3 multisig (0xfc0fd06d), so the card now names that set as the cheapest to forge and Arbitrum as a second origin. Unbacked lines (Process-log windows, dummy-message statement, Mailbox default) dropped.
- 2026-12-12: #1973 (reviewer pass): added check set-ism-guard on the onlyOwner guard line of setInterchainSecurityModule, and a Mechanism sentence that the path is live now (balance, both routers enrolled, pause3 not paused).
