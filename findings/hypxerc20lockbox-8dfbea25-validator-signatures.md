---
id: hypxerc20lockbox-8dfbea25-validator-signatures
format: 2
title: A retired ezETH bridge is shut, though forged signatures would satisfy it
status: confirmed
severity: LOW
justification: 'Shut: ezETH''s bridge token gives it a minting limit of zero. Only that token''s owner can raise it.'
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-30
block: 26740000
contract:
  address: '0x8dfbea2582f41c8c4eb25252bba392fd3c09449a'
  name: HypXERC20Lockbox
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x8dfbea2582f41c8c4eb25252bba392fd3c09449a#code
  proxy_of: '0xbfa836fb93eac973f88d1f75fe5a686de586e265'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: '0xa5b0d537cebe97f087dc5fe5732d70719caaec1d'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Never give this bridge a minting limit again.
evidence_level: executed
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LOW fits: limit zero (run refused), only the token's 3-of-5 Safe owner can raise it (raise run ok, stranger refused), and the bridge in use serves its one chain, Blast, with a 1,000 ezETH limit."
  claims: "0151cd949ee6db75e3a69a51935c88968dd74844177d74d1c58c09b25d41cece"
related: []
checks:
- id: ism
  call: '0x8dfbea2582f41c8c4eb25252bba392fd3c09449a'
  fn: interchainSecurityModule()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'the module that decides whether a message is genuine (zero: the Mailbox decides)'
  for:
  - what
  - notes
- id: mailbox
  call: '0x8dfbea2582f41c8c4eb25252bba392fd3c09449a'
  fn: mailbox()(address)
  is: '0xc005dc82818d67af737725bd4bf75435d065d239'
  says: messages come from Hyperlane's Mailbox
  for:
  - what
  - notes
- id: xerc20
  call: '0x8dfbea2582f41c8c4eb25252bba392fd3c09449a'
  fn: xERC20()(address)
  is: '0x2416092f143378750bb29b79ed961ab195cceea5'
  says: the bridge token it asks to mint
  for:
  - what
  - evidence-1
  - notes
- id: wrapped
  call: '0xbf5495efe5db9ce00f80364c8b423567e58d2110'
  fn: symbol()(string)
  is: ezETH
  says: what it pays out calls itself ezETH
  for:
  - what
  - notes
- id: default-ism
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  fn: defaultIsm()(address)
  is: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  says: the Mailbox's own module, which this bridge uses
  for:
  - what
  - notes
- id: validators
  call: '0x205c1935e36df95319698b923c434d1632365294'
  data: '0x2e0ed2340000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100013e31000000000000000000000000a34cedf9068c5dee726c67a4e1dcfcc2d6e2a7fd000000010000000000000000000000008dfbea2582f41c8c4eb25252bba392fd3c09449a000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000000000000000000000000000002386f26fc1000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a3600000000000000000000000054bb0036f777202371429e062fe6aee0d59442f9000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03'
  says: a message from Blast needs two of three validators, each with an ECDSA signature, in this module of its path
  for:
  - what
  - evidence-2
  - notes
- id: refused
  call: '0x8dfbea2582f41c8c4eb25252bba392fd3c09449a'
  data: '0x56d5d4750000000000000000000000000000000000000000000000000000000000013e31000000000000000000000000a34cedf9068c5dee726c67a4e1dcfcc2d6e2a7fd00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000000000000000000000000000002386f26fc10000'
  from: '0xc005dc82818d67af737725bd4bf75435d065d239'
  reverts_with: '0x0b6842aa'
  says: 'a message for 0.01 ezETH, delivered by the Mailbox, is refused: over the minting limit'
  for:
  - what
  - evidence-1
  - notes
- id: limit
  call: '0x2416092f143378750bb29b79ed961ab195cceea5'
  fn: mintingMaxLimitOf(address)(uint256)
  args:
  - '0x8dfbea2582f41c8c4eb25252bba392fd3c09449a'
  is: 0
  says: the bridge token gives this bridge a minting limit of zero
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: limit-setter
  call: '0x2416092f143378750bb29b79ed961ab195cceea5'
  fn: owner()(address)
  is: '0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a'
  says: the bridge token's owner sets the limits
  for:
  - justification
  - action
  - notes
- id: raise
  call: '0x2416092f143378750bb29b79ed961ab195cceea5'
  data: '0xa08d56540000000000000000000000008dfbea2582f41c8c4eb25252bba392fd3c09449a00000000000000000000000000000000000000000000003635c9adc5dea0000000000000000000000000000000000000000000000000003635c9adc5dea00000'
  from: '0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a'
  is: 0x
  says: one call by that owner opens it again
  for:
  - justification
  - action
  - notes
