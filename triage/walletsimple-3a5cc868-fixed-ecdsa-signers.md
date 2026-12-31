---
id: walletsimple-3a5cc868-fixed-ecdsa-signers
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
  address: '0x3a5cc8689d1b0cef2c317bc5c0ad6ce88b27d597'
  name: WalletSimple
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x3a5cc8689d1b0cef2c317bc5c0ad6ce88b27d597#code
  proxy_of: null
  copies: 230959
  family: '0x3980451255e493e58008161f3645447b7f50756ea57a9af29b3dae54da936f0d'
  upgradeable: 'no'
  admin: null
value:
  usd: 31004536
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
related: []
checks:
- id: recover
  source: '0x3a5cc8689d1b0cef2c317bc5c0ad6ce88b27d597'
  file: WalletSimple.sol
  line: 265
  has: return ecrecover(operationHash, v, r, s);
  says: the second signer's approval is recovered with ecrecover
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: two
  source: '0x3a5cc8689d1b0cef2c317bc5c0ad6ce88b27d597'
  file: WalletSimple.sol
  line: 224
  has: if (otherSigner == msg.sender) {
  says: it must come from another signer than the sender
  for:
  - what
  - evidence-1
  - notes
- id: fixed
  source: '0x3a5cc8689d1b0cef2c317bc5c0ad6ce88b27d597'
  file: WalletSimple.sol
  line: 64
  has: signers = allowedSigners;
  says: the three signers are set once, when the wallet is created, and no function changes them
  for:
  - what
  - justification
  - action
  - evidence-3
  - notes
- id: signer-1
  call: '0x3a5cc8689d1b0cef2c317bc5c0ad6ce88b27d597'
  fn: isSigner(address)(bool)
  args:
  - '0xd9d77776248c884fb1363e8b8defab6183789680'
  is: true
  says: one of the three signers
  for:
  - what
  - notes
- id: signer-1-plain
  code: '0xd9d77776248c884fb1363e8b8defab6183789680'
  is: empty
  says: that signer is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: signer-2
  call: '0x3a5cc8689d1b0cef2c317bc5c0ad6ce88b27d597'
  fn: isSigner(address)(bool)
  args:
  - '0x3290e22e5512889766b2606d8727902e36dccf9b'
  is: true
  says: one of the three signers
  for:
  - what
  - notes
- id: signer-2-plain
  code: '0x3290e22e5512889766b2606d8727902e36dccf9b'
  is: empty
  says: that signer is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: signer-3
  call: '0x3a5cc8689d1b0cef2c317bc5c0ad6ce88b27d597'
  fn: isSigner(address)(bool)
  args:
  - '0xb02c6c40a798184d5e012fbb1dc698977671f8fc'
  is: true
  says: one of the three signers
  for:
  - what
  - notes
- id: signer-3-plain
  code: '0xb02c6c40a798184d5e012fbb1dc698977671f8fc'
  is: empty
  says: that signer is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: two-keys
  call: '0x3a5cc8689d1b0cef2c317bc5c0ad6ce88b27d597'
  data: '0x39125215000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000000000000000000001cc43b3034e5f692c9700000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004196c2b4c16676ce03f383f5b241006bb7a49771ba7f1333e3cd4bf1feb3cdf3570faab8b1638a5408bf81cb07476991b6fc59bfa5c73c4717c46c944933d7dbbb1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2853dc9ca40d012969e25360cce0d9d326b24a86'
  override:
    '0x3a5cc8689d1b0cef2c317bc5c0ad6ce88b27d597':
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
  says: 'one test signer key sends and another signs: the wallet sends all its 8,490.38 ETH to an attacker'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: one-key
  call: '0x3a5cc8689d1b0cef2c317bc5c0ad6ce88b27d597'
  data: '0x39125215000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000000000000000000001cc43b3034e5f692c9700000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004196c2b4c16676ce03f383f5b241006bb7a49771ba7f1333e3cd4bf1feb3cdf3570faab8b1638a5408bf81cb07476991b6fc59bfa5c73c4717c46c944933d7dbbb1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2853dc9ca40d012969e25360cce0d9d326b24a86'
  override:
    '0x3a5cc8689d1b0cef2c317bc5c0ad6ce88b27d597':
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
  - notes
---

## What happens

This is a wallet with three signers. One signer sends a payment and a second one approves it with an ECDSA signature. A quantum attacker who recovers two of the three keys can pay everything out to itself. The signers were set once, so no key can be replaced.

## Evidence

- [sendMultiSig](https://etherscan.io/address/0x3a5cc8689d1b0cef2c317bc5c0ad6ce88b27d597#code) takes the sender as one signer and recovers the other from an ECDSA signature.
- In a simulation, two test signer keys make [the wallet](https://etherscan.io/address/0x3a5cc8689d1b0cef2c317bc5c0ad6ce88b27d597) send all its ETH to an attacker; with one key the call is refused.
- The three signers are set once in [the code](https://etherscan.io/address/0x3a5cc8689d1b0cef2c317bc5c0ad6ce88b27d597#code), and no function adds or replaces one.

## Reviewer notes

### Mechanism

sendMultiSig is open to a signer (onlySigner). It hashes the destination, value, data, expiry and sequence number, recovers the second signer from the 65-byte signature, refuses the sender's own, and runs the call. sendMultiSigToken pays tokens the same way. The hash names no wallet, so an approval for one wallet also fits another with the same two signers.

A signer's account that moves to a post-quantum key inside a smart account can still send, but its approval stays an ECDSA recovery. So the old keys keep working here until the money has left.

### Checks

- eth_getCode at block 26,740,000: 3,575 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x3a5cc8689d1b0cef2c317bc5c0ad6ce88b27d597: verified, name WalletSimple
- value at block 26,740,000: 8,490.38 ETH + 31 priced tokens = $31,004,536
- The simulations add two test keys to the signers and clear the wallet's list of used sequence numbers with an override; the wallet runs its real code.
- Who paid in, by value (Etherscan, the last 1,000 transfers of each kind): 0xaf1931c2 53.4% (a plain account); 0x439b4cc1 15.9% (a contract); 0x2877b273 11.7% (a contract). None of this ties the balance to a signer, by the test of #6497.
- Rated CRITICAL by the owner's ruling of 2026-12-29 (#6482): nobody can change the check or the signers, and the signers paying the money out is no fix. It would be MEDIUM if the money is shown to be the signers' own.
- The team behind the wallet isn't named: the code is BitGo's, but nothing on chain says who runs this one.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-30: MEDIUM to CRITICAL (step 4 and #6482, the census on #6612): `whose: users` rested on where a payout goes, not on whose money it is. Checks, runs and value written again at block 26,740,000; back to a candidate.

### Questions

- Whose money does this wallet hold?
