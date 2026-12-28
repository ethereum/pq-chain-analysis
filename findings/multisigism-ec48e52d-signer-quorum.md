---
id: multisigism-ec48e52d-signer-quorum
format: 2
title: "Old Hyperlane module trusts four of six ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Four forged keys pass any message; its routes have three owners, who would each have to name another module."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xec48e52d960e54a179f70907bf28b105813877ee"
  name: "MultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xec48e52d960e54a179f70907bf28b105813877ee#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x12c5ab61fe17df9c65739dba73df294708f78d23"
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
  call: "0xec48e52d960e54a179f70907bf28b105813877ee"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x03000000000000a4b100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"]
  is: [["0xbcb815f38d481a5eba4d7ac4c9e74d9d0fc2a7e7", "0x25c6779d4610f940bf2488732e10bcffb9d36f81", "0x9856dcb10fd6e5407fa74b5ab1d3b96cc193e9b7", "0xd839424e2e5ace0a81152298dc2b1e3bb3c7fb20", "0xb8085c954b75b7088bcce69e61d12fcef797cd8d", "0x505dff4e0827aa5065f5e001db888e0569d46490"], 4]
  says: "for a message from Arbitrum the module names six validators and a threshold of four"
  for:
  - what
  - evidence-1
  - justification
- id: "sig-src"
  source: "0xec48e52d960e54a179f70907bf28b105813877ee"
  file: "MultisigIsm.sol"
  line: 3183
  has: "ECDSA.recover(_digest, _metadata.signatureAt(i));"
  says: "the module recovers each signature with ECDSA and matches it to the listed validators"
  for:
  - what
  - evidence-1
- id: "mod-owner"
  call: "0xec48e52d960e54a179f70907bf28b105813877ee"
  fn: "owner()(address)"
  is: "0x12c5ab61fe17df9c65739dba73df294708f78d23"
  says: "the module's owner can change its validators, all of them ECDSA keys"
  for:
  - admin
  - upgradeable
  - notes
- id: "route-1"
  call: "0x8d052eeb81477634450102e2463820744046bd6d"
  fn: "interchainSecurityModule()(address)"
  is: "0xec48e52d960e54a179f70907bf28b105813877ee"
  says: "the token route 0x8d052eeb names this module"
  for:
  - what
  - evidence-2
- id: "route-empty"
  call: "0x777172d858dc1599914a1c4c6c9fc48c99a60990"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8d052eeb81477634450102e2463820744046bd6d"]
  is: "0"
  says: "that route holds none of its token"
  for:
  - what
  - evidence-2
  - notes
- id: "adapter-off-137"
  call: "0xed42a7d8559a463722ca4bed50e0cc05a386b0e1"
  fn: "isReceiverBridgeAdapterAllowed(address,uint256)(bool)"
  args: ["0x6abb61beb5848b476d026c4934e8a6415e2e75a8", 137]
  is: false
  says: "Aave's controller doesn't accept the old adapter 0x6abb61be for chain 137"
  for:
  - notes
- id: "adapter-off-43114"
  call: "0xed42a7d8559a463722ca4bed50e0cc05a386b0e1"
  fn: "isReceiverBridgeAdapterAllowed(address,uint256)(bool)"
  args: ["0x6abb61beb5848b476d026c4934e8a6415e2e75a8", 43114]
  is: false
  says: "Aave's controller doesn't accept the old adapter 0x6abb61be for chain 43114"
  for:
  - notes
- id: "sw-1"
  call: "0x8d052eeb81477634450102e2463820744046bd6d"
  data: "0x0e72cc06000000000000000000000000ec48e52d960e54a179f70907bf28b105813877ee"
  is: "0x"
  from: "0x2a6a1e655aa8e37c3a50c96a631a49ad9a7967d0"
  says: "the owner of the route names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x8d052eeb81477634450102e2463820744046bd6d"
  data: "0x0e72cc06000000000000000000000000ec48e52d960e54a179f70907bf28b105813877ee"
  reverts: true
  from: "0x2222222222222222222222222222222222222222"
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "can-change"
  call: "0x8d052eeb81477634450102e2463820744046bd6d"
  fn: "owner()(address)"
  is: "0x2a6a1e655aa8e37c3a50c96a631a49ad9a7967d0"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "token"
  call: "0x8d052eeb81477634450102e2463820744046bd6d"
  fn: "wrappedToken()(address)"
  is: "0x777172d858dc1599914a1c4c6c9fc48c99a60990"
  says: "the route releases its token SOLID on a passing message"
  for:
  - what
  - evidence-2
  - notes
- id: "token-sym"
  call: "0x777172d858dc1599914a1c4c6c9fc48c99a60990"
  fn: "symbol()(string)"
  is: "SOLID"
  says: "the token the route releases is SOLID"
  for:
  - notes
