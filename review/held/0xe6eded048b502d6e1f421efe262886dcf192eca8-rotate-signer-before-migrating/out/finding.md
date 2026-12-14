---
id: masterrouterextension-e6eded04-rotate-signer-before-migrating
format: 2
title: Stock router stops for users while its trusted signer account has real code
status: candidate
severity: INFORMATIONAL
justification: Works until the trusted signer's account takes real code; the stored governor can then install a
  new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe6eded048b502d6e1f421efe262886dcf192eca8'
  name: MasterRouterExtension
  code: verified
  code_url: https://etherscan.io/address/0x3a8a98d341589734b23d841e2683e0a196c09634#code
  proxy_of: '0x3a8a98d341589734b23d841e2683e0a196c09634'
  copies: 1
  upgradeable: 'yes'
  admin: '0x0b08fe94115aa901644875fe34c9b28256604dcb'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the trusted signer with setTrustedSigner before that signer's account takes real code; a delegation
  needs no change.
evidence_level: source
checks:
- id: signer
  call: '0xe6eded048b502d6e1f421efe262886dcf192eca8'
  fn: trustedSigner()(address)
  is: '0xad8a6497b548b77a0a4bbf05bd0c8aac07e89ad7'
  says: the router stores the trusted signer whose authorization every action needs
  for:
  - evidence-1
  - what
- id: governor
  call: '0xe6eded048b502d6e1f421efe262886dcf192eca8'
  fn: governor()(address)
  is: '0x7c5e912e65f7498f002ede5fc0096b683317b7bd'
  says: the stored governor, the only account that can replace that signer
  for:
  - evidence-2
  - what
- id: recover
  source: '0x3a8a98d341589734b23d841e2683e0a196c09634'
  file: src/MasterRouterExtension.sol
  lines:
  - 242
  - 246
  has: recovered != trustedSigner
  says: each action's signature is recovered with ECDSA and must match the stored trusted signer; there is no contract-signature
    check
  for:
  - evidence-1
  - justification
  - what
- id: set-signer
  source: '0x3a8a98d341589734b23d841e2683e0a196c09634'
  file: src/MasterRouterExtension.sol
  lines:
  - 140
  - 144
  has: function setTrustedSigner(address signer_) external onlyGovernor
  says: only the stored governor can replace the trusted signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: route
  source: '0x3a8a98d341589734b23d841e2683e0a196c09634'
  file: src/MasterRouterExtension.sol
  lines:
  - 178
  - 183
  has: safeTransferFrom(msg.sender, info.adapter, action.amountIn)
  says: a mint pulls the caller's own funds from the caller straight to the adapter
  for:
  - what
  - whose
- id: route-redeem
  source: '0x3a8a98d341589734b23d841e2683e0a196c09634'
  file: src/MasterRouterExtension.sol
  lines:
  - 196
  - 200
  has: safeTransferFrom(msg.sender, info.adapter, action.amountIn)
  says: a redeem pulls the caller's own stocks from the caller straight to the adapter
  for:
  - what
  - whose
- id: signer-code
  code: '0xad8a6497b548b77a0a4bbf05bd0c8aac07e89ad7'
  is: empty
  says: the trusted signer's account holds no code, so its signature verifies today
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0xad8a6497b548b77a0a4bbf05bd0c8aac07e89ad7'
  is: 0
  says: the trusted signer's account has never sent a transaction, so its key is presumed live
  for:
  - notes
- id: governor-live
  nonce: '0x7c5e912e65f7498f002ede5fc0096b683317b7bd'
  min: 1
  says: the governor's key has sent transactions, so it can act
  for:
  - action
  - evidence-2
  - justification
  - what
