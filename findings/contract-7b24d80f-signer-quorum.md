---
id: contract-7b24d80f-signer-quorum
format: 2
title: "Hyperlane module for chain 1943 trusts three of five ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Three forged keys pass any message; the route's owner can switch it, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x7b24d80f1a610e2549d196263166915230206575"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7b24d80f1a610e2549d196263166915230206575#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: "escrow"
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the routes to a module that checks post-quantum validator signatures."
evidence_level: bytecode
checks:
- id: "vt"
  call: "0x7b24d80f1a610e2549d196263166915230206575"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x6f173fd479df968314d55ea7f53ea883235a6cfc", "0x334d60ffdef4e3b5b4b99a5311fa89fd37aa6823", "0x67891a75654761b513188b835234e32f45b9269d", "0x657b019b19578d8a3ef30b88c4d3873d1b5acd80", "0xab15c194a1cf7d09587be2ec7adf39a2014a415f"], 3]
  says: "validatorsAndThreshold returns the five fixed validators and threshold 3"
  for:
  - evidence-1
  - what
- id: "tail"
  bytecode: "0x7b24d80f1a610e2549d196263166915230206575"
  has: "000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000050000000000000000000000006f173fd479df968314d55ea7f53ea883235a6cfc"
  says: "the code tail encodes threshold 3, five validators and the first of them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0x75dce5ce0da64c6fd77a10689cd045391388e47c"
  has: "60408301526060820152600093849182805260015afa15"
  says: "the implementation calls ecrecover"
  for:
  - evidence-1
  - what
- id: "noowner"
  selector: "0x75dce5ce0da64c6fd77a10689cd045391388e47c"
  fn: "owner()"
  absent: true
  says: "the implementation has no owner function"
  for:
  - notes
- id: "route-ism"
  call: "0x20e2ae0fd98e6506284da95398909c4025c75746"
  data: "0xde523cf3"
  is: "0x0000000000000000000000007b24d80f1a610e2549d196263166915230206575"
  says: "the route names this module as its own module"
  for:
  - evidence-2
  - what
- id: "route-ism-slot"
  storage: "0x20e2ae0fd98e6506284da95398909c4025c75746"
  slot: "0x66"
  is: "0x0000000000000000000000007b24d80f1a610e2549d196263166915230206575"
  says: "the route's own module slot holds 0x7b24d80f"
  for:
  - evidence-2
  - what
  - notes
- id: "route-owner"
  call: "0x20e2ae0fd98e6506284da95398909c4025c75746"
  fn: "owner()(address)"
  is: "0x88999248a629a7db08e6f68991e0a4757402841b"
  says: "the route is owned by 0x88999248"
  for:
  - justification
  - notes
- id: "default-ism"
  call: "0x2a100bf6b03f5b63c2850e19d1a106f3ba9cb51a"
  data: "0x6e5f516e"
  is: "0x0000000000000000000000007b24d80f1a610e2549d196263166915230206575"
  says: "the Mailbox's default module"
  for:
  - evidence-2
  - what
- id: "holds-20e2ae"
  call: "0x74950fc112473caba58193c6bf6412a6f1e4d7d2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x20e2ae0fd98e6506284da95398909c4025c75746"]
  is: "6331642033732028852159955"
  says: "the route 0x20e2ae0f holds 6,331,642.03 wVTRS"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0x2a100bf6b03f5b63c2850e19d1a106f3ba9cb51a"
  fn: "owner()(address)"
  is: "0x88999248a629a7db08e6f68991e0a4757402841b"
  says: "the owner of the Mailbox, who sets its default module, one account"
  for:
  - justification
  - action
  - notes
