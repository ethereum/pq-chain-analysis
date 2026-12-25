---
id: contract-60f6fb66-signer-quorum
format: 2
title: "Hyperlane module for chain 1397769044 trusts two of three ECDSA validator keys"
status: candidate
severity: LOW
justification: "Two forged keys pass any message; the Mailbox's owner can change the default module, and a route can name its own."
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
  says: "the route names this module itself"
  for:
  - evidence-2
  - what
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
  says: "the owner of the Mailbox, who sets its default module"
  for:
  - justification
  - action
  - notes
- id: setter-owner
  call: '0x0a7520ae3e228a43ae389da617a78c1af3e5c343'
  data: '0xf794687a00000000000000000000000060f6fb66e83cdb5044dd3dddd5495baaba61eb32'
  from: '0x48404063ce801f30357347dbbc6f8ec8eb7ebf72'
  is: 0x
  says: the Mailbox owner can change its default module
  for:
  - justification
  - action
  - notes
- id: setter-other
  call: '0x0a7520ae3e228a43ae389da617a78c1af3e5c343'
  data: '0xf794687a00000000000000000000000060f6fb66e83cdb5044dd3dddd5495baaba61eb32'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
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
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-60f6fb66-fixed-signer
---

## What happens

This Hyperlane module decides whether a message from chain 1397769044 is genuine: two of its three validators must have signed it with ECDSA. One contract trusts it. A quantum attacker who derives two keys can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0x60f6fb66e83cdb5044dd3dddd5495baaba61eb32#code) names its three validators and the threshold of two in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0x3878db7177f351ef73454cabf6cc2d9f45365cfc) accepts messages from chain 1397769044 through this module, which it names itself.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers two signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module. They hold no priced token. No second module can pass the same messages, so the threshold that counts for the route is two. The route can be switched to another module with one setter call by the Mailbox owner 0x48404063ce801f30357347dbbc6f8ec8eb7ebf72.

### Checks

- eth_getCode at block 26,700,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- meta-proxy: the runtime pushes the implementation address in its code and delegatecalls it; the validators and threshold stand in its own code, so it is not upgradeable
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x60f6fb66e83cdb5044dd3dddd5495baaba61eb32: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: rating left open: the owner count is being finalized.

### Questions

- Rating open: the fewest owners who can switch all routes is being counted; the final list is pending.
