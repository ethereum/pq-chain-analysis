---
id: walletsimple-bd02c511-fixed-ecdsa-signers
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
  address: '0xbd02c51150a4ab6ce97b9de2025644594f3e75b8'
  name: WalletSimple
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xbd02c51150a4ab6ce97b9de2025644594f3e75b8#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 154051978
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
  source: '0xbd02c51150a4ab6ce97b9de2025644594f3e75b8'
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
  source: '0xbd02c51150a4ab6ce97b9de2025644594f3e75b8'
  file: WalletSimple.sol
  line: 224
  has: if (otherSigner == msg.sender) {
  says: it must come from another signer than the sender
  for:
  - what
  - evidence-1
  - notes
- id: fixed
  source: '0xbd02c51150a4ab6ce97b9de2025644594f3e75b8'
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
  call: '0xbd02c51150a4ab6ce97b9de2025644594f3e75b8'
  fn: isSigner(address)(bool)
  args:
  - '0xc6fc89ab8547c4d2902fc95ceb3c2b6ebe2ac091'
  is: true
  says: one of the three signers
  for:
  - what
  - notes
- id: signer-1-plain
  code: '0xc6fc89ab8547c4d2902fc95ceb3c2b6ebe2ac091'
  is: empty
  says: that signer is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: signer-2
  call: '0xbd02c51150a4ab6ce97b9de2025644594f3e75b8'
  fn: isSigner(address)(bool)
  args:
  - '0xe764f73bbe0b762bf7a81c1a8d2f1f6dc98dfbdb'
  is: true
  says: one of the three signers
  for:
  - what
  - notes
- id: signer-2-plain
  code: '0xe764f73bbe0b762bf7a81c1a8d2f1f6dc98dfbdb'
  is: empty
  says: that signer is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: signer-3
  call: '0xbd02c51150a4ab6ce97b9de2025644594f3e75b8'
  fn: isSigner(address)(bool)
  args:
  - '0x9c58bcb0084a50950e24d072fef5200bab279a64'
  is: true
  says: one of the three signers
  for:
  - what
  - notes
- id: signer-3-plain
  code: '0x9c58bcb0084a50950e24d072fef5200bab279a64'
  is: empty
  says: that signer is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: two-keys
  call: '0xbd02c51150a4ab6ce97b9de2025644594f3e75b8'
  data: '0x39125215000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000000000000000000000000651b28c97ceb726247200000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b76bb1a3a9b2b74740673df671c64d96fd6f9b90f2b8cb770774949b7dbe53ae4a79092ff34ccb72a38c3899a53c0ef07179e7981a435915b51644a9c37678d71c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2853dc9ca40d012969e25360cce0d9d326b24a86'
  override:
    '0xbd02c51150a4ab6ce97b9de2025644594f3e75b8':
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
  says: 'one test signer key sends and another signs: the wallet sends all its 29,841.25 ETH to an attacker'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: one-key
  call: '0xbd02c51150a4ab6ce97b9de2025644594f3e75b8'
  data: '0x39125215000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000000000000000000000000651b28c97ceb726247200000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b76bb1a3a9b2b74740673df671c64d96fd6f9b90f2b8cb770774949b7dbe53ae4a79092ff34ccb72a38c3899a53c0ef07179e7981a435915b51644a9c37678d71c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2853dc9ca40d012969e25360cce0d9d326b24a86'
  override:
    '0xbd02c51150a4ab6ce97b9de2025644594f3e75b8':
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

- [sendMultiSig](https://etherscan.io/address/0xbd02c51150a4ab6ce97b9de2025644594f3e75b8#code) takes the sender as one signer and recovers the other from an ECDSA signature.
- In a simulation, two test signer keys make [the wallet](https://etherscan.io/address/0xbd02c51150a4ab6ce97b9de2025644594f3e75b8) send all its ETH to an attacker; with one key the call is refused.
- The three signers are set once in [the code](https://etherscan.io/address/0xbd02c51150a4ab6ce97b9de2025644594f3e75b8#code), and no function adds or replaces one.

## Reviewer notes

### Mechanism

sendMultiSig is open to a signer (onlySigner). It hashes the destination, value, data, expiry and sequence number, recovers the second signer from the 65-byte signature, refuses the sender's own, and runs the call. sendMultiSigToken pays tokens the same way. The hash names no wallet, so an approval for one wallet also fits another with the same two signers.

A signer's account that moves to a post-quantum key inside a smart account can still send, but its approval stays an ECDSA recovery. So the old keys keep working here until the money has left.

### Checks

- eth_getCode at block 26,740,000: 3,575 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xbd02c51150a4ab6ce97b9de2025644594f3e75b8: verified, name WalletSimple
- value at block 26,740,000: 29,841.25 ETH + 38 priced tokens = $154,051,978
- The simulations add two test keys to the signers and clear the wallet's list of used sequence numbers with an override; the wallet runs its real code.
- Who paid in, by value (Etherscan, the last 1,000 transfers of each kind): 0x091f2cc4 11.6% (a contract); 0x6f6e8355 11.4% (a contract); 0xbd157e77 11.2% (a contract). None of this ties the balance to a signer, by the test of #6497.
- Rated CRITICAL by the owner's ruling of 2026-12-29 (#6482): nobody can change the check or the signers, and the signers paying the money out is no fix. It would be MEDIUM if the money is shown to be the signers' own.
- The team behind the wallet isn't named: the code is BitGo's, but nothing on chain says who runs this one.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-30: MEDIUM to CRITICAL (step 4 and #6482, the census on #6612): `whose: users` rested on where a payout goes, not on whose money it is. Checks, runs and value written again at block 26,740,000; back to a candidate.

### Questions

- Whose money does this wallet hold?
