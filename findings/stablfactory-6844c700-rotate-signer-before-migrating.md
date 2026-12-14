---
id: stablfactory-6844c700-rotate-signer-before-migrating
format: 2
title: Stabl launches stop if the platform signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner replaces the key, but the owner is that
  same account.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6844c7000b5d7b8b6c7e7ca49c7945f1b73a88de'
  name: StablFactory
  project: stabl
  code: verified
  code_url: https://etherscan.io/address/0x6844c7000b5d7b8b6c7e7ca49c7945f1b73a88de#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2a57c244cba9b2724e02f00dc9ad02ad1e919ed6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Install a fresh signer key with setSigner before the account that holds it takes real code; that account
  is also the owner.
evidence_level: source
checks:
- id: recover
  source: '0x6844c7000b5d7b8b6c7e7ca49c7945f1b73a88de'
  file: src/StablFactory.sol
  lines:
  - 553
  - 558
  has: ECDSA.recover(quoteDigest(lh, startTick), signerSig) != signer
  says: the quote signature is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x6844c7000b5d7b8b6c7e7ca49c7945f1b73a88de'
  file: src/StablFactory.sol
  lines:
  - 303
  - 306
  has: function setSigner(address s) external onlyOwner
  says: the owner replaces the stored signer key
  for:
  - action
  - justification
  - what
- id: exits
  source: '0x6844c7000b5d7b8b6c7e7ca49c7945f1b73a88de'
  file: src/StablFactory.sol
  lines:
  - 461
  - 468
  has: if (msg.sender != e.creator) revert NotCreator();
  says: a creator cancels an unstarted deposit by direct call, without a signature
  for:
  - notes
- id: reclaim
  source: '0x6844c7000b5d7b8b6c7e7ca49c7945f1b73a88de'
  file: src/StablFactory.sol
  lines:
  - 482
  - 486
  has: if (msg.sender != e.creator) revert NotCreator();
  says: a creator reclaims a stalled deposit by direct call after the deadline
  for:
  - notes
- id: project
  source: '0x6844c7000b5d7b8b6c7e7ca49c7945f1b73a88de'
  file: src/StablFactory.sol
  lines:
  - 94
  - 95
  has: keccak256("Stabl")
  says: the contract's own signing domain names the platform Stabl
  for:
  - project
- id: signer-now
  call: '0x6844c7000b5d7b8b6c7e7ca49c7945f1b73a88de'
  fn: signer()(address)
  is: '0x2a57c244cba9b2724e02f00dc9ad02ad1e919ed6'
  says: the stored signer at the block
  for:
  - evidence-2
  - what
- id: owner-key
  call: '0x6844c7000b5d7b8b6c7e7ca49c7945f1b73a88de'
  fn: owner()(address)
  is: '0x2a57c244cba9b2724e02f00dc9ad02ad1e919ed6'
  says: the factory's owner is the same account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: relayer-now
  call: '0x6844c7000b5d7b8b6c7e7ca49c7945f1b73a88de'
  fn: relayer()(address)
  is: '0x2a57c244cba9b2724e02f00dc9ad02ad1e919ed6'
  says: the relayer that submits launches is the same account
  for:
  - notes
- id: live
  call: '0x6844c7000b5d7b8b6c7e7ca49c7945f1b73a88de'
  fn: paused()(bool)
  is: false
  says: the factory is not paused at the block
  for:
  - evidence-3
- id: key-code
  code: '0x2a57c244cba9b2724e02f00dc9ad02ad1e919ed6'
  is: empty
  says: the signer account holds no code today
  for:
  - evidence-2
- id: launch-tx
  tx: '0xc3e47fa6dbb079a70a40f4a9868e05795658b6fb4e9c9ab8a7551c7a13d1a2e8'
  to: '0x6844c7000b5d7b8b6c7e7ca49c7945f1b73a88de'
  ok: true
  says: a launch call reached the factory and succeeded in block 26,300,306
  for:
  - evidence-3
