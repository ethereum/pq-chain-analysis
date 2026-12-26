---
id: staticmessageidmultisigism-bac19c37-signer-quorum
format: 2
title: "Hyperlane module for Osmosis trusts three of five ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Three forged keys pass any message; the route's owner can switch it, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xbac19c3718192b47db574adaaf0a02ec82c0b95d"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbac19c3718192b47db574adaaf0a02ec82c0b95d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 0
  whose:
  basis: "escrow"
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the routes to a module that checks post-quantum validator signatures."
evidence_level: source
checks:
- id: "vt"
  call: "0xbac19c3718192b47db574adaaf0a02ec82c0b95d"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x3f869c36110f00d10dc74cca3ac1fb133cf019ad", "0x754be770231c9313db0cb348ba06358b50de996c", "0xa98a3ab77f627642b1c8c98ba3199b25a1b72ed3", "0xb4d0604b49de7843a2caabfc5a194c2bc43bb158", "0xf54982134e52eb7253236943fbffe0886c5bde0c"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xbac19c3718192b47db574adaaf0a02ec82c0b95d"
  has: "0000000000000000000000003f869c36110f00d10dc74cca3ac1fb133cf019ad000000000000000000000000754be770231c9313db0cb348ba06358b50de996c000000000000000000000000a98a3ab77f627642b1c8c98ba3199b25a1b72ed3000000000000000000000000b4d0604b49de7843a2caabfc5a194c2bc43bb158000000000000000000000000f54982134e52eb7253236943fbffe0886c5bde0c"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "contracts/isms/multisig/AbstractMultisigIsm.sol"
  lines: [86, 96]
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: "verify recovers one signature per threshold step and wants each to match a listed validator"
  for:
  - evidence-1
  - what
- id: "real"
  call: "0xbac19c3718192b47db574adaaf0a02ec82c0b95d"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x8920e062ee5ed8afccbc155d13ea9049296399ee41403655864fcd243edc73886909df505f3aa21601087fde9f3c409ce87f9537a29f0836017b2f5cc4c7129800003199a9ef2c38c08d73ee35ace1b45eeac161c5b515b84a46defa8903300efe46b91f4888803c233eefaa1915ff1f9df2a70ba1be0a2fc76ece73de0d123943c166e71bc7a7031b6bb12a7dd235b72cc262ba3b3a05d4c16aa756f9f5976d574a2225173dad5c8da7d194160cdc5c492ceefc7927287ed3316a05ba8caec9a5a37d82331b3c56065dce503d094fdb2b342b009a925ecc40d5fae1211c32d4458b13c222842023a4659ae1da769b287f9ca677c38455f8dbe309ffbcdb51c5aeb58edf5e131c", "0x030000319d0000036b61235f857417e5e2f9de101abec40901e35b742639c0b471a4f491f90972a6bd00000001000000000000000000000000e7935104c9670015b21c6300e5b95d2f75474cda00000000000000000000000000b3399f360f75911f52a636a56f86c995ca5cae6a5e64a8fdc609ebd08173cf20440ee0417486fed89aebe66e51bed08de0822d444f52854a4f1b930f4b5b0e7030809f1ace0e601a46da9949be6e295021ae3b1c2fd9397922bb6efa403c16ef0327491637b178f43aeb21e10c81368f7f3f50e162ccf028ac0b193c68f0089e2d29f800f8c50ceaf450e3981fcff42f6a63316cd6946c6b59e71acb723e30f0290bcfa7e642663f58bf36672262bfb305322797f41908439876a0359f5c67faeeae67df9fb3885f91eb74f56412553a28a217a7e0ae1a00e2d121ebaab60db7c28eb33175076d940f41843543b0ac07275413ff958ceaa288ed61139f4108812bade7a6add802344d470635f020afae7ca669ab"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - evidence-3
- id: "altered"
  call: "0xbac19c3718192b47db574adaaf0a02ec82c0b95d"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x8920e062ee5ed8afccbc155d13ea9049296399ee41403655864fcd243edc73886909df505f3aa21601087fde9f3c409ce87f9537a29f0836017b2f5cc4c7129800003199a9ef2c38c08d73ee35ace1b45eeac161c5b515b84a46defa8903300efe46b91f4888803c233eefaa1815ff1f9df2a70ba1be0a2fc76ece73de0d123943c166e71bc7a7031b6bb12a7dd235b72cc262ba3b3a05d4c16aa756f9f5976d574a2225173dad5c8da7d194160cdc5c492ceefc7927287ed3316a05ba8caec9a5a37d82331b3c56065dce503d094fdb2b342b009a925ecc40d5fae1211c32d4458b13c222842023a4659ae1da769b287f9ca677c38455f8dbe309ffbcdb51c5aeb58edf5e131c", "0x030000319d0000036b61235f857417e5e2f9de101abec40901e35b742639c0b471a4f491f90972a6bd00000001000000000000000000000000e7935104c9670015b21c6300e5b95d2f75474cda00000000000000000000000000b3399f360f75911f52a636a56f86c995ca5cae6a5e64a8fdc609ebd08173cf20440ee0417486fed89aebe66e51bed08de0822d444f52854a4f1b930f4b5b0e7030809f1ace0e601a46da9949be6e295021ae3b1c2fd9397922bb6efa403c16ef0327491637b178f43aeb21e10c81368f7f3f50e162ccf028ac0b193c68f0089e2d29f800f8c50ceaf450e3981fcff42f6a63316cd6946c6b59e71acb723e30f0290bcfa7e642663f58bf36672262bfb305322797f41908439876a0359f5c67faeeae67df9fb3885f91eb74f56412553a28a217a7e0ae1a00e2d121ebaab60db7c28eb33175076d940f41843543b0ac07275413ff958ceaa288ed61139f4108812bade7a6add802344d470635f020afae7ca669ab"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - evidence-3
