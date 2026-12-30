---
id: walletsimple-0ac9fce7-walletsimple-ecdsa-signers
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
  address: '0x0ac9fce7636af8fa933068a3a5ecb71f8177c4f3'
  name: WalletSimple
  project: bitgo
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x0ac9fce7636af8fa933068a3a5ecb71f8177c4f3#code
  proxy_of: '0xe5dcdc13b628c2df813db1080367e929c1507ca0'
  copies: 4415
  family: '0xc3155d0082ab3efe91a75f7d99b0163c09ca274501ebb62b48bddd7af0e844bd'
  upgradeable: 'no'
  admin: null
value:
  usd: 24934256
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
  source: '0xe5dcdc13b628c2df813db1080367e929c1507ca0'
  file: contracts/WalletSimple.sol
  line: 546
  has: return ecrecover(operationHash, v, r, s);
  says: the second signer's approval is recovered with ecrecover
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: two
  source: '0xe5dcdc13b628c2df813db1080367e929c1507ca0'
  file: contracts/WalletSimple.sol
  line: 451
  has: require(otherSigner != msg.sender, 'Signers cannot be equal');
  says: it must come from another signer than the sender
  for:
  - what
  - evidence-1
  - notes
- id: fixed
  source: '0xe5dcdc13b628c2df813db1080367e929c1507ca0'
  file: contracts/WalletSimple.sol
  line: 77
  has: function init(address[] calldata allowedSigners) external onlyUninitialized {
  says: the three signers are set once, when the wallet is set up
  for:
  - what
  - justification
  - action
  - evidence-3
  - notes
- id: no-second-init
  call: '0x0ac9fce7636af8fa933068a3a5ecb71f8177c4f3'
  data: '0xc6044c4600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c00000000000000000000000002853dc9ca40d012969e25360cce0d9d326b24a86'
  from: '0xbebebebebebebebebebebebebebebebebebebebe'
  reverts_with: '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001c436f6e747261637420616c726561647920696e697469616c697a656400000000'
  says: they cannot be set again
  for:
  - justification
  - evidence-3
  - notes
- id: signer-1
  call: '0x0ac9fce7636af8fa933068a3a5ecb71f8177c4f3'
  fn: isSigner(address)(bool)
  args:
  - '0x76c08a8732ab79a773f4ebab0e38c33088bab6c8'
  is: true
  says: one of the three signers
  for:
  - what
  - notes
- id: signer-1-plain
  code: '0x76c08a8732ab79a773f4ebab0e38c33088bab6c8'
  is: empty
  says: that signer is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: signer-2
  call: '0x0ac9fce7636af8fa933068a3a5ecb71f8177c4f3'
  fn: isSigner(address)(bool)
  args:
  - '0x04a0142f4bf5f0ba49f7735d3097ed4e92345c88'
  is: true
  says: one of the three signers
  for:
  - what
  - notes
- id: signer-2-plain
  code: '0x04a0142f4bf5f0ba49f7735d3097ed4e92345c88'
  is: empty
  says: that signer is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: signer-3
  call: '0x0ac9fce7636af8fa933068a3a5ecb71f8177c4f3'
  fn: isSigner(address)(bool)
  args:
  - '0xc08fb884576cc89957e9058ef11587c468c2952f'
  is: true
  says: one of the three signers
  for:
  - what
  - notes
- id: signer-3-plain
  code: '0xc08fb884576cc89957e9058ef11587c468c2952f'
  is: empty
  says: that signer is a plain account with an ECDSA key
  for:
  - what
  - notes
- id: two-keys
  call: '0x0ac9fce7636af8fa933068a3a5ecb71f8177c4f3'
  data: '0x39125215000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000030b11c5ab59ce5b1e6b00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f83047ee89d8c2ba8ae508d2af308b3728642750be038ca5600cb3181c1086101f4cc716659a32ea45b21adc500229de0b8076339c3fbae3336d7cbef7e46cbb1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2853dc9ca40d012969e25360cce0d9d326b24a86'
  override:
    '0x0ac9fce7636af8fa933068a3a5ecb71f8177c4f3':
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
        '0x30deff21cfd3993d2ab3e1cc3a0c7d9542896c4683f525bce0ade6c6555ec953': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xc2974d978bf146b21ab0c9a20f6eab06436f9ddf5a461abde0d9f85982389be2': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: 'one test signer key sends and another signs: the wallet sends all its 14,371.29 ETH to an attacker'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: one-key
  call: '0x0ac9fce7636af8fa933068a3a5ecb71f8177c4f3'
  data: '0x39125215000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000030b11c5ab59ce5b1e6b00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f83047ee89d8c2ba8ae508d2af308b3728642750be038ca5600cb3181c1086101f4cc716659a32ea45b21adc500229de0b8076339c3fbae3336d7cbef7e46cbb1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2853dc9ca40d012969e25360cce0d9d326b24a86'
  override:
    '0x0ac9fce7636af8fa933068a3a5ecb71f8177c4f3':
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
        '0x30deff21cfd3993d2ab3e1cc3a0c7d9542896c4683f525bce0ade6c6555ec953': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000e496e76616c6964207369676e6572000000000000000000000000000000000000'
  says: with one test signer key the same call is refused
  for:
  - evidence-2
  - notes
---

## What happens

This is a wallet with three signers. One signer sends a payment and a second one approves it with an ECDSA signature. A quantum attacker who recovers two of the three keys can pay everything out to itself. The signers were set once, so no key can be replaced.

## Evidence

- [sendMultiSig](https://etherscan.io/address/0xe5dcdc13b628c2df813db1080367e929c1507ca0#code) takes the sender as one signer and recovers the other from an ECDSA signature.
- In a simulation, two test signer keys make [the wallet](https://etherscan.io/address/0x0ac9fce7636af8fa933068a3a5ecb71f8177c4f3) send all its ETH to an attacker; with one key the call is refused.
- The three signers are set once in [the code](https://etherscan.io/address/0xe5dcdc13b628c2df813db1080367e929c1507ca0#code), and no function adds or replaces one.

## Reviewer notes

### Mechanism

sendMultiSig is open to a signer (onlySigner). It hashes the destination, value, data, expiry and sequence number, recovers the second signer from the 65-byte signature, refuses the sender's own, and runs the call. sendMultiSigToken pays tokens the same way. The hash names no wallet, so an approval for one wallet also fits another with the same two signers.

A signer's account that moves to a post-quantum key inside a smart account can still send, but its approval stays an ECDSA recovery. So the old keys keep working here until the money has left.

### Checks

- eth_getCode at block 26,740,000: 45 bytes
- EIP-1167 clone of 0xe5dcdc13b628c2df813db1080367e929c1507ca0 (fixed in the code)
- the clone's target: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,740,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x0ac9fce7636af8fa933068a3a5ecb71f8177c4f3: not verified; Etherscan shows only a Similar Match of 0x63863008d18b5bc4bcde71c092a1591cd1ab731d, a lead
- Sourcify for 0xe5dcdc13b628c2df813db1080367e929c1507ca0: verified, name WalletSimple
- value at block 26,740,000: 14,371.29 ETH + 9 priced tokens = $24,934,256
- The simulations add two test keys to the signers and clear the wallet's list of used sequence numbers with an override; the wallet runs its real code.
- Who paid in, by value (Etherscan, the last 1,000 transfers of each kind): 0x100ae042 97.8% (a wallet sharing one of its three signers with this one). None of this ties the balance to a signer, by the test of #6497.
- Rated CRITICAL by the owner's ruling of 2026-12-29 (#6482): nobody can change the check or the signers, and the signers paying the money out is no fix. It would be MEDIUM if the money is shown to be the signers' own.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-12: value.whose set to users and backed by the source line that sends the wallet's value to the signed recipient (task #2225).
- 2026-12-30: HIGH to CRITICAL (step 4 and #6482, the census on #6612): `whose: users` rested on where a payout goes, not on whose money it is. Checks, runs and value written again at block 26,740,000; back to a candidate.

### Questions

- Whose money does this wallet hold?