- id: raise-stranger
  call: '0x2416092f143378750bb29b79ed961ab195cceea5'
  data: '0xa08d56540000000000000000000000008dfbea2582f41c8c4eb25252bba392fd3c09449a00000000000000000000000000000000000000000000003635c9adc5dea0000000000000000000000000000000000000000000000000003635c9adc5dea00000'
  from: '0xbebebebebebebebebebebebebebebebebebebebe'
  reverts_with: '0x08c379a0'
  says: anyone else is refused
  for:
  - notes
- id: chains-here
  call: '0x8dfbea2582f41c8c4eb25252bba392fd3c09449a'
  fn: domains()(uint32[])
  is:
  - 81457
  says: this bridge has 1 chain
  for:
  - evidence-3
  - notes
- id: chains-in-use
  call: '0xc59336d8edda9722b4f1ec104007191ec16f7087'
  fn: domains()(uint32[])
  is:
  - 42161
  - 8453
  - 81457
  - 56
  - 252
  - 59144
  - 34443
  - 10
  - 143
  - 57073
  - 196
  - 9745
  - 130
  - 988
  - 480
  says: the bridge in use, 0xc59336d8, serves 15, all of those among them
  for:
  - evidence-3
  - justification
  - notes
- id: limit-in-use
  call: '0x2416092f143378750bb29b79ed961ab195cceea5'
  fn: mintingMaxLimitOf(address)(uint256)
  args:
  - '0xc59336d8edda9722b4f1ec104007191ec16f7087'
  is: 1000000000000000000000
  says: that one may mint 1,000 ezETH at a time
  for:
  - evidence-3
  - justification
  - notes
- id: setter-threshold
  call: '0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a'
  fn: getThreshold()(uint256)
  is: 3
  says: that account is a Safe; so many owners must sign
  for:
  - notes
- id: setter-owners
  call: '0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a'
  fn: getOwners()(address[])
  is:
  - '0x0241e41c3a6e1c7e322b976db22a3eb2adef4bcc'
  - '0xec8f3975cf04eba38bcf51f3297667abc992c40e'
  - '0x7111434ab5018d4db90e8b1e214d44ad537e5870'
  - '0xa724796812276dddf1dc65df91e11c1933a72371'
  - '0xfaff23c643c89f6c8f2abe3d08e207591af93d1c'
  says: that Safe's owners
  for:
  - notes
---

## What happens

This Hyperlane bridge paid out ezETH on messages from Blast. Validators' ECDSA signatures prove a message, and a quantum attacker can forge them. The bridge token now gives this bridge a minting limit of zero, so every message fails. Another bridge took over.

## Evidence

- A delivered message is refused, because [the bridge token](https://etherscan.io/address/0x2416092f143378750bb29b79ed961ab195cceea5#readContract) lets [this bridge](https://etherscan.io/address/0x8dfbea2582f41c8c4eb25252bba392fd3c09449a) mint nothing.
- A message from Blast needs two of three [validators](https://etherscan.io/address/0x205c1935e36df95319698b923c434d1632365294#readContract), who sign with ECDSA keys.
- [The bridge in use](https://etherscan.io/address/0xc59336d8edda9722b4f1ec104007191ec16f7087#readContract) serves the chain that this one served, with the same token.

## Reviewer notes

### Mechanism

Hyperlane's Mailbox calls handle once the bridge's module has accepted the message. The bridge then has xERC20 0x2416092f mint and trades that for ezETH in the lockbox. The mint fails with NotHighEnoughLimits, since the limit is zero. Its own owner, 0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba, can't raise the limit. The module path has more than one part; the validators named here are one of them, and all of them sign with ECDSA.

### Checks

- eth_getCode at block 26,740,000: 2,882 bytes
- EIP-1967 implementation slot at block 26,740,000: 0xbfa836fb93eac973f88d1f75fe5a686de586e265
- EIP-1967 admin slot at block 26,740,000: 0xa5b0d537cebe97f087dc5fe5732d70719caaec1d
- Sourcify for 0x8dfbea2582f41c8c4eb25252bba392fd3c09449a: verified, name TransparentUpgradeableProxy
- Sourcify for 0xbfa836fb93eac973f88d1f75fe5a686de586e265: verified, name HypXERC20Lockbox
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- Rated LOW by the closed-path rule (#5908; the census, 2026-12-30): the limit shuts it, only the bridge token's owner can raise it, and the bridge in use serves its chains with the same token, so nobody is stranded.
- Who can open it: the Safe 0xd1e66263, 3 of 5 owners.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26740000.
- 2026-12-30: filed as a dormant bridge (#209), after the census asked for a card per closed bridge.
