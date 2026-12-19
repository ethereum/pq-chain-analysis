---
id: contract-4080eba7-rotate-signer-before-migrating
format: 2
title: Claims stop if the claim signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can authorize another signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d'
  code: bytecode
  code_url: https://etherscan.io/address/0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x88f2d3031de86b8c09ea7209e32cc04eba5d88b8'
value:
  usd: 48385
  basis: held
activity:
  txs_90d: 755
impact: liveness
action: Authorize a new claim signer with the owner's signer setter before the current signer's account moves to
  real code.
evidence_level: bytecode
checks:
- id: sig-claim
  bytecode: '0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d'
  has: 63f573dd41
  says: the claim function that recovers the signer is in the code
  for:
  - justification
  - what
- id: signer
  call: '0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d'
  fn: authorizedSigner(address)(bool)
  args:
  - '0x88f2d3031de86b8c09ea7209e32cc04eba5d88b8'
  is: true
  says: the recovered signer is authorized at the block
  for:
  - justification
  - what
- id: owner
  call: '0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d'
  fn: owner()(address)
  is: '0x88f2d3031de86b8c09ea7209e32cc04eba5d88b8'
  says: the signer is also the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-signer
  bytecode: '0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d'
  has: 6331cb6105
  says: the owner-only function that sets an entry of the signer list is in the code
  for:
  - action
  - evidence-2
  - justification
- id: signer-eoa
  code: '0x88f2d3031de86b8c09ea7209e32cc04eba5d88b8'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: today
  tx: '0xfd19381b3f3f160f88a0131d4d970c84958843e5339686bb2c7ea0d047d364d8'
  to: '0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d'
  ok: true
  says: a real claim to this contract succeeded
  for:
  - evidence-1
  - what
- id: replay-code
  replay: '0xfd19381b3f3f160f88a0131d4d970c84958843e5339686bb2c7ea0d047d364d8'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signer under EIP-8151 the claim reverts
  for:
  - evidence-1
  - what
- id: replay-7702
  replay: '0xfd19381b3f3f160f88a0131d4d970c84958843e5339686bb2c7ea0d047d364d8'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the signer the claim still succeeds
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4080eba7, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified claim contract (755 calls in 90 days): a claim pays its caller only when a key
    in its stored signer list signed it with ECDSA (decompiled reading; selectors checked in the bytecode); the
    owner, also the one signer seen, sets signers (0x31cb6105). A signer that takes real code makes claims revert:
    a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL, a candidate on bytecode evidence. The
    refuter agreed: only the claim''s recipient can send it, no ERC-1271 path, a claim succeeds under EIP-8151 when
    nobody migrates, and the owner can add a signer or pause without migrating. whose stays empty. Read by the reader;
    no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claim path checks tryRecover result against mapping slot 7 (bytecode 0x1483); setSigner(address,bool) 0x31cb6105 writes slot 7, succeeds from owner and reverts 0x118cdaa7 for others"
  claims: "270d6bb1d49f777c84c7759d89ff4ea88d0afda03f05078b2b251f199e2dd0b1"
related: []
---

## What happens

This unverified claim contract pays a claim to its caller when a key in its stored signer list signed it with ECDSA. The one signer seen is also the owner. If that account moves to real code, claims revert; an EIP-7702 delegation keeps working.

## Evidence

- [A real claim](https://etherscan.io/tx/0xfd19381b3f3f160f88a0131d4d970c84958843e5339686bb2c7ea0d047d364d8) succeeds today and reverts when replayed with real code at the signer.
- [The bytecode](https://etherscan.io/address/0x4080eba7392e3a1824b5a4eba09d7307a5c51b2d#code) has an owner-only setter for the signer list.

## Reviewer notes

### Mechanism

Selector 0xf573dd41 (the claim) requires msg.sender to be the claim's recipient, a deadline not passed, an unused claim id and the contract not paused, then builds an EIP-712 digest (CLAIM_AUTHORIZATION_TYPEHASH) and recovers it with ecrecover via STATICCALL forwarding GAS; the recovered address must be set in the authorizedSigner map (selector 0xb2f398eb, mapping slot 7). Selector 0x31cb6105 (owner-only, Ownable2Step owner in slot 0) sets an entry of that map and emits SignerUpdated. The recovered signer in all 148 window recoveries is 0x88f2...88b8, which is also owner() at the block and an account with no code. The owner check is msg.sender, so the owner can still call the setter after moving to real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch: the decompiled claim path has none, and the replay with code at the signer reverts.
- Ruled out: dormancy or pause: paused() is false at the block and a claim succeeded in the trace window (last at block 26,435,704).
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards GAS, and the replay under EIP-8151 alone succeeds.
- Ruled out: selector 0x2e1a7d4d in the bytecode is an outgoing WETH withdraw call, not an owner exit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