- id: owner-code
  code: '0x88999248a629a7db08e6f68991e0a4757402841b'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-sent
  nonce: '0x88999248a629a7db08e6f68991e0a4757402841b'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: route-handle
  source: '0x7dc9f8317488956bc5a5e3d1d1cae71cd4f71324'
  file: lib/hyperlane-monorepo/solidity/contracts/client/Router.sol
  has: ) external payable virtual override onlyMailbox {
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
  lines:
  - 97
  - 110
- id: route-router
  source: '0x7dc9f8317488956bc5a5e3d1d1cae71cd4f71324'
  file: lib/hyperlane-monorepo/solidity/contracts/client/Router.sol
  line: 103
  has: require(_router == _sender, "Enrolled router does not match sender");
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
- id: route-pay
  source: '0x7dc9f8317488956bc5a5e3d1d1cae71cd4f71324'
  file: contracts/VitreusHypCollateral.sol
  has: abi.encodeCall(IERC20.transfer, (_recipient, _amount))
  says: a delivered message transfers the token to the recipient
  for:
  - what
  - evidence-2
  lines:
  - 201
  - 205
- id: mailbox-process
  source: '0x2a100bf6b03f5b63c2850e19d1a106f3ba9cb51a'
  file: lib/hyperlane-monorepo/solidity/contracts/Mailbox.sol
  line: 236
  has: ism.verify(_metadata, _message),
  says: the Mailbox delivers a message only after the recipient's module verifies it
  for:
  - what
  - evidence-2
- id: route-setter-owner
  call: '0x20e2ae0fd98e6506284da95398909c4025c75746'
  data: '0x0e72cc060000000000000000000000007b24d80f1a610e2549d196263166915230206575'
  from: '0x88999248a629a7db08e6f68991e0a4757402841b'
  is: 0x
  says: the route owner can point the route at another module
  for:
  - justification
  - action
  - notes
- id: route-setter-other
  call: '0x20e2ae0fd98e6506284da95398909c4025c75746'
  data: '0x0e72cc060000000000000000000000007b24d80f1a610e2549d196263166915230206575'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: "sw-1"
  call: "0x20e2ae0fd98e6506284da95398909c4025c75746"
  data: "0x0e72cc060000000000000000000000007b24d80f1a610e2549d196263166915230206575"
  from: "0x88999248a629a7db08e6f68991e0a4757402841b"
  is: "0x"
  says: "the owner of the route 0x20e2ae0f names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x20e2ae0fd98e6506284da95398909c4025c75746"
  data: "0x0e72cc060000000000000000000000007b24d80f1a610e2549d196263166915230206575"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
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
  claims: "1dd0bef5961ca8fd2bb7f5f5928a9152b0123c27fdc856c256b7884ba1dcda15"
- who: "skylenet:T-01a2aab2-699a-75af-ad88-03f4a2f1762d, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run on the node at block 26,700,000: every check holds. The module fixes 3 of 5 validators in code, route 0x20e2ae0f names it as its own module, and owner 0x88999248 can switch it (step 3, LOW)."
  claims: "73c5860c2904ce737f1d17999f4a81570533321a05e3428df9c9b3251cdf436a"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0x88999248, controls (setInterchainSecurityModule on 0x20e2ae0f)); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "43387dca7517cb7d4d09cc514d3d1f58cbe7c9018e5e026e459cf32b5554f6c3"
related:
- contract-7b24d80f-fixed-signer
---
## What happens

This Hyperlane module decides whether a message from chain 1943 is genuine: three of its five validators must have signed it with ECDSA. One contract trusts it. A quantum attacker who derives three keys can fake a message and take what they hold.

## Evidence

- [The module](https://etherscan.io/address/0x7b24d80f1a610e2549d196263166915230206575#code) names its five validators and the threshold of three in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0x20e2ae0fd98e6506284da95398909c4025c75746) holds 6,331,642.03 wVTRS and accepts messages from chain 1943 through this module, which it names as its own and which is the Mailbox's default.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module. They hold no priced token. 1 of them holds a token with no price here: 6,331,642.03 wVTRS. No second module can pass the same messages, so the threshold that counts for the route is three. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0x88999248, controls (setInterchainSecurityModule on 0x20e2ae0f). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x7b24d80f1a610e2549d196263166915230206575: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