- id: "delivery"
  tx: "0x8f1769893a6df5539f695b112a7e7c4d9a6ddeb7652b7da5c52ce3f364c95c27"
  to: "0xb3399f360f75911f52a636a56f86c995ca5cae6a"
  ok: true
  says: "the transaction that delivered the message succeeded"
  for:
  - evidence-3
- id: "clone"
  bytecode: "0xbac19c3718192b47db574adaaf0a02ec82c0b95d"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xbac19c3718192b47db574adaaf0a02ec82c0b95d"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xe7935104c9670015b21c6300e5b95d2f75474cda"
  data: "0xde523cf3"
  is: "0x000000000000000000000000bac19c3718192b47db574adaaf0a02ec82c0b95d"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "can-change"
  call: "0xe7935104c9670015b21c6300e5b95d2f75474cda"
  fn: "owner()(address)"
  is: "0x24a9267ce9e0a8f4467b584fdda12baf1df772b5"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "sw-1"
  call: "0xe7935104c9670015b21c6300e5b95d2f75474cda"
  data: "0x0e72cc06000000000000000000000000bac19c3718192b47db574adaaf0a02ec82c0b95d"
  from: "0x24a9267ce9e0a8f4467b584fdda12baf1df772b5"
  is: "0x"
  says: "the owner of the route 0xe7935104 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0xe7935104c9670015b21c6300e5b95d2f75474cda"
  data: "0x0e72cc06000000000000000000000000bac19c3718192b47db574adaaf0a02ec82c0b95d"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: owner-code
  code: '0x24a9267ce9e0a8f4467b584fdda12baf1df772b5'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-sent
  nonce: '0x24a9267ce9e0a8f4467b584fdda12baf1df772b5'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: route-handle
  source: '0x5afdab84d684a057d359498e40f38f433390e711'
  file: src/FastTransferGateway.sol
  has: function handle(uint32 _origin, bytes32 _sender, bytes calldata _message) external payable onlyMailbox {
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
  lines:
  - 377
  - 390
- id: route-router
  source: '0x5afdab84d684a057d359498e40f38f433390e711'
  file: src/FastTransferGateway.sol
  line: 381
  has: 'require(_sender == remoteContract, "FastTransferGateway: invalid sender");'
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
- id: route-pay
  source: '0x5afdab84d684a057d359498e40f38f433390e711'
  file: src/FastTransferGateway.sol
  has: SafeERC20.safeTransfer(IERC20(token), repaymentAddress, amountToRepay);
  says: a delivered settlement message pays the repayment address from the gateway's balance
  for:
  - what
  - evidence-2
  line: 430
- id: mailbox-process
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  line: 13150
  has: ism.verify(_metadata, _message),
  says: the Mailbox delivers a message only after the recipient's module verifies it
  for:
  - what
  - evidence-2
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aab2-699a-75af-ad88-03f4a2f1762d, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run on the node at block 26,700,000: every check holds. The module fixes 3 of 5 validators in code, the route path resolves to it, and one owner can switch every route to another module with one call (step 3, LOW)."
  claims: "1f079ad757fe9f0019f7ccc7fb99b7dab2e50f67f1d979a94aff250e9a8b9461"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0x24a9267c, controls (setInterchainSecurityModule on 0xe7935104)); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "56009075708d15f9512e2931beeb0ad950dd3aacf7ec8b26f302ed290871f54d"
related:
- contract-bac19c37-fixed-signer
---
## What happens

This Hyperlane module decides whether a message from Osmosis is genuine: three of its five validators must have signed it with ECDSA. One contract trusts it. A quantum attacker who derives three keys can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0xbac19c3718192b47db574adaaf0a02ec82c0b95d#code) names its five validators and the threshold of three in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0xe7935104c9670015b21c6300e5b95d2f75474cda) accepts messages from Osmosis through this module.
- [A delivered message](https://etherscan.io/tx/0x8f1769893a6df5539f695b112a7e7c4d9a6ddeb7652b7da5c52ce3f364c95c27) passes its check at the block; with one digit of a signature changed, it is refused.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module, through a module of its own. They hold no priced token. No second module can pass the same messages, so the threshold that counts for the route is three. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0x24a9267c, controls (setInterchainSecurityModule on 0xe7935104). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xbac19c3718192b47db574adaaf0a02ec82c0b95d: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
