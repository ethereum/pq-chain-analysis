---
id: libtard-c881cf13-rotate-signer-before-migrating
format: 2
title: 'Libtard: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "currentPhase is Public (3); mintWithSig needs GTD or Whitelist. The owner's setPhase reopens it."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc881cf13c553f88a57064235658366393f3858b4'
  name: Libtard
  code: verified
  code_url: https://etherscan.io/address/0xc881cf13c553f88a57064235658366393f3858b4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfe19069ab3841d1ff46983c68822ffbcf72be843'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc881cf13c553f88a57064235658366393f3858b4'
  file: contracts/features/SignedAllowlist712.sol
  line: 79
  has: address recovered = ECDSA.recover(digest, signature);
  says: mintWithSig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc881cf13c553f88a57064235658366393f3858b4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc881cf13c553f88a57064235658366393f3858b4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xc881cf13c553f88a57064235658366393f3858b4'
  file: contracts/features/SignedAllowlist712.sol
  line: 80
  has: if (recovered == address(0) || recovered != allowlistSigner) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc881cf13c553f88a57064235658366393f3858b4'
  file: src/Libtard.sol
  line: 212
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc881cf13c553f88a57064235658366393f3858b4'
  fn: allowlistSigner()(address)
  is: '0x34b73da1b48230333c9835e27a8529366a1aa149'
  says: The signer it keeps in storage is 0x34b73da1b48230333c9835e27a8529366a1aa149 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x34b73da1b48230333c9835e27a8529366a1aa149'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: phase-state
  call: '0xc881cf13c553f88a57064235658366393f3858b4'
  fn: currentPhase()(uint8)
  is: 3
  says: currentPhase is Public (3) at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: phase-check
  source: '0xc881cf13c553f88a57064235658366393f3858b4'
  file: src/Libtard.sol
  lines: [132, 134]
  has: 'if (currentPhase != Phase.GTD && currentPhase != Phase.Whitelist) { revert PhaseRequiresSignature();'
  says: mintWithSig requires the phase to be GTD or Whitelist, before the signature check
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: phase-setter
  source: '0xc881cf13c553f88a57064235658366393f3858b4'
  file: src/Libtard.sol
  lines: [203, 206]
  has: 'function setPhase(Phase newPhase) external { if (msg.sender != owner() && msg.sender != allowlistSigner) { revert UnauthorizedPhaseSetter();'
  says: The owner (or the signer) can change the phase
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner-call
  call: '0xc881cf13c553f88a57064235658366393f3858b4'
  fn: owner()(address)
  is: '0xfe19069ab3841d1ff46983c68822ffbcf72be843'
  says: The owner can reopen the signed phase
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xfe19069ab3841d1ff46983c68822ffbcf72be843'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xfe19069ab3841d1ff46983c68822ffbcf72be843'
  min: 44
  says: The owner's transaction count at the block
  for:
  - notes
- id: not-closed
  call: '0xc881cf13c553f88a57064235658366393f3858b4'
  fn: mintingPermanentlyClosed()(bool)
  is: false
  says: Minting is not permanently closed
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
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: currentPhase 3 (Public) and mintWithSig needs GTD/Whitelist (Libtard.sol:132); recover vs allowlistSigner at Libtard.sol:163-164; setPhase by owner or signer; not closed"
  claims: "1b604b48ca380f2d611a2fba928dc190cb9ee05482f1c6c62526d91aeee6040d"
related: []
---

## What happens

Libtard's signed mintWithSig is dormant: currentPhase is Public, but mintWithSig only runs in GTD or Whitelist. The owner or the signer can reopen it with setPhase; mintWithSig then needs the signer's ECDSA signature, refused if that signer takes real code. EIP-7702 delegations keep working.

## Evidence

- [mintWithSig](https://etherscan.io/address/0xc881cf13c553f88a57064235658366393f3858b4#code) requires currentPhase to be GTD or Whitelist before checking the signature.
- [setPhase](https://etherscan.io/address/0xc881cf13c553f88a57064235658366393f3858b4#code) changes the phase; the owner or the signer can call it.
- currentPhase is Public (3); the owner is [0xFe19…e843](https://etherscan.io/address/0xfe19069ab3841d1ff46983c68822ffbcf72be843), an account without code.

## Reviewer notes

### Mechanism

mintWithSig (contracts/features/SignedAllowlist712.sol, line 63) recovers a signer on line 79 and tests it on line 80 against the signer it keeps in storage (allowlistSigner() returns 0x34b73da1b48230333c9835e27a8529366a1aa149). Neither isValidSignature selector is in the code, so that account is never asked. _setAllowlistSigner (contracts/features/SignedAllowlist712.sol, line 95) writes it, called by setSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: currentPhase (slot read: Public, value 3) is neither GTD nor Whitelist, so mintWithSig's PhaseRequiresSignature check (line 132) always reverts. The owner, an account without code that has sent 44 transactions, can call setPhase (line 203) to reopen GTD or Whitelist; the path is not closed for good. mintingPermanentlyClosed is false and totalMinted (127) is below maxSupply (1200).
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states currentPhase is Public, not GTD or Whitelist, and the owner's setPhase that reopens the signed phase; migration notice and rating stand.
