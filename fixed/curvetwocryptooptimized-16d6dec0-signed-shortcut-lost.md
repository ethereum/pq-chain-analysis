---
id: curvetwocryptooptimized-16d6dec0-signed-shortcut-lost
format: 2
title: Pool token permits stop for holders who migrate to real code
status: confirmed
severity: INFORMATIONAL
justification: Migrating holders lose signed approvals, but can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16d6dec083722e257cc56d1a4654b7477ca68015'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x16d6dec083722e257cc56d1a4654b7477ca68015#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to switch to direct approve calls before moving their accounts to real code.
evidence_level: source
checks:
- id: permit
  source: '0x16d6dec083722e257cc56d1a4654b7477ca68015'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1365
  - 1410
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires holder recovery, then increments its nonce and sets its allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x16d6dec083722e257cc56d1a4654b7477ca68015'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1351
  - 1362
  has: self._approve(msg.sender, _spender, _value)
  says: direct approve sets the caller's allowance without recovery
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allowance
  source: '0x16d6dec083722e257cc56d1a4654b7477ca68015'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1288
  - 1292
  has: self.allowance[_owner][_spender] = _value
  says: both approval paths use the same allowance setter
  for:
  - evidence-1
- id: supply
  call: '0x16d6dec083722e257cc56d1a4654b7477ca68015'
  fn: totalSupply()(uint256)
  is: 0
  says: there are no issued pool tokens at the pinned block
  for:
  - evidence-2
  - what
- id: direct-call
  call: '0x16d6dec083722e257cc56d1a4654b7477ca68015'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 0
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: direct approval succeeds without a signature at the pinned block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-16d6dec0, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-19: holders migrating to real code lose signed shortcuts but retain the checked
    direct alternatives. Prepare direct calls before migrating. Reader checked concrete inheritance and shared state
    setters; supporting checks were completed where needed, with no change to the public migration conclusion.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit requires holder recovery and shares its allowance setter with direct approve; neither requires issued supply, and the pinned direct approval succeeds."
  claims: "c888b76fe49b5d8578094c7d59e5cd552d321953d36a67347b90b9a1de07f3e9"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit requires holder recovery and shares its allowance setter with direct approve; neither requires issued supply, and the pinned direct approval succeeds."
  claims: "c888b76fe49b5d8578094c7d59e5cd552d321953d36a67347b90b9a1de07f3e9"
related: []
---

## What happens

This pool token has no issued supply at the block. Its permit checks the holder's ECDSA signature; under EIP-8151, holders moving to real code lose permit but retain direct approve. An EIP-7702 delegation keeps the signed path.

## Evidence

- [Permit](https://etherscan.io/address/0x16d6dec083722e257cc56d1a4654b7477ca68015#code) recovers the holder and sets an allowance; approve sets it for the caller.
- The [token](https://etherscan.io/address/0x16d6dec083722e257cc56d1a4654b7477ca68015#readContract) reports totalSupply of 0.

## Reviewer notes

### Mechanism

permit checks the supplied holder and deadline, hashes the domain, holder, spender, value, nonce and deadline, then requires ecrecover to equal that holder. It advances the nonce and calls _approve. Under EIP-8151 real code at the recovered holder prevents that match. approve calls the same allowance setter for msg.sender without a signature. The signed approval has no pool phase, supply, pause or operator gate. Supply is 0 at the pinned block, but neither approval entry point requires issued tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the complete permit body has no contract-signature alternative.
- Ruled out: Direct-path loss: approve uses msg.sender and succeeds in a pinned read-only call.
- Ruled out: Unused implementation: this source uses constructor-set pool immutables, not a proxy initializer; the dossier reports no proxy. No proxy use is supplied in this dossier.
- Ruled out: Rechecked later: this is an allowance permit consumed in the same call, not a channel or payment voucher.
- Ruled out: No family replay is supplied; no sender-gas or activation-only result is claimed. This assessment is limited to migration.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
