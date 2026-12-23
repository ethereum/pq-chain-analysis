---
id: bsktutils-87bc6e9e-rotate-signer-before-migrating
format: 2
title: BSKT signature checker refuses its signer once that key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner can replace it first, and in-kind exits need
  no signature.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x87bc6e9ecbc3cab23f35748766270c9a29b9d9e2'
  name: BSKTUtils
  code: verified
  code_url: https://etherscan.io/address/0x21f9ada382d473890c49e512155d406d05658337#code
  proxy_of: '0x21f9ada382d473890c49e512155d406d05658337'
  copies: 1
  upgradeable: 'yes'
  admin: '0xaedff09a3c7f64b954f0da64193226cfa29a40de'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with updateSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x21f9ada382d473890c49e512155d406d05658337'
  file: contracts/utils/BSKTUtils.sol
  line: 79
  has: address recoveredSigner = ecrecover(ethSignedMessageHash, v, r, s);
  says: verifySignature recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x21f9ada382d473890c49e512155d406d05658337'
  file: contracts/utils/BSKTUtils.sol
  line: 82
  has: if (recoveredSigner != signer) return false;
  says: the result must equal the stored signer, else it returns false
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x21f9ada382d473890c49e512155d406d05658337'
  file: contracts/utils/BSKTUtils.sol
  lines:
  - 45
  - 49
  has: function updateSigner(address _signer) external onlyOwner {
  says: the owner can replace the signer with any non-zero address
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no1271
  selector: '0x21f9ada382d473890c49e512155d406d05658337'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: signer
  call: '0x87bc6e9ecbc3cab23f35748766270c9a29b9d9e2'
  fn: signer()(address)
  is: '0xe6032a0AAEE260fEb92BCB4b9958DC97DCA9b449'
  says: the proxy is initialized with a signer
  for:
  - what
- id: signer-eoa
  code: '0xe6032a0aaee260feb92bcb4b9958dc97dca9b449'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: owner
  call: '0x87bc6e9ecbc3cab23f35748766270c9a29b9d9e2'
  fn: owner()(address)
  is: '0x6A50fc17CAa9734929E9C0CF802c388443FBa0Cf'
  says: the owner that can call updateSigner
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-eoa
  nonce: '0x6a50fc17caa9734929e9c0cf802c388443fba0cf'
  min: 111
  says: the owner is an account that has sent transactions
  for:
  - action
  - evidence-3
  - justification
- id: owner-code
  code: '0x6a50fc17caa9734929e9c0cf802c388443fba0cf'
  is: empty
  says: the owner has no code at the block
  for:
  - action
  - evidence-3
  - justification
- id: factoryutils
  call: '0xfca3732ca3b501b9b2971065d4b5aeb889b5563a'
  fn: bsktUtils()(address)
  is: '0x87bc6e9ecbc3cab23f35748766270c9a29b9d9e2'
  says: the basket factory 0xfca3732c names this proxy as its signature verifier
  for:
  - evidence-2
  - what
- id: factorypaused
  call: '0xfca3732ca3b501b9b2971065d4b5aeb889b5563a'
  fn: paused()(bool)
  is: false
  says: the factory is not paused at the block
  for:
  - evidence-2
- id: baskets
  call: '0xfca3732ca3b501b9b2971065d4b5aeb889b5563a'
  fn: totalBSKT()(uint256)
  is: 133
  says: the factory has created 133 baskets
  for:
  - what
- id: basketsold
  call: '0xfca3732ca3b501b9b2971065d4b5aeb889b5563a'
  fn: totalBSKT()(uint256)
  is: 133
  at: 25800000
  says: no basket was created between block 25,800,000 and the pinned block
  for:
  - notes
- id: basketfactory
  call: '0xb066b37e032d5e38fc44ad9933192908e8449f3f'
  fn: factory()(address)
  is: '0xfca3732ca3b501b9b2971065d4b5aeb889b5563a'
  says: the basket 0xb066b37e belongs to that factory
  for:
  - evidence-2
  - what
- id: lp
  call: '0xfeab924680afaf31b3ad8bb7b4d86279bb3e24fd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x328b067a74e3d38fe6eb42fbad24adcd4a6ff3fd'
  is: 950156651445443302145
  says: the account 0x328b067a holds that basket's LP tokens
  for:
  - notes
- id: inkind
  call: '0xb066b37e032d5e38fc44ad9933192908e8449f3f'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x328b067a74e3d38fe6eb42fbad24adcd4a6ff3fd'
  override:
    '0xfeab924680afaf31b3ad8bb7b4d86279bb3e24fd':
      stateDiff:
        '0xf1b2537435f5ec2a69f5be1f923bf73f98c445f67e398394783a2fa4efbf9517': '0x00000000000000000000000000000000000000000000ffffffffffffffffffff'
  is: 0x
  says: with the LP approved to the basket, the holder's in-kind withdraw(uint256) runs without a signature
  for:
  - justification
  - what
- id: ethnosig
  call: '0xb066b37e032d5e38fc44ad9933192908e8449f3f'
  data: '0xf56b774d0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x328b067a74e3d38fe6eb42fbad24adcd4a6ff3fd'
  override:
    '0xfeab924680afaf31b3ad8bb7b4d86279bb3e24fd':
      stateDiff:
        '0xf1b2537435f5ec2a69f5be1f923bf73f98c445f67e398394783a2fa4efbf9517': '0x00000000000000000000000000000000000000000000ffffffffffffffffffff'
  reverts_with: '0x4be6321b'
  says: the basket's ETH withdrawal without a signature reverts with this verifier's InvalidSignatureLength
  for:
  - what
- id: ethbadsig
  call: '0xb066b37e032d5e38fc44ad9933192908e8449f3f'
  data: '0xf56b774d0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041abababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababab1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x328b067a74e3d38fe6eb42fbad24adcd4a6ff3fd'
  override:
    '0xfeab924680afaf31b3ad8bb7b4d86279bb3e24fd':
      stateDiff:
        '0xf1b2537435f5ec2a69f5be1f923bf73f98c445f67e398394783a2fa4efbf9517': '0x00000000000000000000000000000000000000000000ffffffffffffffffffff'
  reverts_with: '0x2adfdc30'
  says: with a 65-byte signature the signer did not make, the ETH withdrawal is refused
  for:
  - evidence-2
  - what
- id: ethstub
  call: '0xb066b37e032d5e38fc44ad9933192908e8449f3f'
  data: '0xf56b774d0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041abababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababab1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x328b067a74e3d38fe6eb42fbad24adcd4a6ff3fd'
  override:
    '0xfeab924680afaf31b3ad8bb7b4d86279bb3e24fd':
      stateDiff:
        '0xf1b2537435f5ec2a69f5be1f923bf73f98c445f67e398394783a2fa4efbf9517': '0x00000000000000000000000000000000000000000000ffffffffffffffffffff'
    '0x87bc6e9ecbc3cab23f35748766270c9a29b9d9e2':
      code: '0x600160005260206000f3'
  reverts_with: '0x5e0a829b'
  says: with this verifier stubbed to answer true, the same withdrawal passes the signature step and fails later
  for:
  - evidence-2
  - what
- id: basketcode
  bytecode: '0x9caa35406af655fe16c50744874a369f2ba8bb87'
  has: 63cd93bf4f
  says: the basket code calls verifySignature(uint256,address[],uint256[],bytes[],bytes)
  for:
  - what
- id: beacon
  call: '0xae255f7657e4a1efffdfa8e6043617f0dff5025e'
  fn: implementation()(address)
  is: '0x9caa35406af655fe16c50744874a369f2ba8bb87'
  says: the factory's basket beacon points at that basket code
  for:
  - what
- id: factory-verifies
  selector: '0xcfd5475a19252f37bb35a55b6ba9010281ec58a3'
  fn: verifySignature(uint256,address[],uint256[],bytes[],bytes)
  says: the factory's own code also calls verifySignature
  for:
  - what
- id: inkind-anyone
  call: '0xb066b37e032d5e38fc44ad9933192908e8449f3f'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xfeab924680afaf31b3ad8bb7b4d86279bb3e24fd':
      stateDiff:
        '0x8df201bd27f2966348a2a146b04f0d259c4e6d127bc13c15dc7ac7298c950197': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
        '0x49975b5af6d8d2ca41a4c3e93e8848bb9c4a7db1d21cf361c06e8b7264ad1ae0': '0x00000000000000000000000000000000000000000000ffffffffffffffffffff'
  is: 0x
  says: an LP holder who is not the basket owner withdraws in kind with no signature
  for:
  - what
- id: contrib-nosig
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x0f9772640000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x36600060003760006000366000662386f26fc1000073b066b37e032d5e38fc44ad9933192908e8449f3f5af13d600060003e3d6000fd'
  reverts_with: '0x4be6321b'
  says: an ETH contribution (0.01 ETH, forwarded by a stub) with no signature is refused by this verifier
  for:
  - what
- id: contrib-badsig
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x0f9772640000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041abababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababab1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x36600060003760006000366000662386f26fc1000073b066b37e032d5e38fc44ad9933192908e8449f3f5af13d600060003e3d6000fd'
  reverts_with: '0x2adfdc30'
  says: 'an ETH contribution with a 65-byte signature the signer did not make is refused: contributions need the
    signer too'
  for:
  - what
- id: ownerpath-signed
  call: '0xb066b37e032d5e38fc44ad9933192908e8449f3f'
  data: '0xa7db9d410000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000002540be3ff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x328b067a74e3d38fe6eb42fbad24adcd4a6ff3fd'
  override:
    '0xfeab924680afaf31b3ad8bb7b4d86279bb3e24fd':
      stateDiff:
        '0xf1b2537435f5ec2a69f5be1f923bf73f98c445f67e398394783a2fa4efbf9517': '0x00000000000000000000000000000000000000000000ffffffffffffffffffff'
  reverts_with: '0x4be6321b'
  says: the basket owner's function 0xa7db9d41 also goes through the verifier
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-87bc6e9e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: if the signer migrates, not only ETH withdrawals stop: ETH contributions to baskets (by
    anyone), the basket owner''s signed function 0xa7db9d41, and the factory''s own verifySignature path stop too;
    the card should say signed ETH deposits and withdrawals (and signed basket operations) stop, in-kind withdrawals
    continue (the card was edited after this answer)'
- who: reader-126, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BSKTUtils EIP-1967 proxy (added for implementation 0x21f9ada3): verifySignature accepts only
    a 65-byte ECDSA signature from the stored signer (no ERC-1271 path); the live owner replaces it with updateSigner.
    Basket factory 0xfca3732c names this proxy; its 133 baskets use it for ETH contributions, ETH withdrawals and
    signed owner calls; in-kind withdrawals need no signature. Re-rated LOW to INFORMATIONAL (migration notice).
    Refuter objected that the card named only ETH withdrawals; what-2 now names contributions and other signed calls,
    with the refuter''s checks; resubmitted and accepted.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: 65-byte ECDSA vs stored signer, factory names proxy, contributions/withdrawals refused unsigned, in-kind exit open, owner updateSigner. PQ-17 INF fits."
  claims: "79e0738f308c1adae09988290e17f8d6662b581084846dddcfcee829a0f7883a"
related: []
---

## What happens

The 133 baskets of a basket factory ask this contract whether swap data was signed by one stored key, recovered with ECDSA, before paying out ETH. If that key moves to real code, ETH contributions, ETH withdrawals and other signed calls stop until the owner replaces it; in-kind exits still work.

## Evidence

- [verifySignature](https://etherscan.io/address/0x21f9ada382d473890c49e512155d406d05658337#code) recovers the signature with ecrecover and returns false unless it equals the stored signer.
- The [basket factory](https://etherscan.io/address/0xfca3732ca3b501b9b2971065d4b5aeb889b5563a) names this contract as its verifier, and its baskets ask it before an ETH withdrawal.
- [updateSigner](https://etherscan.io/address/0x21f9ada382d473890c49e512155d406d05658337#code) lets the [owner](https://etherscan.io/address/0x6a50fc17caa9734929e9c0cf802c388443fba0cf), a plain account, set a new signer.

## Reviewer notes

### Mechanism

The proxy runs BSKTUtils (implementation 0x21f9ada3). verifySignature (lines 59-85) is a view: it reverts if the deadline has passed, hashes deadline, tokens, weights and swap data with the Ethereum signed-message prefix, splits a 65-byte signature (line 97 reverts on any other length) and calls ecrecover (line 79); it returns false unless the result equals the stored signer (line 82). There is no ERC-1271 branch and no code-size check, so a signer whose account takes real code gets no recovery under EIP-8151 and every call returns false. updateSigner (lines 45-49, onlyOwner) writes a new non-zero signer. At block 26,438,999 the proxy is initialized, its signer is 0xe6032a0a (no code, nonce 0, a key that never sent a transaction, presumed live) and its owner is 0x6a50fc17 (no code, nonce 111). Callers: the basket factory 0xfca3732c (a proxy deployed by the same owner, not paused) returns this proxy from bsktUtils() and has created 133 baskets, none since block 25,800,000; its baskets are beacon proxies whose code 0x9caa3540 calls verifySignature. On basket 0xb066b37e, with the LP holder's allowance set by a state override, withdrawETH without a signature reverts with InvalidSignatureLength, with a 65-byte foreign signature it is refused, and with this proxy's code replaced by a stub answering true it passes the signature step. withdraw(uint256), the in-kind exit, runs with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the implementation has no isValidSignature(bytes32,bytes) selector, and splitSignature accepts only 65 bytes for ecrecover (lines 93-118).
- Ruled out: an uninitialized proxy anyone could set up: initialize ran here (signer and owner are set at the block); the implementation itself has initializers disabled in its constructor (line 31) and its own row is settled separately.
- Ruled out: a fixed signer: updateSigner (lines 45-49) replaces it, and the owner is a plain account with 111 transactions, so it can act.
- Ruled out: a fault that breaks with nobody migrating: the recovery is a plain ecrecover with all gas forwarded, no fixed gas amount.
- Ruled out: funds at stake here: the proxy holds no ETH or priced tokens at the block; it only answers view calls.
- Ruled out: a newer Alvara-style factory 0x7c884c83 uses a different verifier (0x6cb1057c), filed on its own; this proxy is still named by the older factory 0xfca3732c, which is not paused.
- Ruled out: whether the factory's basket creation also needs this signature: its code holds the verifySignature selector once, but no call here shows which function uses it, so the card does not say so.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
