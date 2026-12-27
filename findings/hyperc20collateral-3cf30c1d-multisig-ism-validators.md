---
id: hyperc20collateral-3cf30c1d-multisig-ism-validators
format: 2
title: "Hyperlane FUEL warp route pays out on forgeable Base validator keys"
status: confirmed
severity: MEDIUM
justification: "Forging three Base validator keys releases the collateral; the owner can switch modules once a PQ one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x3cf30c1d8decbf45cd36c9492f6395d47357b91c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3cf30c1d8decbf45cd36c9492f6395d47357b91c#code
  proxy_of: "0x339cbd12c09a429c3236d06f2b7df8821b4c630a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x799e43b96cdf29487e8a1bac78d62e75682886f1"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the route's security module at a post-quantum verifier once one exists, or stop accepting Base transfers."
evidence_level: bytecode
checks:
- id: token
  call: '0x3cf30c1d8decbf45cd36c9492f6395d47357b91c'
  fn: wrappedToken()(address)
  is: '0x675b68aa4d9c2d3bb3f0397048e62e6b7192079c'
  says: the route's token is FUEL
  for:
  - what
  - evidence-3
- id: symbol
  call: '0x675b68aa4d9c2d3bb3f0397048e62e6b7192079c'
  fn: symbol()(string)
  is: FUEL
  says: the token is FUEL
  for:
  - evidence-3
- id: balance
  call: '0x675b68aa4d9c2d3bb3f0397048e62e6b7192079c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3cf30c1d8decbf45cd36c9492f6395d47357b91c'
  is: 252441045191230496
  says: the route holds about 252,441,045 FUEL
  for:
  - what
  - whose
  - evidence-3
- id: mailbox
  call: '0x3cf30c1d8decbf45cd36c9492f6395d47357b91c'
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
  call: '0x3cf30c1d8decbf45cd36c9492f6395d47357b91c'
  fn: routers(uint32)(bytes32)
  args:
  - '8453'
  is: '0x000000000000000000000000fdedbefec262fe0eeaa2bbde1afa2ef09aab6634'
  says: the route has a router enrolled on domain 8453, so it accepts transfers from it
  for:
  - what
  - evidence-1
- id: router-56
  call: '0x3cf30c1d8decbf45cd36c9492f6395d47357b91c'
  fn: routers(uint32)(bytes32)
  args:
  - '56'
  is: '0x0000000000000000000000005c8daeabc57e9249606d3bd6d1e097ef492ea3c5'
  says: the route has a router enrolled on domain 56, so it accepts transfers from it
  for:
  - what
  - evidence-1