- id: "src"
  source: "0x8d052eeb81477634450102e2463820744046bd6d"
  file: "HypERC20Collateral.sol"
  line: 7076
  has: "wrappedToken.safeTransfer(_recipient, _amount);"
  says: "on a message the route transfers its token to the recipient"
  for:
  - what
  - evidence-2
  - notes
- id: "chains"
  call: "0xed42a7d8559a463722ca4bed50e0cc05a386b0e1"
  fn: "getSupportedChains()(uint256[])"
  is: [137, 43114]
  says: "Aave's controller supports only chains 137 and 43114"
  for:
  - notes
- id: "adapter-no-owner"
  call: "0x6abb61beb5848b476d026c4934e8a6415e2e75a8"
  fn: "owner()(address)"
  reverts: true
  says: "the adapter answers no owner call"
  for:
  - evidence-3
  - notes
- id: "adapter-no-setter"
  selector: "0x6abb61beb5848b476d026c4934e8a6415e2e75a8"
  fn: "setInterchainSecurityModule(address)"
  absent: true
  says: "the adapter has no module setter"
  for:
  - evidence-3
  - notes
- id: "adapter-holds"
  call: "0x777172d858dc1599914a1c4c6c9fc48c99a60990"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6abb61beb5848b476d026c4934e8a6415e2e75a8"]
  is: "0"
  says: "the adapter holds no SOLID"
  for:
  - evidence-3
  - notes
- id: "adapter-src"
  source: "0x6abb61beb5848b476d026c4934e8a6415e2e75a8"
  file: "HyperLaneAdapter.sol"
  line: 95
  has: "_registerReceivedMessage(_messageBody, originChainId);"
  says: "the adapter hands a message to Aave's controller"
  for:
  - what
  - evidence-3
  - notes
- id: "adapter-controller-src"
  source: "0x6abb61beb5848b476d026c4934e8a6415e2e75a8"
  file: "BaseAdapter.sol"
  line: 61
  has: "CROSS_CHAIN_CONTROLLER.receiveCrossChainMessage(_payload, originChainId);"
  says: "the controller receives the message and refuses this adapter"
  for:
  - what
  - evidence-3
  - notes
- id: "mb-default"
  call: "0x35231d4c2d8b8adcb5617a638a0c4548684c7c70"
  fn: "defaultIsm()(address)"
  is: "0xec48e52d960e54a179f70907bf28b105813877ee"
  says: "the older Mailbox's default is this module"
  for:
  - what
  - evidence-3
  - notes
- id: "mb-owner"
  call: "0x35231d4c2d8b8adcb5617a638a0c4548684c7c70"
  fn: "owner()(address)"
  is: "0x12c5ab61fe17df9c65739dba73df294708f78d23"
  says: "the Safe 0x12c5ab61 owns the older Mailbox"
  for:
  - justification
  - notes
- id: "liq-ism"
  call: "0x9954a0d5c9ac7e4a3687f9b08c0ff272f9d0dc71"
  fn: "interchainSecurityModule()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the router 0x9954a0d5 names no module, so the Mailbox's default applies"
  for:
  - what
  - evidence-3
  - notes
- id: "liq-owner"
  call: "0x9954a0d5c9ac7e4a3687f9b08c0ff272f9d0dc71"
  fn: "owner()(address)"
  is: "0x12c5ab61fe17df9c65739dba73df294708f78d23"
  says: "the router 0x9954a0d5 belongs to 0x12c5ab61"
  for:
  - justification
  - evidence-3
  - notes
- id: "liq-sw"
  call: "0x9954a0d5c9ac7e4a3687f9b08c0ff272f9d0dc71"
  data: "0x0e72cc06000000000000000000000000ec48e52d960e54a179f70907bf28b105813877ee"
  is: "0x"
  from: "0x12c5ab61fe17df9c65739dba73df294708f78d23"
  says: "its owner names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "liq-sw-other"
  call: "0x9954a0d5c9ac7e4a3687f9b08c0ff272f9d0dc71"
  data: "0x0e72cc06000000000000000000000000ec48e52d960e54a179f70907bf28b105813877ee"
  reverts: true
  from: "0x2a6a1e655aa8e37c3a50c96a631a49ad9a7967d0"
  says: "the token route's owner cannot"
  for:
  - justification
  - notes
- id: "cnt-ism"
  call: "0xb1ab5600bb510bed4487c97ab16da9e84dda45e8"
  fn: "interchainSecurityModule()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the counter 0xb1ab5600 names no module, so the Mailbox's default applies"
  for:
  - what
  - evidence-3
  - notes
