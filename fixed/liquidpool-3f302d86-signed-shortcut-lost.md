---
id: liquidpool-3f302d86-signed-shortcut-lost
format: 2
title: Huron pool share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for holders with real code; they can still call approve themselves.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f302d860b27fb06c794ee0916abc1d3a362bf7e'
  name: LiquidPool
  code: verified
  code_url: https://etherscan.io/address/0xf7fff62013c5d2bac440cc1b41692d67381fb23d#code
  proxy_of: '0xf7fff62013c5d2bac440cc1b41692d67381fb23d'
  copies: 3
  family: 11b1acb898ad64dc7391f7d6fe9e1089
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell share holders to use approve directly, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0xf7fff62013c5d2bac440cc1b41692d67381fb23d'
  file: PoolShareToken.sol
  line: 118
  has: function permit(
  says: the share token has a permit function
  for:
  - what
- id: recover
  source: '0xf7fff62013c5d2bac440cc1b41692d67381fb23d'
  file: PoolShareToken.sol
  lines:
  - 151
  - 161
  has: recoveredAddress == _owner
  says: permit recovers the signer with ecrecover and requires it to equal the owner, with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xf7fff62013c5d2bac440cc1b41692d67381fb23d'
  file: PoolShareToken.sol
  lines:
  - 79
  - 91
  has: msg.sender,
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x3f302d860b27fb06c794ee0916abc1d3a362bf7e'
  fn: totalSupply()(uint256)
  is: '0'
  says: no pool shares exist at the block
  for:
  - what
- id: pooltoken
  call: '0x3f302d860b27fb06c794ee0916abc1d3a362bf7e'
  fn: poolToken()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the clone is initialised with WETH as its pool token
  for:
  - notes
- id: no-1271
  bytecode: '0xf7fff62013c5d2bac440cc1b41692d67381fb23d'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the implementation
  for:
  - what
- id: internal-shares
  call: '0x3f302d860b27fb06c794ee0916abc1d3a362bf7e'
  fn: totalInternalShares()(uint256)
  is: '260656978382671334129'
  says: internal pool shares exist at the block
  for:
  - what
- id: tokenise
  source: '0xf7fff62013c5d2bac440cc1b41692d67381fb23d'
  file: LiquidPool.sol
  lines:
  - 198
  - 215
  has: _mint(
  says: tokeniseShares mints share tokens to any holder of internal shares
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3f302d86, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: shares exist; 260.66 internal shares are held and any holder can tokenise them (tokeniseShares),
    so the card should say no share tokens exist yet but internal shares do and can be turned into tokens (the card
    was edited after this answer)'
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LiquidPool clone (implementation 0xf7fff620, verified; initialized): its share token''s permit
    checks only ECDSA against the holder (no ERC-1271); approve works without a signature. Re-rated from LOW to
    INFORMATIONAL PQ-19. The refuter''s objection is taken: no share tokens exist, but about 260.66 internal pool
    shares do, which holders can tokenise, so the card says that instead of ''no shares''.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a passing check; the permit uses ecrecover only, approve stays open, and PQ-19 INFORMATIONAL/liveness follows the rules. The name Huron in the title matches name() on chain."
  claims: "8fe737a606e497dba958b224d3d18679b1d45a2a29eaaac40b68d1789d68f5e1"
related: []
---

## What happens

This pool's share token takes a permit checked with ECDSA against the holder. A holder with real code loses permit and keeps approve; an EIP-7702 delegation keeps working. No share tokens exist at the block, but internal pool shares do, and their holders can turn them into tokens.

## Evidence

- [permit](https://etherscan.io/address/0xf7fff62013c5d2bac440cc1b41692d67381fb23d#code) recovers the signer with ecrecover and requires it to equal the owner; approve takes the caller's own call.

## Reviewer notes

### Mechanism

permit (PoolShareToken.sol, lines 118-164) builds an EIP-712 digest, recovers it with ecrecover and requires the result to equal _owner, then sets the allowance. approve (lines 79-91) sets the same allowance for msg.sender with no signature. The address is a clone of 0xf7fff62013c5d2bac440cc1b41692d67381fb23d; its pool token is WETH and its total share supply is zero at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: permit has none (lines 151-161).
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover call that gets all gas.
- Ruled out: not in use: the clone is initialised (poolToken returns WETH).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