- id: handle
  source: "0x8f1188b2462f641437fe0c8850c8bd22683a99ab"
  file: Router.sol
  line: 100
  has: ) external payable virtual override onlyMailbox {
  says: the route acts only on a message the Mailbox delivers
  for:
  - what
  - evidence-1
- id: release
  source: "0x8f1188b2462f641437fe0c8850c8bd22683a99ab"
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
  call: '0x3cf30c1d8decbf45cd36c9492f6395d47357b91c'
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
  - '0x030000000100002105000000000000000000000000fdedbefec262fe0eeaa2bbde1afa2ef09aab6634000000010000000000000000000000003cf30c1d8decbf45cd36c9492f6395d47357b91c'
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
  - '0x030000000100002105000000000000000000000000fdedbefec262fe0eeaa2bbde1afa2ef09aab6634000000010000000000000000000000003cf30c1d8decbf45cd36c9492f6395d47357b91c'
  is: '0x53718f08187a75325fa5383cc1cef135510e48a0'
  says: routing module 0x5777ee08 sends a domain-8453 message to 0x53718f08
  for: *id001
- id: p8453-3
  call: '0x53718f08187a75325fa5383cc1cef135510e48a0'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000000100002105000000000000000000000000fdedbefec262fe0eeaa2bbde1afa2ef09aab6634000000010000000000000000000000003cf30c1d8decbf45cd36c9492f6395d47357b91c'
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
  - '0x030000000100002105000000000000000000000000fdedbefec262fe0eeaa2bbde1afa2ef09aab6634000000010000000000000000000000003cf30c1d8decbf45cd36c9492f6395d47357b91c'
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
  - '0x030000000100002105000000000000000000000000fdedbefec262fe0eeaa2bbde1afa2ef09aab6634000000010000000000000000000000003cf30c1d8decbf45cd36c9492f6395d47357b91c'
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
- id: p56-0
  call: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000000380000000000000000000000005c8daeabc57e9249606d3bd6d1e097ef492ea3c5000000010000000000000000000000003cf30c1d8decbf45cd36c9492f6395d47357b91c'
  is:
  - - '0x123039db6c480f8383e2c6bc6e164233aac94f88'
    - '0x5777ee08c03e71a7381166d263bd67319a323adf'
  - 2
  says: 'module 0x9890de74 needs 2 of 2 modules: 0x123039db, 0x5777ee08'
  for: &id002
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
  - '0x0300000001000000380000000000000000000000005c8daeabc57e9249606d3bd6d1e097ef492ea3c5000000010000000000000000000000003cf30c1d8decbf45cd36c9492f6395d47357b91c'
  is: '0x1982b03dbbcd3e96b6951755574b80d56da298fa'
  says: routing module 0x5777ee08 sends a domain-56 message to 0x1982b03d
  for: *id002
- id: p56-3
  call: '0x1982b03dbbcd3e96b6951755574b80d56da298fa'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000000380000000000000000000000005c8daeabc57e9249606d3bd6d1e097ef492ea3c5000000010000000000000000000000003cf30c1d8decbf45cd36c9492f6395d47357b91c'
  is:
  - - '0x7dc64c96f11eeb76ae8a24c8006261d7c753fcf2'
    - '0x969e8a227e1547658c4e2ce46559fda67da69806'
  - 1
  says: 'module 0x1982b03d needs 1 of 2 modules: 0x7dc64c96, 0x969e8a22'
  for: *id002
- id: p56-4
  call: '0x7dc64c96f11eeb76ae8a24c8006261d7c753fcf2'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300000001000000380000000000000000000000005c8daeabc57e9249606d3bd6d1e097ef492ea3c5000000010000000000000000000000003cf30c1d8decbf45cd36c9492f6395d47357b91c'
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
  - '0x0300000001000000380000000000000000000000005c8daeabc57e9249606d3bd6d1e097ef492ea3c5000000010000000000000000000000003cf30c1d8decbf45cd36c9492f6395d47357b91c'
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
  call: '0x3cf30c1d8decbf45cd36c9492f6395d47357b91c'
  fn: owner()(address)
  is: '0xf5d42ac646394becf0e839840389593836394700'
  says: the route's owner 0xf5d42ac6 can set its security module
  for:
  - action
  - notes
- id: set-ism
  source: "0x8f1188b2462f641437fe0c8850c8bd22683a99ab"
  file: MailboxClient.sol
  line: 92
  has: function setInterchainSecurityModule(
  says: the owner can point the route at another security module
  for:
  - action
  - notes
- id: g-domains
  call: '0x3cf30c1d8decbf45cd36c9492f6395d47357b91c'
  fn: domains()(uint32[])
  says: the route enrolls 2 origin domains
  is:
  - '8453'
  - '56'
  for:
  - what
  - evidence-1
  - notes
- id: g-owner-threshold
  call: '0xf5d42ac646394becf0e839840389593836394700'
  fn: getThreshold()(uint256)
  says: the route owner 0xf5d42ac6 is a Safe that needs 2 of its 7 owners
  is: 2
  for:
  - notes
- id: g-admin-owner
  call: '0x799e43b96cdf29487e8a1bac78d62e75682886f1'
  fn: owner()(address)
  says: the proxy admin is owned by the same owner 0xf5d42ac6, which can upgrade the route
  is: '0xf5d42ac646394becf0e839840389593836394700'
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
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000339cbd12c09a429c3236d06f2b7df8821b4c630a000000000000000000000000000000000000000000000000000000000000045100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000acb000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000015fc0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000187c0000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x96edafbe09bed982abd4b1764a7447f193fc1a21b76af268b70f677350c8e9fa"
  says: "this contract's code, its 4 immutable words zeroed, hashes to this"
  for: [action, evidence-1, justification, notes, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000008f1188b2462f641437fe0c8850c8bd22683a99ab000000000000000000000000000000000000000000000000000000000000045100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000acb000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000015fc0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000187c0000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x96edafbe09bed982abd4b1764a7447f193fc1a21b76af268b70f677350c8e9fa"
  says: "so does the code of the contract the source lines are read at: the same code but for that"
  for: [action, evidence-1, justification, notes, what]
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
  note: "tools/verify_card.py, another model, from --prepare: Checks show the default module routes Base to 3-of-5 and BSC to 4-of-6 ECDSA multisigs; handle pays the FUEL held; route Safe can set the module; nothing on the path paused."
  claims: "a61cfd04e9e9c92bb9a5454f1d73e3a20184fb7a058d60f87f18d31d9fe10ed5"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code facts corrected: this code has no verified source of its own. The hashes match the verified twin the source lines are read at; the issue, rating and other claims hold as the checks show."
  claims: "0b9fe97a140b2194ee150c05f455aa99ad07958c67647345003950f485d82b2a"
related:
- contract-5eb42b1b-hyperlane-multisig-ism-validators
- contract-eb2a48dd-hyperlane-multisig-ism-validators
---

## What happens

This Hyperlane warp route holds about 252,441,045 FUEL as collateral and pays it to the recipient of a transfer message. A Base message passes when 3 of 5 validators sign with ECDSA, and a domain-56 one when 4 of 6 do, so three forged keys can release the collateral.

## Evidence

- The [route](https://etherscan.io/address/0x8f1188b2462f641437fe0c8850c8bd22683a99ab#code) pays its collateral to the recipient in a message the [Mailbox](https://etherscan.io/address/0x7b4d881c122a5e61adcffb56a2e3ce9927d53455#code) delivers, and has routers enrolled on Base and domain 56.
- It sets no module of its own; for Base the Mailbox default reaches the [3-of-5 multisig](https://etherscan.io/address/0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5), checking [ECDSA](https://etherscan.io/address/0xd4dacca08737d2a910b4ad401f805f83d0c170f3#code) signatures.
- It holds about 252,441,045 [FUEL](https://etherscan.io/token/0x675b68aa4d9c2d3bb3f0397048e62e6b7192079c?a=0x3cf30c1d8decbf45cd36c9492f6395d47357b91c).

## Reviewer notes

### Mechanism

Mailbox.process requires recipientIsm(recipient).verify(metadata, message), then calls handle. Router.handle is onlyMailbox and requires the origin's enrolled router as sender; TokenRouter._handle decodes recipient and amount and the collateral transfer pays them from the route's balance. Paths: domain 8453: 0x9890de74 (2 of 2), 0x123039db (gate, passes), 0x5777ee08 (routing), 0x53718f08 (1 of 2), 0x5eb42b1b (3-of-5 multisig), 0xeb2a48dd (3-of-5 multisig); domain 56: 0x9890de74 (2 of 2), 0x123039db (gate, passes), 0x5777ee08 (routing), 0x1982b03d (1 of 2), 0x7dc64c96 (4-of-6 multisig), 0x969e8a22 (4-of-6 multisig). The pausable module on the way is not paused. Each multisig module recovers validator signatures with ECDSA; a forger who holds a threshold of keys signs a checkpoint for any message, sender included. The route's owner 0xf5d42ac6 can set another security module, which is the fix once a post-quantum verifier exists. Guards: the pausable module 0x123039db is not paused and is owned by 0x60cc386c, an account without code; the Mailbox owner 0x562dfaac, a Safe needing 6 signatures, owns the default module and the default routing module 0x5777ee08, so it can reroute any origin; the route owner, a Safe needing 2 of 7, also owns the proxy admin. The path is live: the routers are enrolled and nothing on it is paused.

### Checks

- eth_getCode at block 26,590,000: 2,882 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x339cbd12c09a429c3236d06f2b7df8821b4c630a
- EIP-1967 admin slot at block 26,590,000: 0x799e43b96cdf29487e8a1bac78d62e75682886f1
- Sourcify/Blockscout/Routescan for 0x3cf30c1d8decbf45cd36c9492f6395d47357b91c: verified, name TransparentUpgradeableProxy
- Etherscan shows source for 0x339cbd12c09a429c3236d06f2b7df8821b4c630a only as a Similar Match of 0x8f1188b2462f641437fe0c8850c8bd22683a99ab, which is verified. The two codes are the same but for immutable words (`same-code`, `same-code-twin`), so the source lines are read there.
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Read with a message from each listed domain: version 3, sender the enrolled router, recipient the route; the routing modules decide by origin.
- FUEL is not in the price table, so value.usd is 0; the amount is the balance check.
- Rated MEDIUM like the sibling routes: the owner's setting is the fix, but it needs a post-quantum verifier that does not exist yet.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-13: judgment and checks written (casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99).
- 2026-12-13: #2332 (parithosh:01a257b2-46d3): read every enrolled origin (the card names the cheapest set) and the guards: owners, pause gates, proxy admin; checks g-* added. Confirmed.
- 2026-12-27: code facts corrected (#5760): the implementation has no verified source of its own. Nothing else changes.
