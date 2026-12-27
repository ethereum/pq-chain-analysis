---
id: contract-a9eee5de-signer-quorum
format: 2
title: "Hyperlane module for chain 9200 trusts two of three ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys pass any message; the route's owner can switch it, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xa9eee5dea04780ce0b1b1bce0a996d21d10d910e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa9eee5dea04780ce0b1b1bce0a996d21d10d910e#code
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
evidence_level: source
checks:
- id: "vt"
  call: "0xa9eee5dea04780ce0b1b1bce0a996d21d10d910e"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x389a41ee30dd967c4446a998cda5915016aaadc7", "0x72e3bd30851320e33b775e018536ee0a4e160995", "0x1a25ece52e61a16664dd233d0e834abe68d3b31a"], 2]
  says: "the ISM answers with these three validators and a threshold of 2"
  for:
  - evidence-1
  - what
- id: "tail"
  bytecode: "0xa9eee5dea04780ce0b1b1bce0a996d21d10d910e"
  has: "000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000389a41ee30dd967c4446a998cda5915016aaadc700000000000000000000000072e3bd30851320e33b775e018536ee0a4e1609950000000000000000000000001a25ece52e61a16664dd233d0e834abe68d3b31a00000000000000000000000000000000000000000000000000000000000000c0"
  says: "the stub's code ends with the three validators, threshold 2 and the tail's length"
  for:
  - evidence-1
  - upgradeable
- id: "noowner"
  selector: "0xbf25d8d83dfc1fdd094c58b177e8d3ff37cb833b"
  fn: "owner()"
  absent: true
  says: "the code holds no owner function"
  for:
  - notes
- id: "route-ism"
  call: "0x01f80bb8e78e79881e8ec7832fb6c2c59f64e353"
  data: "0xde523cf3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the route names no module of its own, so the Mailbox default applies"
  for:
  - evidence-2
  - what
- id: "default-ism"
  call: "0x287cf56e5b1435ae59bf9ce6443f055a0321a063"
  data: "0x6e5f516e"
  is: "0x000000000000000000000000a9eee5dea04780ce0b1b1bce0a996d21d10d910e"
  says: "the Mailbox's default module"
  for:
  - evidence-2
  - what
- id: "holds-01f80b"
  call: "0x9ca8530ca349c966fe9ef903df17a75b8a778927"
  fn: "balanceOf(address)(uint256)"
  args: ["0x01f80bb8e78e79881e8ec7832fb6c2c59f64e353"]
  is: "4849452690429558902409201229"
  says: "the route 0x01f80bb8 holds 4,849,452,690.43 LCAI"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0x287cf56e5b1435ae59bf9ce6443f055a0321a063"
  fn: "owner()(address)"
  is: "0xa95bcce605fd9a6ed570f33e5004af9de4946365"
  says: "the owner of the Mailbox, who sets its default module, a Safe that needs two signatures"
  for:
  - justification
  - action
  - notes
- id: "sw-1"
  call: "0x287cf56e5b1435ae59bf9ce6443f055a0321a063"
  data: "0xf794687a000000000000000000000000a9eee5dea04780ce0b1b1bce0a996d21d10d910e"
  from: "0xa95bcce605fd9a6ed570f33e5004af9de4946365"
  is: "0x"
  says: "the owner of the Mailbox names another default module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x287cf56e5b1435ae59bf9ce6443f055a0321a063"
  data: "0xf794687a000000000000000000000000a9eee5dea04780ce0b1b1bce0a996d21d10d910e"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: safe-threshold
  call: '0xa95bcce605fd9a6ed570f33e5004af9de4946365'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe that needs two signatures
  for:
  - justification
  - notes
- id: safe-version
  call: '0xa95bcce605fd9a6ed570f33e5004af9de4946365'
  fn: VERSION()(string)
  is: 1.5.0
  says: the owner is a Safe 1.5.0
  for:
  - notes
- id: route-handle
  source: '0x01c3c5f64734dae32242166899b30c77ef1ebf78'
  file: contracts/client/Router.sol
  has: ) external payable virtual override onlyMailbox {
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
  lines:
  - 97
  - 110
- id: route-router
  source: '0x01c3c5f64734dae32242166899b30c77ef1ebf78'
  file: contracts/client/Router.sol
  line: 103
  has: require(_router == _sender, "Enrolled router does not match sender");
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
- id: route-pay
  source: '0x01c3c5f64734dae32242166899b30c77ef1ebf78'
  file: contracts/token/libs/TokenCollateral.sol
  has: token.safeTransfer(_recipient, _amount);
  says: a delivered message pays the recipient from the route's balance
  for:
  - what
  - evidence-2
  line: 60
- id: mailbox-process
  source: '0x2ede6bb35eeff2ea1338fbc4183689359cbd5cb8'
  file: contracts/Mailbox.sol
  line: 236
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
  note: "tools/verify_card.py, another model, from --prepare: Re-run on the node at block 26,700,000: every check holds. The module fixes 2 of 3 validators in code, the route path resolves to it, and one owner can switch every route to another module with one call (step 3, LOW)."
  claims: "8da12056a27ecd126a9f3a4629cca3aac9725946fad67f8c6da434d6ec28dd24"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0xa95bcce6, controls (setDefaultIsm on the Mailbox)); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "f12b0a4817a6af5881fc05011ed106fb4df30b192802a3900770db5dd31471ea"
related:
- staticmessageidmultisigism-a9eee5de-fixed-signer
---
## What happens

This Hyperlane module decides whether a message from chain 9200 is genuine: two of its three validators must have signed it with ECDSA. One contract trusts it. A quantum attacker who derives two keys can fake a message and take what they hold.

## Evidence

- [The module](https://etherscan.io/address/0xa9eee5dea04780ce0b1b1bce0a996d21d10d910e#code) names its three validators and the threshold of two in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0x01f80bb8e78e79881e8ec7832fb6c2c59f64e353) holds 4,849,452,690.43 LCAI and accepts messages from chain 9200 through this module, the Mailbox's default for that chain.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers two signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module. They hold no priced token. 1 of them holds a token with no price here: 4,849,452,690.43 LCAI. No second module can pass the same messages, so the threshold that counts for the route is two. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0xa95bcce6, controls (setDefaultIsm on the Mailbox). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0xa9eee5dea04780ce0b1b1bce0a996d21d10d910e: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
