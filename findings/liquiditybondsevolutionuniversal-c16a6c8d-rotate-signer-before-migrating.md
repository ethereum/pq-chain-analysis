---
id: liquiditybondsevolutionuniversal-c16a6c8d-rotate-signer-before-migrating
format: 2
title: Bond upgrades stop if the oracle key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the oracle key's account moves to real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc16a6c8d89bdcaa8b87873039277820cc4bfa83c'
  name: LiquidityBondsEvolutionUniversal
  project: energi-core
  code: verified
  code_url: https://etherscan.io/address/0x255b3d4d102e758ac9f4b1a94fd91e7038552569#code
  proxy_of: '0x255b3d4d102e758ac9f4b1a94fd91e7038552569'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2235b7a36001148ab73a7f10f692cfd4a1efddd7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the oracle key with setSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: entry
  source: '0x255b3d4d102e758ac9f4b1a94fd91e7038552569'
  file: contracts/LiquidityBondsEvolutionUniversal.sol
  line: 209
  has: ) external nonReentrant whenNotPaused returns (uint256[] memory finalTokenIds) {
  says: upgradeToTarget carries no role check
  for:
  - what
- id: verify
  source: '0x255b3d4d102e758ac9f4b1a94fd91e7038552569'
  file: contracts/LiquidityBondsEvolutionUniversal.sol
  lines:
  - 428
  - 430
  has: 'require(recoveredSigner == signer, "Evolution: Invalid signature");'
  says: the quote's signer is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x255b3d4d102e758ac9f4b1a94fd91e7038552569'
  file: contracts/LiquidityBondsEvolutionUniversal.sol
  lines:
  - 570
  - 574
  has: signer = _newSigner;
  says: setSigner replaces the stored key and needs the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: oracle
  source: '0x255b3d4d102e758ac9f4b1a94fd91e7038552569'
  file: contracts/LiquidityBondsEvolutionUniversal.sol
  line: 381
  has: oracle-signature check
  says: the source calls the per-hop signature an oracle signature
  for:
  - action
  - what
- id: team
  source: '0xc16a6c8d89bdcaa8b87873039277820cc4bfa83c'
  file: contracts/proxy/LPBondsLaunchpadProxy.sol
  line: 17
  has: /// @author Energi Core
  says: the proxy's verified source names Energi Core as its author
  for:
  - project
- id: signer
  call: '0xc16a6c8d89bdcaa8b87873039277820cc4bfa83c'
  fn: signer()(address)
  is: '0x300b46f9dd871d2aca4f36a833f02274b3989912'
  says: the stored oracle key is set
  for:
  - what
- id: signer-code
  code: '0x300b46f9dd871d2aca4f36a833f02274b3989912'
  is: empty
  says: the oracle key's account has no code at the block
  for:
  - notes
- id: nonce
  call: '0xc16a6c8d89bdcaa8b87873039277820cc4bfa83c'
  fn: nonce()(uint256)
  is: 0
  says: no signed hop has been accepted
  for:
  - what
- id: paused
  call: '0xc16a6c8d89bdcaa8b87873039277820cc4bfa83c'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: launcher
  call: '0xc16a6c8d89bdcaa8b87873039277820cc4bfa83c'
  fn: launcher()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no launcher is set
  for:
  - notes
- id: owner
  call: '0xc16a6c8d89bdcaa8b87873039277820cc4bfa83c'
  fn: owner()(address)
  is: '0x8c2376446bc23a2287a43fbd08dbb274c0f11024'
  says: the owner is set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x8c2376446bc23a2287a43fbd08dbb274c0f11024'
  is: 1851
  says: the owner has sent 1,851 transactions
  for:
  - evidence-2
- id: owner-code
  code: '0x8c2376446bc23a2287a43fbd08dbb274c0f11024'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is an account with an EIP-7702 delegation
  for:
  - notes
- id: pa-owner
  call: '0x2235b7a36001148ab73a7f10f692cfd4a1efddd7'
  fn: owner()(address)
  is: '0x8c2376446bc23a2287a43fbd08dbb274c0f11024'
  says: the same account owns the ProxyAdmin
  for:
  - notes
- id: bond1
  call: '0xc16a6c8d89bdcaa8b87873039277820cc4bfa83c'
  fn: basePositions(uint256)(uint256)
  args:
  - 1
  is: 0
  says: bond 1 has no base position
  for:
  - notes
- id: bp2
  call: '0xc16a6c8d89bdcaa8b87873039277820cc4bfa83c'
  fn: basePositions(uint256)(uint256)
  args:
  - 2
  is: 0
  says: bond 2 has no base position
  for:
  - what
- id: bp20
  call: '0xc16a6c8d89bdcaa8b87873039277820cc4bfa83c'
  fn: basePositions(uint256)(uint256)
  args:
  - 20
  is: 0
  says: bond 20 has no base position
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
- who: r-c16a6c8d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''Anyone can upgrade a bond position here'' overstates it: no bond appears configured
    (base positions 0 for ids 1-20), so the card should say upgrades are dormant until the owner sets up a bond.
    (the card was edited after this answer)'
- who: reader-142, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Energi LiquidityBondsEvolutionUniversal proxy (added from implementation 0x255b3d4d): bond position
    upgrades need an amount quote signed by the stored oracle key (no code), no ERC-1271; the live owner can replace
    it with setSigner. Migration notice, PQ-17, INFORMATIONAL, dormant. Corrections by the reader: after the refuter''s
    objection, adopted its bond reads and said the path waits on the owner; after verify_card rejected two notes
    lines as unproven, dropped the link to the level launcher''s key and the line on who can call lockPositionChildTrusted.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySignature (lines 418-430) requires ECDSA recovery to equal signer, setSigner (570) is onlyOwner with a live owner; dormant state read: nonce 0, not paused, basePositions 0"
  claims: "99834a7ee36192d11f1f46d1dfeb1fea71390c53e7a5910b701d071e2e7f0129"
related: []
---

## What happens

A bond position upgrade needs an amount quote signed by the stored oracle key; none has been accepted, and the bonds read are not set up, so it waits on the owner. If that key's account moves to real code, upgrades stop until the owner sets a new key.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x255b3d4d102e758ac9f4b1a94fd91e7038552569#code) recovers the quote's signer with ECDSA and requires it to equal the stored signer.
- [setSigner](https://etherscan.io/address/0x255b3d4d102e758ac9f4b1a94fd91e7038552569#code) replaces the key; the owner, an account that sends transactions, can call it.

## Reviewer notes

### Mechanism

The proxy runs LiquidityBondsEvolutionUniversal (implementation 0x255b3d4d). upgradeToTarget (lines 204-209, no role check, whenNotPaused) calls _lockPositionChildCore per hop, which requires a non-zero signer (line 353), increments nonce (line 365) and calls _verifySignature. _verifySignature (lines 418-431) builds an EIP-191 hash of (basePosition, amount0, amount1, this, nonce, caller), recovers it with OpenZeppelin ECDSA (line 428) and requires the stored signer (line 430). setSigner (lines 570-576, onlyOwner) replaces it. At block 26,438,999 the signer is 0x300b46f9 (no code, nonce 0), the contract is not paused, nonce is 0 (no signed hop has been accepted), launcher is unset, and bonds 1 to 3 are not configured. The owner 0x8c237644 is an account with an EIP-7702 delegation and nonce 1851; it also owns the ProxyAdmin. The path is dormant but the owner can configure bonds and open it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verifySignature has none (lines 418-431).
- Ruled out: a closed path: not paused, signer set, and the owner is a live account that can set bonds (setBond, onlyOwnerOrLauncher).
- Ruled out: a rated issue under EIP-8151 alone: OpenZeppelin ECDSA uses ecrecover with all remaining gas; the dossier lists no replays.
- Ruled out: funds at stake: value 0 at the block in ETH and priced tokens; unpriced token holdings were not read, so the card makes no claim on them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