- id: "cnt-owner"
  call: "0xb1ab5600bb510bed4487c97ab16da9e84dda45e8"
  fn: "owner()(address)"
  is: "0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba"
  says: "the counter 0xb1ab5600 belongs to 0xa7eccdb9"
  for:
  - justification
  - evidence-3
  - notes
- id: "cnt-sw"
  call: "0xb1ab5600bb510bed4487c97ab16da9e84dda45e8"
  data: "0x0e72cc06000000000000000000000000ec48e52d960e54a179f70907bf28b105813877ee"
  is: "0x"
  from: "0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba"
  says: "its owner names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "cnt-sw-other"
  call: "0xb1ab5600bb510bed4487c97ab16da9e84dda45e8"
  data: "0x0e72cc06000000000000000000000000ec48e52d960e54a179f70907bf28b105813877ee"
  reverts: true
  from: "0x2a6a1e655aa8e37c3a50c96a631a49ad9a7967d0"
  says: "the token route's owner cannot"
  for:
  - justification
  - notes
- id: "ica-ism"
  call: "0xe0be420779cad6e2bea1e4f7c02f996d9ed1fcb5"
  fn: "interchainSecurityModule()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the account router 0xe0be4207 names no module, so the Mailbox's default applies"
  for:
  - what
  - evidence-3
  - notes
- id: "ica-owner"
  call: "0xe0be420779cad6e2bea1e4f7c02f996d9ed1fcb5"
  fn: "owner()(address)"
  is: "0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba"
  says: "the account router 0xe0be4207 belongs to 0xa7eccdb9"
  for:
  - justification
  - evidence-3
  - notes
- id: "ica-sw"
  call: "0xe0be420779cad6e2bea1e4f7c02f996d9ed1fcb5"
  data: "0x0e72cc06000000000000000000000000ec48e52d960e54a179f70907bf28b105813877ee"
  is: "0x"
  from: "0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba"
  says: "its owner names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "ica-sw-other"
  call: "0xe0be420779cad6e2bea1e4f7c02f996d9ed1fcb5"
  data: "0x0e72cc06000000000000000000000000ec48e52d960e54a179f70907bf28b105813877ee"
  reverts: true
  from: "0x2a6a1e655aa8e37c3a50c96a631a49ad9a7967d0"
  says: "the token route's owner cannot"
  for:
  - justification
  - notes
- id: "safe-not-token"
  call: "0x8d052eeb81477634450102e2463820744046bd6d"
  data: "0x0e72cc06000000000000000000000000ec48e52d960e54a179f70907bf28b105813877ee"
  reverts: true
  from: "0x12c5ab61fe17df9c65739dba73df294708f78d23"
  says: "the Mailbox's owner cannot switch the token route"
  for:
  - justification
  - notes
- id: "ad2-no-owner"
  call: "0xff1137243698caa18ee364cc966cf0e02a4e6327"
  fn: "owner()(address)"
  reverts: true
  says: "the second Aave adapter 0xff113724 answers no owner call"
  for:
  - evidence-3
  - notes
- id: "ad2-no-setter"
  selector: "0xff1137243698caa18ee364cc966cf0e02a4e6327"
  fn: "setInterchainSecurityModule(address)"
  absent: true
  says: "the second Aave adapter 0xff113724 has no module setter"
  for:
  - evidence-3
  - notes
- id: "test-no-owner"
  call: "0xbc3cfeca7df5a45d61bc60e7898e63670e1654ae"
  fn: "owner()(address)"
  reverts: true
  says: "the test recipient 0xbc3cfeca answers no owner call"
  for:
  - evidence-3
  - notes
- id: "test-no-setter"
  selector: "0xbc3cfeca7df5a45d61bc60e7898e63670e1654ae"
  fn: "setInterchainSecurityModule(address)"
  absent: true
  says: "the test recipient 0xbc3cfeca has no module setter"
  for:
  - evidence-3
  - notes
- id: "ad2-off-137"
  call: "0xed42a7d8559a463722ca4bed50e0cc05a386b0e1"
  fn: "isReceiverBridgeAdapterAllowed(address,uint256)(bool)"
  args: ["0xff1137243698caa18ee364cc966cf0e02a4e6327", 137]
  is: false
  says: "Aave's controller doesn't accept 0xff113724 for chain 137 either"
  for:
  - notes
- id: "ad2-off-43114"
  call: "0xed42a7d8559a463722ca4bed50e0cc05a386b0e1"
  fn: "isReceiverBridgeAdapterAllowed(address,uint256)(bool)"
  args: ["0xff1137243698caa18ee364cc966cf0e02a4e6327", 43114]
  is: false
  says: "Aave's controller doesn't accept 0xff113724 for chain 43114 either"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2acae-3170-728f-930e-ac7887de72ce, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: the module names 4 of 6 validators for Arbitrum; 0x8d052eeb releases SOLID and holds none; the route's owner switches it with setInterchainSecurityModule."
  claims: "da517f8e79157678583ab3292d74040dc535b14ac9d3867e94a3681b4e493191"
