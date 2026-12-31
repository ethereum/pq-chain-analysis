---
id: walletsimple-8d1f2ebf-fixed-ecdsa-signers
format: 2
title: Two forged keys empty this wallet, whose three signers can never change
status: candidate
severity: CRITICAL
justification: Two forged keys take everything; the signers were fixed at the start and can only pay the money out.
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-12-30
block: 26740000
contract:
  address: '0x8d1f2ebfaccf1136db76fdd1b86f1dede2d23852'
  name: WalletSimple
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x8d1f2ebfaccf1136db76fdd1b86f1dede2d23852#code
  proxy_of: null
  copies: 230959
  family: '0x3980451255e493e58008161f3645447b7f50756ea57a9af29b3dae54da936f0d'
  upgradeable: 'no'
  admin: null
value:
  usd: 661936
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Move everything to a wallet that checks post-quantum signatures before the signer keys can be recovered.
evidence_level: executed
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review23 (finding review)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: HIGH
- study: eip-8151-impact
  who: Claude (source read, one real transaction replayed four ways; not reviewed by a person)
  date: 2026-11-19
  by: ai-assisted
  verdict: confirmed
  rating: ''
  pattern: PQ-12
related:
- walletsimple-bd02c511-fixed-ecdsa-signers
checks:
- id: recover
  source: '0x8d1f2ebfaccf1136db76fdd1b86f1dede2d23852'
  file: WalletSimple.sol
  line: 265
  has: return ecrecover(operationHash, v, r, s);
  says: the second signer's approval is recovered with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: two
  source: '0x8d1f2ebfaccf1136db76fdd1b86f1dede2d23852'
  file: WalletSimple.sol
  line: 224
  has: if (otherSigner == msg.sender) {
  says: it must come from another signer than the sender
  for:
  - what
  - evidence-1
- id: fixed
  source: '0x8d1f2ebfaccf1136db76fdd1b86f1dede2d23852'
  file: WalletSimple.sol
  line: 64
  has: signers = allowedSigners;
  says: the three signers are set once, when the wallet is created, and no function changes them
  for:
  - what
  - justification
  - action
  - evidence-3
- id: signer-1
  call: '0x8d1f2ebfaccf1136db76fdd1b86f1dede2d23852'
  fn: isSigner(address)(bool)
  args:
  - '0xce5a9e4db86a612e03cc8ccb2e8418ad4a62c17a'
  is: 'true'
  says: one of the three signers
  for:
  - what
- id: signer-1-plain
  code: '0xce5a9e4db86a612e03cc8ccb2e8418ad4a62c17a'
  is: empty
  says: that signer is a plain account with an ECDSA key
  for:
  - what
- id: signer-2
  call: '0x8d1f2ebfaccf1136db76fdd1b86f1dede2d23852'
  fn: isSigner(address)(bool)
  args:
  - '0x80eef57651767e236069d75400281189daff2152'
  is: 'true'
  says: one of the three signers
  for:
  - what
- id: signer-2-plain
  code: '0x80eef57651767e236069d75400281189daff2152'
  is: empty
  says: that signer is a plain account with an ECDSA key
  for:
  - what
- id: signer-3
  call: '0x8d1f2ebfaccf1136db76fdd1b86f1dede2d23852'
  fn: isSigner(address)(bool)
  args:
  - '0xd2c82f2e5fa236e114a81173e375a73664610998'
  is: 'true'
  says: one of the three signers
  for:
  - what
- id: signer-3-plain
  code: '0xd2c82f2e5fa236e114a81173e375a73664610998'
  is: empty
  says: that signer is a plain account with an ECDSA key
  for:
  - what
- id: two-keys
  call: '0x8d1f2ebfaccf1136db76fdd1b86f1dede2d23852'
  data: '0x39125215000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000044095ea7b3000000000000000000000000bebebebebebebebebebebebebebebebebebebebeffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417da52e7ec8f3005dec362cc708cea407614f621224321e33541cd13ffb25dacc57163176002fd1be040c57ee86d2711a0311700e8726234bd9570e424a64b3571c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2853dc9ca40d012969e25360cce0d9d326b24a86'
  override:
    '0x8d1f2ebfaccf1136db76fdd1b86f1dede2d23852':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563': '0x0000000000000000000000002853dc9ca40d012969e25360cce0d9d326b24a86'
        '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e564': '0x0000000000000000000000005cb6f3e6499d1f068b33351d0cae4b68cdf501bf'
  is: 0x
  says: 'one test signer key sends and another signs: the wallet runs the call, here one that lets an attacker spend
    any USDC it holds'
  for:
  - what
  - evidence-2
  - justification
- id: one-key
  call: '0x8d1f2ebfaccf1136db76fdd1b86f1dede2d23852'
  data: '0x39125215000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000044095ea7b3000000000000000000000000bebebebebebebebebebebebebebebebebebebebeffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417da52e7ec8f3005dec362cc708cea407614f621224321e33541cd13ffb25dacc57163176002fd1be040c57ee86d2711a0311700e8726234bd9570e424a64b3571c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2853dc9ca40d012969e25360cce0d9d326b24a86'
  override:
    '0x8d1f2ebfaccf1136db76fdd1b86f1dede2d23852':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000009': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x290decd9548b62a8d60345a988386fc84ba6bc95484008f6362f93160ef3e563': '0x0000000000000000000000002853dc9ca40d012969e25360cce0d9d326b24a86'
  reverts: true
  says: with one test signer key the same call is refused
  for:
  - evidence-2
reviews: []
---

## What happens

This is a wallet with three signers. One signer sends a payment and a second one approves it with an ECDSA signature. A quantum attacker who recovers two of the three keys can pay everything out to itself. The signers were set once, so no key can be replaced.

## Evidence

- [sendMultiSig](https://etherscan.io/address/0x8d1f2ebfaccf1136db76fdd1b86f1dede2d23852#code) takes the sender as one signer and recovers the other from an ECDSA signature.
- In a simulation, two test signer keys make [the wallet](https://etherscan.io/address/0x8d1f2ebfaccf1136db76fdd1b86f1dede2d23852) run a call of the attacker's choice, here one that lets it spend any USDC the wallet holds; with one key the call is refused.
- The three signers are set once in [the code](https://etherscan.io/address/0x8d1f2ebfaccf1136db76fdd1b86f1dede2d23852#code), and no function adds or replaces one.

## Reviewer notes

### Mechanism

The same code family as 0xbd02c51150a4ab6ce97b9de2025644594f3e75b8 (the same code), whose reviewed card (walletsimple-bd02c511-fixed-ecdsa-signers) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,740,000 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Given to the script for this address and asked through the card's checks that name them: its three signers, read with signers(0) to signers(2) at the block.
- Left out here: check all-ether and what rests on it (notes), because it gives FAIL: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '.

### History

- 2026-12-30: Written by script from the reviewed card of the same code (walletsimple-bd02c511-fixed-ecdsa-signers), by tools/copies.py; no reader has read this address.
