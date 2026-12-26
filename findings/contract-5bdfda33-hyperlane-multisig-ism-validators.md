---
id: contract-5bdfda33-hyperlane-multisig-ism-validators
format: 2
title: "Hyperlane module for Base trusts three of five ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Three forged keys pass any message; its routes have two owners, who would each have to name another module."
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x5bdfda33f5a1f81b6a526aeb2fc413a6523a116d"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5bdfda33f5a1f81b6a526aeb2fc413a6523a116d#code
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
evidence_level: bytecode
checks:
- id: "vt"
  call: "0x5bdfda33f5a1f81b6a526aeb2fc413a6523a116d"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x34a14934d7c18a21440b59dfe9bf132ce601457d", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0xb8cf45d7bab79c965843206d5f4d83bb866d6e86", "0xb9453d675e0fa3c178a17b4ce1ad5b1a279b3af9", "0xe957310e17730f29862e896709cce62d24e4b773"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x5bdfda33f5a1f81b6a526aeb2fc413a6523a116d"
  has: "00000000000000000000000034a14934d7c18a21440b59dfe9bf132ce601457d0000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000b8cf45d7bab79c965843206d5f4d83bb866d6e86000000000000000000000000b9453d675e0fa3c178a17b4ce1ad5b1a279b3af9000000000000000000000000e957310e17730f29862e896709cce62d24e4b773"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  has: "6020604051602081039080840390855afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0x5bdfda33f5a1f81b6a526aeb2fc413a6523a116d"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x5bdfda33f5a1f81b6a526aeb2fc413a6523a116d"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xe0d19eb19dbefe967a41ff7b650434b1c85011fc"
  data: "0xde523cf3"
  is: "0x000000000000000000000000255e1b6eca490812331c1d836f37f21aa7be88c9"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x255e1b6eca490812331c1d836f37f21aa7be88c9"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100002105010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e0d19eb19dbefe967a41ff7b650434b1c85011fc00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000004fb30f7030876def7a0f57f816a5558a9e4ac4c6000000000000000000000000da27a1aa43333b1446d2d200ca31ce6b7ca442fe"
  says: "0x255e1b6e wants two of its two modules, 0xda27a1aa among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0xda27a1aa43333b1446d2d200ca31ce6b7ca442fe"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100002105010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e0d19eb19dbefe967a41ff7b650434b1c85011fc00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000e4e5b614046ea85ed04015756ef9cab876f4a0ef"
  says: "for a message from Base, 0xda27a1aa hands the check to 0xe4e5b614"
  for:
  - evidence-2
- id: "step-3"
  call: "0xe4e5b614046ea85ed04015756ef9cab876f4a0ef"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100002105010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e0d19eb19dbefe967a41ff7b650434b1c85011fc00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000005bdfda33f5a1f81b6a526aeb2fc413a6523a116d00000000000000000000000097c8e7f68a49960e0de50d4e6e808b95417a0715"
  says: "0xe4e5b614 wants one of its two modules, 0x5bdfda33 among them"
  for:
  - evidence-2
  - evidence-3
- id: "can-change"
  call: "0xe0d19eb19dbefe967a41ff7b650434b1c85011fc"
  fn: "owner()(address)"
  is: "0xaced1b5e8b5ffe49b74e93b2c5ff1504558b7fd9"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0x97c8e7f68a49960e0de50d4e6e808b95417a0715"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000500000000000000000000000034a14934d7c18a21440b59dfe9bf132ce601457d0000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000b8cf45d7bab79c965843206d5f4d83bb866d6e86000000000000000000000000b9453d675e0fa3c178a17b4ce1ad5b1a279b3af9000000000000000000000000e957310e17730f29862e896709cce62d24e4b773"
  says: "the second module, with the same validators and a threshold of three"
  for:
  - evidence-3
- id: "sw-ism"
  call: "0x6e34d5f4e90ac603e4d832282a4696219e742480"
  fn: "interchainSecurityModule()(address)"
  is: "0xf5b0e5dbc75982a44025253612f98fbab146d161"
  says: "the route 0x6e34d5f4 names its own module"
  for:
  - notes
- id: "sw-path-1"
  call: "0xf5b0e5dbc75982a44025253612f98fbab146d161"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000021050000000000000000000000002e30e4c9bdb5a45e99b9cd9c9acdf11da55f95f4000000010000000000000000000000006e34d5f4e90ac603e4d832282a4696219e742480000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000162c202229268970f06480beed0e8a82725a5b60000000000000000000000000ff641195ef1a21784cc2346cce932ca3192a6a78"
  says: "for a message from Base to it, 0xf5b0e5db passes the check on to 0xff641195"
  for:
  - notes
