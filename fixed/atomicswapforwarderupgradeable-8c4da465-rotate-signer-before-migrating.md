---
id: atomicswapforwarderupgradeable-8c4da465-rotate-signer-before-migrating
format: 2
title: Backed swap forwarder stops if its authorising signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the signer with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c4da465c9ec2826b27d07ea9171d5f6b6e60f3e'
  name: AtomicSwapForwarderUpgradeable
  project: backed-finance
  code: verified
  code_url: https://etherscan.io/address/0x4456d2a748ea6d18b9e619cd5438b900803509b7#code
  proxy_of: '0x4456d2a748ea6d18b9e619cd5438b900803509b7'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa236948f731e0c79e0b807e6dbb57dbcebb04e22'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Move the forwarder signer to a separate key with setSigner before the owner account, which is also the signer,
  takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x4456d2a748ea6d18b9e619cd5438b900803509b7'
  file: contracts/swap/AtomicSwapForwarderUpgradeable.sol
  lines:
  - 392
  - 397
  has: recovered != signer
  says: the authorisation digest is recovered with ECDSA and must equal the stored signer, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x4456d2a748ea6d18b9e619cd5438b900803509b7'
  file: contracts/swap/AtomicSwapForwarderUpgradeable.sol
  lines:
  - 229
  - 233
  has: _verifyProxyAuthorization(
  says: executeSwap verifies the authorisation before moving any token
  for:
  - evidence-1
- id: rotate
  source: '0x4456d2a748ea6d18b9e619cd5438b900803509b7'
  file: contracts/swap/AtomicSwapForwarderUpgradeable.sol
  lines:
  - 134
  - 147
  has: signer = newSigner;
  says: the owner can replace the signer with a non-zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x8c4da465c9ec2826b27d07ea9171d5f6b6e60f3e'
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
  - notes
- id: signer
  call: '0x8c4da465c9ec2826b27d07ea9171d5f6b6e60f3e'
  fn: signer()(address)
  is: '0x5F7A4c11bde4f218f0025Ef444c369d838ffa2aD'
  says: the stored signer is the owner's account
  for:
  - action
  - evidence-2
  - justification
- id: signercode
  code: '0x5f7a4c11bde4f218f0025ef444c369d838ffa2ad'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: paused
  call: '0x8c4da465c9ec2826b27d07ea9171d5f6b6e60f3e'
  fn: paused()(bool)
  is: false
  says: forwarded swaps are not paused at the block
  for:
  - what
- id: team
  source: '0x4456d2a748ea6d18b9e619cd5438b900803509b7'
  file: contracts/swap/AtomicSwapForwarderUpgradeable.sol
  line: 21
  has: '@author Backed Finance AG'
  says: the verified source names Backed Finance as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-8c4da465, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AtomicSwapForwarderUpgradeable proxy: executeSwap needs an ECDSA signature from the one stored
    signer (also owner, code-less EOA); owner can rotate it with setSigner; not paused. Migration notice, INFORMATIONAL
    (was LOW). Refuter agrees.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: _verifyProxyAuthorization (AtomicSwapForwarderUpgradeable.sol:392-397) compares the ECDSA-recovered address to stored signer; onlyOwner setSigner (134-147) rotates it; unpaused, live, no 1271 path."
  claims: "603026470e9f858a8a250188c0be1381b2d39ffda0756745ea7255faeac42012"
related: []
---

## What happens

This forwarder lets an allowed wallet redeem a Backed swap quote when the stored signer has authorised that wallet with an ECDSA signature. If the signer's account takes real code, every forwarded swap reverts until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [executeSwap](https://etherscan.io/address/0x4456d2a748ea6d18b9e619cd5438b900803509b7#code) recovers the authorisation signature and reverts unless it matches the stored signer.
- [setSigner](https://etherscan.io/address/0x4456d2a748ea6d18b9e619cd5438b900803509b7#code) lets the [owner](https://etherscan.io/address/0x5f7a4c11bde4f218f0025ef444c369d838ffa2ad), which is also the signer, replace the signer.

## Reviewer notes

### Mechanism

executeSwap (lines 214-281) is whenNotPaused and nonReentrant; it requires the swap message to name this forwarder as source and destination, then calls _verifyProxyAuthorization (lines 378-398): it checks the deadline, recovers the EIP-712 digest over (quoteId, msg.sender, deadline) with ECDSA.tryRecover and reverts InvalidOwnerSignature unless the result equals the stored signer. Only then does it pull the caller's tokens, forward the swap to the underlying AtomicSwap proxy 0x837e5a6e and relay the output to the caller. setSigner (lines 134-147, onlyOwner) replaces the signer with any non-zero address other than the AtomicSwap's own signer. At the block the proxy is not paused; signer and owner are the same EOA 0x5f7a...a2ad (no code, 39,599 transactions), which also owns the proxy admin; there is no pending owner. The owner check is msg.sender, so the owner can still call setSigner after its account takes real code, but forwarded swaps stop until it does.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verifyProxyAuthorization only compares the recovered address (lines 392-397).
- Ruled out: a fixed gas amount: OpenZeppelin tryRecover calls ecrecover with all gas, so nothing breaks under the change by itself.
- Ruled out: a forwarded swap without the signer's authorisation: executeSwap is the only function that moves tokens, and it always verifies the authorisation; a wallet named in the quote can still swap directly on the underlying AtomicSwap, which is another act covered by that contract's own card.
- Ruled out: an unused implementation: this is the proxy, initialized (owner, signer and atomicSwap are set at the block).
- Ruled out: the underlying AtomicSwap's quote signer 0x48d0...ba4a: a separate key on another contract with its own card (atomicswapupgradeable-837e5a6e-rotate-signer-before-migrating).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