- id: launch-log
  logs: '0x6844c7000b5d7b8b6c7e7ca49c7945f1b73a88de'
  topic: '0xb5f0783796bd9eba057faa903f5b593290f121581ec0e6edd9df121fa1e71c9b'
  from: 26300306
  to: 26300308
  min: 1
  says: the factory's token-launch event is in that block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6844c700, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StablFactory (verified source): the onlyRelayer launch checks the platform quote with raw ECDSA.recover
    against the stored signer (line 558), with no ERC-1271 fallback for that key — the ERC-1271-capable helper beside
    it covers only the creator''s signature, so migrated creators keep launching. Re-rated LOW to INFORMATIONAL:
    PQ-17 migration notice — every launch reverts once the signer''s account takes real code, until the holder rotates
    it; the nuance the card states is that signer, owner, relayer and treasury are one codeless account (0x2a57c244cba9b2724e02f00dc9ad02ad1e919ed6,
    live, nonce 33), so once it takes real code setSigner is unreachable and ownership must move first — the rotation
    has to happen before. Creators exit by signature-less cancel and reclaim, so nothing locks (liveness). A real
    launch succeeded 19 days before the block. The project name ''stabl'' rests on the signing-domain strings in
    verified source; no ref check, so no stronger claim. Author and refuter agree (13 re-run checks); no correction
    to the draft.'
- who: "reader-88"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran ok; source shows quote sig via ECDSA.recover vs stored signer (StablFactory.sol:558), setSigner owner-only, signer=owner=keyless at block, no ERC-1271 path, no other launch."
  claims: "035c3ca97a9ad74ed24257e731e72be0ee57b95279d59e3bcdd74b52665356ca"
related: []
---

## What happens

A launch needs a quote signature from one stored platform key, checked with ECDSA. If that account takes real code, the recovery returns nothing and launches fail; a 7702 delegation still recovers. The same account is the factory's owner, so the key must be replaced before that account takes code.

## Evidence

- [launch](https://etherscan.io/address/0x6844c7000b5d7b8b6c7e7ca49c7945f1b73a88de#code) checks the quote signature with ECDSA against the stored signer.
- The [signer account](https://etherscan.io/address/0x2a57c244cba9b2724e02f00dc9ad02ad1e919ed6) is also the factory's owner and holds no code today.
- The factory [launched a token](https://etherscan.io/tx/0xc3e47fa6dbb079a70a40f4a9868e05795658b6fb4e9c9ab8a7551c7a13d1a2e8) about three weeks before the block, so the path is in use.

## Reviewer notes

### Mechanism

launch (src/StablFactory.sol lines 496-525) is onlyRelayer and calls _verify (lines 553-559) with two signatures. The creator's signature goes through SignatureChecker.isValidSignatureNow (SignatureChecker.sol lines 22-29): an account without code is recovered with ECDSA, an account with code is asked through its own ERC-1271 isValidSignature, so a creator whose account takes real code keeps working when the account answers. The platform's quote signature goes through ECDSA.recover (line 558); the helper calls the ecrecover opcode directly (ECDSA.sol line 142), and the recovered address must equal the storage variable signer (line 112). Under EIP-8151 the precompile returns nothing for an account with real code, so recover reverts and launch fails. signer is written at construction (line 297) and by setSigner (lines 303-307), owner-only. At block 26,438,999 signer, owner, relayer and treasury are all 0x2a57c244cba9b2724e02f00dc9ad02ad1e919ed6, an account with no code; paused is false; a launch ran at block 26,300,306 (about 19 days earlier) and its two recoveries both returned this account. An account with real code cannot send transactions, so once this one migrates even setSigner is out of its reach; ownership would have to move first. Deposits lock exactly the launch fee (line 439) for at most two hours (line 86); cancel (lines 461-468) and reclaim after the deadline (lines 482-490) need only the creator's direct call, so a stopped launch path strands no deposit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for the platform signer: none — the quote signature is recovered with ECDSA.recover only (line 558). The creator's signature is the ERC-1271-aware one (SignatureChecker.sol lines 22-29), so migrated creators keep launching.
- Ruled out: No fixed-gas recovery and no break with nobody migrating: the recover calls the ecrecover opcode with all gas (ECDSA.sol line 142), the scan recorded no gas constant, the traced launches succeeded at their gas limits, and the replay list for this family is empty.
- Ruled out: Not funds-locked: a Pending deposit is cancelled and a Processing one reclaimed by its creator with a direct call (lines 461-468, 482-490).
- Ruled out: Not a rechecked signature: the quote signature is checked in the same call that launches.
- Ruled out: The address is in use on its own: two successful launch calls reached it in the trace window; it is not implementation code behind a proxy.
- Ruled out: A second notice for the creator's signed path was considered and dropped: with code at the creator the check goes to the account's ERC-1271 answer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
