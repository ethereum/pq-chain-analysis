---
id: hawthornfactory-a69425b4-rotate-signer-before-migrating
format: 2
title: Hawthorn launches stop if the platform signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa69425b46985f3bb483b1db89a392d5c0ad4535f'
  name: HawthornFactory
  code: verified
  code_url: https://etherscan.io/address/0xa69425b46985f3bb483b1db89a392d5c0ad4535f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcb57bceb9bd080c153225acd028b906887d20e3f'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Install a new signer key with setSigner before the signer's account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: recover
  source: '0xa69425b46985f3bb483b1db89a392d5c0ad4535f'
  file: src/HawthornFactory.sol
  line: 556
  has: if (ECDSA.recover(quoteDigest(lh, startTick), signerSig) != signer) revert BadSignature();
  says: the platform signer's quote is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: verifycall
  source: '0xa69425b46985f3bb483b1db89a392d5c0ad4535f'
  file: src/HawthornFactory.sol
  line: 503
  has: _verify(lh, p.creator, creatorSig, startTick, signerSig);
  says: launch runs the signature check before deploying the token
  for:
  - what
- id: setsigner
  source: '0xa69425b46985f3bb483b1db89a392d5c0ad4535f'
  file: src/HawthornFactory.sol
  lines:
  - 301
  - 305
  has: function setSigner(address s) external onlyOwner {
  says: the owner can replace the stored signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cancel
  source: '0xa69425b46985f3bb483b1db89a392d5c0ad4535f'
  file: src/HawthornFactory.sol
  lines:
  - 459
  - 466
  has: if (msg.sender != e.creator) revert NotCreator();
  says: the creator cancels a pending deposit by a direct call, with no signer
  for:
  - what
- id: reclaim
  source: '0xa69425b46985f3bb483b1db89a392d5c0ad4535f'
  file: src/HawthornFactory.sol
  lines:
  - 480
  - 488
  has: if (block.timestamp <= e.deadline) revert TooEarly();
  says: the creator reclaims a stalled deposit after its deadline by a direct call
  for:
  - what
- id: escrow
  source: '0xa69425b46985f3bb483b1db89a392d5c0ad4535f'
  file: src/HawthornFactory.sol
  lines:
  - 447
  - 454
  has: 'creator: msg.sender,'
  says: deposits held by the factory belong to the creators who paid them
  for:
  - whose
- id: owner
  call: '0xa69425b46985f3bb483b1db89a392d5c0ad4535f'
  fn: owner()(address)
  is: '0xcb57bceb9bd080c153225acd028b906887d20e3f'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa69425b46985f3bb483b1db89a392d5c0ad4535f'
  fn: signer()(address)
  is: '0xcb57bceb9bd080c153225acd028b906887d20e3f'
  says: the stored platform signer is the owner's account
  for:
  - action
  - evidence-2
- id: relayer
  call: '0xa69425b46985f3bb483b1db89a392d5c0ad4535f'
  fn: relayer()(address)
  is: '0xcb57bceb9bd080c153225acd028b906887d20e3f'
  says: the relayer that sends launches is the same account
  for:
  - evidence-2
- id: signercode
  code: '0xcb57bceb9bd080c153225acd028b906887d20e3f'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
- id: unpaused
  call: '0xa69425b46985f3bb483b1db89a392d5c0ad4535f'
  fn: paused()(bool)
  is: false
  says: launches are not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a69425b4, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: kept
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: launch runs _verify, which compares the ECDSA-recovered quote signer with the stored signer, setSigner is owner-only (301-305), owner, signer and relayer are the same account without code, launches are unpaused, and creators can cancel or reclaim deposits by direct calls."
  claims: "00e65de03cdbaa58e5a3ab065c472e4c357a59a08a2942881efd2c636f3d8b2d"
related: []
---

## What happens

The factory launches a token only when the platform signer, a key stored in the contract, has signed the opening price with ECDSA. If that account takes real code, launches stop until the owner sets a new key with setSigner; creators can still cancel or reclaim deposits.

## Evidence

- [_verify](https://etherscan.io/address/0xa69425b46985f3bb483b1db89a392d5c0ad4535f#code) recovers the signer's quote with ECDSA and compares it with the stored signer.
- [setSigner](https://etherscan.io/address/0xa69425b46985f3bb483b1db89a392d5c0ad4535f#code) lets the owner replace the key; one account without code is owner, signer and relayer.

## Reviewer notes

### Mechanism

launch (HawthornFactory.sol, lines 494-523) is callable only by the relayer and, unless paused, calls _verify (line 503). _verify checks the creator's signature through SignatureChecker (line 555), which asks an account with code through ERC-1271, then recovers the platform signer's Quote(launchHash, startTick) signature with ECDSA.recover and reverts unless it equals the stored signer (line 556). Under EIP-8151 a signer account with real code recovers nothing, so every launch reverts with BadSignature. setSigner (lines 301-305, onlyOwner) replaces the key. At the block the owner, signer, relayer, treasury and bootstrapper are one account, 0xcb57bceb9bd080c153225acd028b906887d20e3f, with no code; there is no pending owner and the factory is not paused. Escrowed deposits do not depend on the signer: cancel (lines 459-466) and reclaim (lines 480-488) refund the creator on a direct call by the creator.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the platform signer: line 556 uses ECDSA.recover only; the creator's check (line 555) does use SignatureChecker, which asks accounts with code through ERC-1271 (SignatureChecker.sol lines 23-28), so creators are not affected.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover uses Solidity's ecrecover, which forwards the available gas; the dossier lists no replay that fails under EIP-8151 alone.
- Ruled out: funds locked: deposits are refunded by cancel and reclaim, which need only the creator's own call, not the signer.
- Ruled out: no copies of this code and no dependents are listed in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