- id: "sw-r1"
  call: "0x6e34d5f4e90ac603e4d832282a4696219e742480"
  data: "0x0e72cc060000000000000000000000005bdfda33f5a1f81b6a526aeb2fc413a6523a116d"
  from: "0xdbf7e43f1dbde40a67d80658ed4d53b809b5d43b"
  is: "0x"
  says: "the route's own owner names another module on the route in one call"
  for:
  - evidence-2
  - justification
  - action
  - notes
- id: "sw-r1-other"
  call: "0x6e34d5f4e90ac603e4d832282a4696219e742480"
  data: "0x0e72cc060000000000000000000000005bdfda33f5a1f81b6a526aeb2fc413a6523a116d"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-r2"
  call: "0xe0d19eb19dbefe967a41ff7b650434b1c85011fc"
  data: "0x0e72cc060000000000000000000000005bdfda33f5a1f81b6a526aeb2fc413a6523a116d"
  from: "0xaced1b5e8b5ffe49b74e93b2c5ff1504558b7fd9"
  is: "0x"
  says: "the route's own owner names another module on the route in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-r2-other"
  call: "0xe0d19eb19dbefe967a41ff7b650434b1c85011fc"
  data: "0x0e72cc060000000000000000000000005bdfda33f5a1f81b6a526aeb2fc413a6523a116d"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-path-2"
  call: "0xff641195ef1a21784cc2346cce932ca3192a6a78"
  fn: "module(uint32)(address)"
  args: [8453]
  is: "0xe4e5b614046ea85ed04015756ef9cab876f4a0ef"
  says: "for Base, 0xff641195 hands the check to 0xe4e5b614, which this module can satisfy"
  for:
  - what
  - notes
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review18 (implementation sources from Sourcify, full read of the live default-ISM tree, historical default
    ISM reads, Mailbox Process events)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: r-5bdfda33-r, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Re-settled after a requeue: the reader had briefly read a retired ISM as a retired copy (not
    affected), but AUTHOR.md lines 163-166 keep a dormant finding when a live key could restart the path. An immutable
    Hyperlane multisig ISM clone that no current route reaches; the 6-of-10 owner Safe could route to it again by
    one call: dormant LOW PQ-5 (candidate). Re-rated MEDIUM to LOW. A refuter agreed again.'
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: fixed 3-of-5 ECDSA set (StaticMultisigIsm.sol:25), default ISM no longer routes Base here (base-route, now); dormant state stated; PQ-17 sibling covers migration, not forgery."
  claims: "2100f9cccc43de3b156928a25270b1d1f02302f8fd570aaef22986b72b2bb065"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. Two routes reach it through modules of their own (owners 0xaced1b5e and 0xdbf7e43f, each can switch, others are refused), so it is not dormant; the other module route 1 needs, 0x4fb30f70, is an unpaused PausableIsm, so three keys suffice. Two owners: MEDIUM."
  claims: "9637345f8ae51b414d759640b75abacb0608edc7e88ea6529a976d28698d8182"
related: []
---

## What happens

This Hyperlane module decides whether a message from Base is genuine: three of its five validators must have signed it with ECDSA. Two contracts trust it. A quantum attacker who derives three keys can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0x5bdfda33f5a1f81b6a526aeb2fc413a6523a116d#code) names its five validators and the threshold of three in its own code, so nothing can change them.
- [One of them](https://etherscan.io/address/0xe0d19eb19dbefe967a41ff7b650434b1c85011fc) accepts messages from Base through this module.
- [A second module](https://etherscan.io/address/0x97c8e7f68a49960e0de50d4e6e808b95417a0715) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 2 of them reach this module, 2 through a module of their own. They hold no priced token. An aggregation module wants one of two: this module or 0x97c8e7f6, with the same validators and the same threshold, so three validator keys are enough for the route named above. Rated MEDIUM (exposure rubric, step 3): its routes have two owners, 0xaced1b5e, 0xdbf7e43f, who would each have to name another module by a setter call; up to ten is several (the owner's answer of 2026-12-25). Hyperlane's Safe 0x562dfaac isn't counted (R1/R2, the owner, 2026-12-25).

### Checks

- eth_getCode at block 26,700,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x5bdfda33f5a1f81b6a526aeb2fc413a6523a116d: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-26: LOW to MEDIUM (step 3 with R1/R2, #5330): it was called dormant, but two contracts reach it through modules of their own, and each has its own owner. Read again at block 26,700,000; the earlier question on this is answered.