- who: "skylenet:T-01a2acae-3170-728f-930e-ac7887de72ce, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: the module names 4 of 6 validators for Arbitrum; 0x8d052eeb releases SOLID and holds none; the route's owner switches it with setInterchainSecurityModule."
  claims: "07d68289b44cc0f4440c8a529b8186c6c3cc6a7e6dec70498a457bd00a109e26"
- who: "skylenet:T-01a2acae-3170-728f-930e-ac7887de72ce, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: the module names 4 of 6 validators for Arbitrum; 0x8d052eeb releases SOLID and holds none; the route's owner switches it with setInterchainSecurityModule."
  claims: "a3a7fac2c4a88031be617cf64ced38764e838a519dfce7e2650288295b522729"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. Seven contracts follow it: 0x2a6a1e65 alone switches the token route 0x8d052eeb, 0xa7eccdb9 its two routes, the Safe 0x12c5ab61 the router 0x9954a0d5 and the Mailbox default; the two adapters (Aave refuses both) and a test recipient have no setter, so only the Mailbox's owner moves them. Three owners: MEDIUM by R1/R2, as the ruling also says."
  claims: "cc9117ab77c3476414de09da65d6bcffc536d0dfe607d2470cc39c882408b587"
related: []
---

## What happens

This older Hyperlane module decides whether a message is genuine: four of six validators must have signed it with ECDSA. Seven contracts still rely on it, one of them a token route that holds nothing now. A quantum attacker who derives four keys can fake a message to any of them.

## Evidence

- [The module](https://etherscan.io/address/0xec48e52d960e54a179f70907bf28b105813877ee#code) recovers each signature with ECDSA and wants four of the six validators it lists for a message from Arbitrum.
- [One route](https://etherscan.io/address/0x8d052eeb81477634450102e2463820744046bd6d) names this module and pays out its token on a message that passes; it holds none at the block.
- [The older Mailbox](https://etherscan.io/address/0x35231d4c2d8b8adcb5617a638a0c4548684c7c70) uses this module by default. Three more routes follow it, with two other owners, and three contracts cannot name a module at all.

## Reviewer notes

### Mechanism

verify(metadata, message) checks the validator set in the metadata against a stored commitment, recovers four signatures with ecrecover and matches them to that set. The module is the default of an older Mailbox, 0x35231d4c. Seven contracts rely on it; ten more addresses that used this Mailbox are left out, since they are accounts, cannot receive a message or have no route left. The token route 0x8d052eeb names it and accepts messages from Arbitrum. A token router with Circle and Portal adapters (0x9954a0d5), a message counter (0xb1ab5600) and an interchain account router (0xe0be4207) name no module, so they follow the Mailbox's default, which is this one. Two old Aave adapters (0x6abb61be, 0xff113724) and a test recipient (0xbc3cfeca) have no owner and no module setter, so only the Mailbox's owner can move them. Aave's cross-chain controller refuses messages from both adapters for the only chains it supports (Polygon and Avalanche), so a forged message through them releases nothing. The module's owner 0x12c5ab61 can enroll other validators, but only ECDSA ones. The route releases its token, SOLID, on a passing message; it holds none at the block. Rated MEDIUM (step 3 with R1/R2, the owner, 2026-12-25): no single owner can switch every route. The account 0x2a6a1e65 owns the token route 0x8d052eeb. The account 0xa7eccdb9 owns 0xb1ab5600 and 0xe0be4207. The Safe 0x12c5ab61 owns 0x9954a0d5, and also the Mailbox and this module: it can move every route that follows the default, but not the token route, which names this module itself.

### Checks

- eth_getCode at block 26,700,000: 8,630 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x12c5ab61fe17df9c65739dba73df294708f78d23
- Sourcify for 0xec48e52d960e54a179f70907bf28b105813877ee: verified, name MultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: value today: the route has not been used since block 18,386,522 and holds nothing.
- the route 0x8d052eeb: owner 0x2a6a1e65; it releases SOLID and holds none at the block
- the adapters 0x6abb61be and 0xff113724: no owner and no module setter; it holds no ETH and no SOLID; Aave's controller refuses it for the only chains it supports
- the controller 0xed42a7d8 supports only chains 137 and 43114 and does not allow the adapter on either

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader (#5309): checks re-run at the block; LOW by the route owner's setter (#5229).
- 2026-12-25: LOW stands under the owner's answer of 2026-12-25.
- 2026-12-26: LOW to MEDIUM (step 3 with R1/R2, #5330): the card named two of its seven routes. The seven have three owners, and none can switch all of them.
