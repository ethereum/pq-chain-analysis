---
id: atomicswapupgradeable-837e5a6e-rotate-signer-before-migrating
format: 2
title: Backed swap desk stops if its quote signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x837e5a6e45f5f16c7306b591994dbd2adf09a932'
  name: AtomicSwapUpgradeable
  project: backed-finance
  code: verified
  code_url: https://etherscan.io/address/0x202bdae6ea5cb576c916cf2d2a83d5a21ea2624d#code
  proxy_of: '0x202bdae6ea5cb576c916cf2d2a83d5a21ea2624d'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd6ac916b9cb091d2ea1f83d810ba292758830b3d'
value:
  usd: 0
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Replace the quote signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x202bdae6ea5cb576c916cf2d2a83d5a21ea2624d'
  file: contracts/swap/AtomicSwapUpgradeable.sol
  lines:
  - 249
  - 254
  has: recoveredSigner != signer
  says: the quote digest is recovered with ECDSA and must equal the stored signer, else the swap reverts
  for:
  - evidence-1
  - justification
  - what
- id: transfers
  source: '0x202bdae6ea5cb576c916cf2d2a83d5a21ea2624d'
  file: contracts/swap/AtomicSwapUpgradeable.sol
  lines:
  - 259
  - 267
  has: _executeTransfer(
  says: a swap pulls the market maker's tokens in and Backed's pre-approved tokens out by transferFrom
  for:
  - what
  - whose
- id: allow
  source: '0x202bdae6ea5cb576c916cf2d2a83d5a21ea2624d'
  file: contracts/swap/AtomicSwapUpgradeable.sol
  lines:
  - 349
  - 352
  has: if (!allowedAddresses[message.incomingTransfer.from]) {
  says: the parties of a swap must be on the owner's allowlist
  for:
  - what
- id: rotate
  source: '0x202bdae6ea5cb576c916cf2d2a83d5a21ea2624d'
  file: contracts/swap/AtomicSwapUpgradeable.sol
  lines:
  - 424
  - 430
  has: signer = newSigner;
  says: the owner can replace the signer with any non-zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x837e5a6e45f5f16c7306b591994dbd2adf09a932'
  fn: owner()(address)
  is: '0x5F7A4c11bde4f218f0025Ef444c369d838ffa2aD'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerlive
  nonce: '0x5f7a4c11bde4f218f0025ef444c369d838ffa2ad'
  min: 39599
  says: the owner account sends transactions, so it is live
  for:
  - what
- id: signer
  call: '0x837e5a6e45f5f16c7306b591994dbd2adf09a932'
  fn: signer()(address)
  is: '0x48D01dA913f6Dca7a83833679F5014a81058Ba4a'
  says: the stored quote signer
  for:
  - justification
- id: signercode
  code: '0x48d01da913f6dca7a83833679f5014a81058ba4a'
  is: empty
  says: the signer has no code at the block
  for:
  - justification
- id: paused
  call: '0x837e5a6e45f5f16c7306b591994dbd2adf09a932'
  fn: paused()(bool)
  is: false
  says: swaps are not paused at the block
  for:
  - what
- id: team
  source: '0x202bdae6ea5cb576c916cf2d2a83d5a21ea2624d'
  file: contracts/swap/AtomicSwapUpgradeable.sol
  line: 41
  has: '@author Backed Finance AG'
  says: the verified source names Backed Finance as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-837e5a6e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x837e5a6e is Backed Finance''s AtomicSwap proxy (verified): a swap needs a quote signed by its
    one stored signer, recovered with ECDSA (lines 249-254), with no ERC-1271 path, so swaps stop if that signer''s
    account takes real code; the live owner replaces it with setSigner. Swaps are not paused. PQ-17, INFORMATIONAL
    (re-rated from LOW). Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: executeSwap reverts unless the recovered signer equals the stored signer (lines 249-254); setSigner (onlyOwner) rotates it; no other token path; all node checks ok at block 26438999"
  claims: "fca748096d91d303a38df3ec722393790e0e6ad1fb95cf5259eb5135b19077e8"
related: []
---

## What happens

This swap contract trades tokens between Backed and allowed market makers when a quote carries an ECDSA signature of one stored signer. If that signer's account takes real code, every swap reverts until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [executeSwap](https://etherscan.io/address/0x202bdae6ea5cb576c916cf2d2a83d5a21ea2624d#code) recovers the quote's signature and reverts unless it matches the stored signer.
- [setSigner](https://etherscan.io/address/0x202bdae6ea5cb576c916cf2d2a83d5a21ea2624d#code) lets the [owner](https://etherscan.io/address/0x5f7a4c11bde4f218f0025ef444c369d838ffa2ad) replace the signer.

## Reviewer notes

### Mechanism

executeSwap (lines 230-282) is whenNotPaused; it checks expiry and the quote id, then recovers the EIP-712 digest with ECDSA.tryRecover and reverts InvalidSignature unless the result equals the stored signer (lines 249-254). It then requires all four transfer parties to be allowlisted and pulls the market maker's tokens to Backed and Backed's pre-approved tokens to the market maker by transferFrom; the proxy itself holds nothing. setSigner (lines 424-433, onlyOwner) replaces the signer with any non-zero address. At the block the proxy is not paused, the signer 0x48d0...ba4a has no code and nonce 0 (it signs off-chain), and the owner 0x5f7a...a2ad is an EOA with 39,599 transactions; it also owns the proxy admin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: executeSwap only compares the recovered address (lines 249-254).
- Ruled out: a fixed gas amount: OpenZeppelin tryRecover calls ecrecover with all gas, so nothing breaks under the change by itself.
- Ruled out: a swap without a signature: no other function moves tokens; invalidateQuote only burns a quote id.
- Ruled out: the market maker's optional EIP-2612 permit is checked by the token, not by this contract; it is another contract's matter.
- Ruled out: an unused implementation: the proxy is initialized (owner and signer are set at the block).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
