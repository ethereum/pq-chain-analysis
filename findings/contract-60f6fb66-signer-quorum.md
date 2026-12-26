---
id: contract-60f6fb66-signer-quorum
format: 2
title: "Hyperlane module for chain 1397769044 trusts two of three ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys pass any message; the route's owner can switch it, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x60f6fb66e83cdb5044dd3dddd5495baaba61eb32"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x60f6fb66e83cdb5044dd3dddd5495baaba61eb32#code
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
  call: "0x60f6fb66e83cdb5044dd3dddd5495baaba61eb32"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0xac9508a3fa7b8e5f90dd41133e7059f8a3805aec", "0x755a36685d226a296ce0ee111d63155195ce9d40", "0x258154df8479b9e380226a6126e4a337734120d9"], 2]
  says: "the ISM answers with three validators and a threshold of 2"
  for:
  - evidence-1
  - what
- id: "tail"
  bytecode: "0x60f6fb66e83cdb5044dd3dddd5495baaba61eb32"
  has: "000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000ac9508a3fa7b8e5f90dd41133e7059f8a3805aec000000000000000000000000755a36685d226a296ce0ee111d63155195ce9d40000000000000000000000000258154df8479b9e380226a6126e4a337734120d900000000000000000000000000000000000000000000000000000000000000c0"
  says: "the code ends with the three validators, threshold 2 and the tail's length"
  for:
  - evidence-1
  - upgradeable
- id: "noowner"
  selector: "0x43d2b448339a46cd1264c19370962037901fc704"
  fn: "owner()"
  absent: true
  says: "the implementation holds no owner function"
  for:
  - notes
- id: "route-ism"
  call: "0x3878db7177f351ef73454cabf6cc2d9f45365cfc"
  data: "0xde523cf3"
  is: "0x00000000000000000000000060f6fb66e83cdb5044dd3dddd5495baaba61eb32"
  says: "the route names this module as its own module"
  for:
  - evidence-2
  - what
- id: "route-ism-slot"
  storage: "0x3878db7177f351ef73454cabf6cc2d9f45365cfc"
  slot: "0x66"
  is: "0x00000000000000000000000060f6fb66e83cdb5044dd3dddd5495baaba61eb32"
  says: "the route's own module slot holds 0x60f6fb66"
  for:
  - evidence-2
  - what
  - notes
- id: "route-owner"
  call: "0x3878db7177f351ef73454cabf6cc2d9f45365cfc"
  fn: "owner()(address)"
  is: "0x48404063ce801f30357347dbbc6f8ec8eb7ebf72"
  says: "the route is owned by 0x48404063"
  for:
  - justification
  - notes
- id: "default-ism"
  call: "0x0a7520ae3e228a43ae389da617a78c1af3e5c343"
  data: "0x6e5f516e"
  is: "0x00000000000000000000000060f6fb66e83cdb5044dd3dddd5495baaba61eb32"
  says: "the Mailbox's default module"
  for:
  - evidence-2
  - what
- id: "can-change"
  call: "0x0a7520ae3e228a43ae389da617a78c1af3e5c343"
  fn: "owner()(address)"
  is: "0x48404063ce801f30357347dbbc6f8ec8eb7ebf72"
  says: "the owner of the Mailbox, who sets its default module, a Safe that needs two signatures"
  for:
  - justification
  - action
  - notes
- id: safe-threshold
  call: '0x48404063ce801f30357347dbbc6f8ec8eb7ebf72'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe that needs two signatures
  for:
  - justification
  - notes
- id: safe-version
  call: '0x48404063ce801f30357347dbbc6f8ec8eb7ebf72'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner is a Safe 1.4.1
  for:
  - notes
- id: route-setter-owner
  call: '0x3878db7177f351ef73454cabf6cc2d9f45365cfc'
  data: '0x0e72cc0600000000000000000000000060f6fb66e83cdb5044dd3dddd5495baaba61eb32'
  from: '0x48404063ce801f30357347dbbc6f8ec8eb7ebf72'
  is: 0x
  says: the route owner can point the route at another module
  for:
  - justification
  - action
  - notes
- id: route-setter-other
  call: '0x3878db7177f351ef73454cabf6cc2d9f45365cfc'
  data: '0x0e72cc0600000000000000000000000060f6fb66e83cdb5044dd3dddd5495baaba61eb32'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: "sw-1"
  call: "0x3878db7177f351ef73454cabf6cc2d9f45365cfc"
  data: "0x0e72cc0600000000000000000000000060f6fb66e83cdb5044dd3dddd5495baaba61eb32"
  from: "0x48404063ce801f30357347dbbc6f8ec8eb7ebf72"
  is: "0x"
  says: "the owner of the route 0x3878db71 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x3878db7177f351ef73454cabf6cc2d9f45365cfc"
  data: "0x0e72cc0600000000000000000000000060f6fb66e83cdb5044dd3dddd5495baaba61eb32"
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
  note: "tools/verify_card.py, another model, from --prepare: Re-run on the node at block 26,700,000: every check holds. The module fixes 2 of 3 validators in code, the route path resolves to it, and one owner can switch every route to another module with one call (step 3, LOW)."
  claims: "f8a24c2a9420985fa43aea141fd512acf4df6dc128ed9fdc0a0d7b23a28400f2"
- who: "skylenet:T-01a2aab2-699a-75af-ad88-03f4a2f1762d, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run on the node at block 26,700,000: every check holds. The module fixes 2 of 3 validators in code, route 0x3878db71 names it as its own module, and owner 0x48404063 can switch it (step 3, LOW)."
  claims: "363fc275d06e95a918b828a9836cf4a4888784ff0f23eea7ee6ec1a965e00e14"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0x48404063, controls (setInterchainSecurityModule on 0x3878db71)); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "6c482914bb7b0f0ae43e544ffd7e12b48d8971fa2d4dedb546cac24f644c1c49"
related:
- contract-60f6fb66-fixed-signer
---
## What happens

This Hyperlane module decides whether a message from chain 1397769044 is genuine: two of its three validators must have signed it with ECDSA. One contract trusts it. A quantum attacker who derives two keys can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0x60f6fb66e83cdb5044dd3dddd5495baaba61eb32#code) names its three validators and the threshold of two in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0x3878db7177f351ef73454cabf6cc2d9f45365cfc) accepts messages from chain 1397769044 through this module, which it names as its own and which is the Mailbox's default.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers two signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module. They hold no priced token. No second module can pass the same messages, so the threshold that counts for the route is two. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0x48404063, controls (setInterchainSecurityModule on 0x3878db71). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x60f6fb66e83cdb5044dd3dddd5495baaba61eb32: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