- id: unpaused
  call: '0xe6eded048b502d6e1f421efe262886dcf192eca8'
  fn: paused()(bool)
  is: 'false'
  says: the router is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e6eded04, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MasterRouterExtension proxy (verified source), the copy in use of the removed implementation
    0x3a8a98d3 and the family''s PQ-17 card: every stock mint and redeem gates on an ECDSA signature matching the
    stored trusted signer (an EOA with no code, nonce 0, presumed live), and only the governor - a live codeless
    EOA with 52 transactions - can replace it with setTrustedSigner, so that signer key must rotate before its account
    takes real code; an EIP-7702 delegation keeps verifying. The gate is not paused at the block. PQ-17, INFORMATIONAL
    (the row was LOW): the migration-notice shape. Open, not blocking: who holds the signer key and which team runs
    the system (project left unset - the author''s web read was credit-limited), whether any action reached this
    proxy in the 90 days (its logs unread, nothing rests on them), and whether the protocol''s first shared router
    offers the same stock methods. Every sentence cites a re-runnable check (verified-source lines, calls and nonces
    through the proxy at the block); nothing rests on the empty study tables. Refuter agreed with no objections
    (13 attempts, 12 checks re-run); reader settled from the sheet. Filed once and withdrawn the same day: the gate
    holds the card until the row this copy was added from is on main; the card waits in held/ and files once this
    pull request merges.'
- who: "reader-80"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: source 140-144/180/197/242-246 shows the stored trustedSigner ECDSA path, no ERC-1271 twin, and all ten node reads at 26438999 (signer codeless, governor live, unpaused) are ok."
  claims: "890badc722fc09c6066236d4f6d7cb8fa2c25f11d3c00fa5917c9e4b67e3dc6e"
related: []
---

## What happens

A user mints or redeems tokenized stocks through this router, spending their own funds. Each action needs a signature recovered with ECDSA against the stored trusted signer. A signer whose account takes real code stops verifying until the governor sets another; a delegation keeps working.

## Evidence

- The [verified source](https://sourcify.dev/server/repo-ui/1/0x3a8a98d341589734b23d841e2683e0a196c09634) recovers each action's signature and requires the stored trusted signer.
- [setTrustedSigner](https://sourcify.dev/server/repo-ui/1/0x3a8a98d341589734b23d841e2683e0a196c09634) replaces the signer; only the stored governor can call it.

## Reviewer notes

### Mechanism

Users call executeOndoMint or executeOndoRedeem on the proxy, which delegates to MasterRouterExtension. Both call _verifyActionAuthorization: the action must be inside its deadline, the wallet's stored nonce must match, and the EIP-712 digest (name GroundMasterRouter, this proxy as verifying contract; the struct hash binds msg.sender, the adapter, the quote and the amounts) must recover with ECDSA.tryRecover to the stored trustedSigner (lines 231-248). Then _getOndoAdapter reads the enabled adapter from the shared AdapterRegistry, requires the signed adapter address and stock type (lines 204-219), pulls the caller's funds from the caller to the adapter, and calls mint or redeem with the quote and attestation signature. setTrustedSigner (lines 140-144) writes the trusted signer and is onlyGovernor; the governor changes only through the two-step setGovernor and acceptGovernor. State at block 26,438,999: not paused; trustedSigner 0xad8a6497b548b77a0a4bbf05bd0c8aac07e89ad7, an account with no code that has never sent a transaction (presumed live); governor 0x7c5e912e65f7498f002ede5fc0096b683317b7bd, an account with no code and 52 transactions. Under the change, ecrecover returns nothing when the recovered account has real code, so the recovery no longer returns the signer and every action reverts until the governor installs a different key; an account with an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: _verifyActionAuthorization recovers with ECDSA and compares with the stored signer (lines 242-246); no contract-signature check exists in the source.
- Ruled out: The path already dead: it is not. The router is not paused at the block, the signer's account has no code, and the stored governor is a live account able to call setTrustedSigner.
- Ruled out: Another way to act without the signer's signature: none in the source. executeOndoMint and executeOndoRedeem are the only action functions and both verify the authorization; the role setters move no funds.

### Questions

- Who holds the trusted signer key 0xad8a6497b548b77a0a4bbf05bd0c8aac07e89ad7, and which team runs this router and its registry? The verified source names no team, so the action addresses the stored governor.
- Did any user action reach this router in the 90 days to the block? The mints and redemptions would show in this proxy's own logs, which this review cannot read.
- The code calls itself the second shared router of its protocol; whether the first router serves the same stock methods would tell whether users keep an alternative if this key is not replaced in time.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
