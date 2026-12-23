---
id: curvetwocryptooptimized-0ff26a97-signed-shortcut-lost
format: 2
title: Pool token holders lose signed approvals after moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Moving a holder's account to real code stops its permits; direct approval remains available.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ff26a978a61d40f6591fc700ef878e96af6c2c0'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x0ff26a978a61d40f6591fc700ef878e96af6c2c0#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to switch from permits to direct approve calls before moving their accounts to real code.
evidence_level: source
checks:
- id: permit
  source: '0x0ff26a978a61d40f6591fc700ef878e96af6c2c0'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1437
  - 1482
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit checks owner, deadline and nonce-bound digest through recovery and then updates the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x0ff26a978a61d40f6591fc700ef878e96af6c2c0'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1423
  - 1434
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's spending approval directly without signature checks
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowance
  source: '0x0ff26a978a61d40f6591fc700ef878e96af6c2c0'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1360
  - 1364
  has: self.allowance[_owner][_spender] = _value
  says: both approval paths replace the same allowance
  for:
  - evidence-1
  - evidence-2
  - what
- id: direct-call
  call: '0x0ff26a978a61d40f6591fc700ef878e96af6c2c0'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: direct approval succeeds at the pinned block in a read-only call
  for:
  - evidence-2
- id: name
  call: '0x0ff26a978a61d40f6591fc700ef878e96af6c2c0'
  fn: name()(string)
  is: crvUSD/CJPY
  says: the deployed pool token has its own configured name
  for:
  - notes
- id: supply
  call: '0x0ff26a978a61d40f6591fc700ef878e96af6c2c0'
  fn: totalSupply()(uint256)
  is: 0
  says: the pool token supply is zero at the pinned block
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
- who: r-0ff26a97, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The pool token accepts holder-signed permits beside direct approve. Both update the same allowance
    without a supply or pause guard. INFORMATIONAL PQ-19 applies because only a holder migrating to real code loses
    permits; direct approval remains available. The reader accepted the author and refuter checks without changing
    the claims.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified permit requires holder recovery and reaches the same allowance write as direct approve; the complete path has no supply or pause guard, and the pinned direct call succeeds."
  claims: "d618e05b7473c41da189309be5792f3dd9dbcaf16afadf261bb0b65a9c101761"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified permit requires holder recovery and reaches the same allowance write as direct approve; the complete path has no supply or pause guard, and the pinned direct call succeeds."
  claims: "d618e05b7473c41da189309be5792f3dd9dbcaf16afadf261bb0b65a9c101761"
related: []
---

## What happens

The pool token accepts signed spending approvals through permit. Under EIP-8151, holders moving to real code lose this shortcut but can call approve directly; EIP-7702 delegations keep working.

## Evidence

- [permit](https://etherscan.io/address/0x0ff26a978a61d40f6591fc700ef878e96af6c2c0#code) requires recovery of the holder's address, then sets its allowance.
- [approve](https://etherscan.io/address/0x0ff26a978a61d40f6591fc700ef878e96af6c2c0#code) sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

permit checks a nonzero owner and the supplied deadline, hashes the domain and current owner nonce with the approval parameters, and requires ecrecover to equal that owner. It increments the nonce and calls _approve. There is no pause, sale phase, supply requirement or external call on this path. approve calls the same _approve with msg.sender. The constructor supplies immutable pool identity; name() reads crvUSD/CJPY at the block. totalSupply() is 0 at the block; permit and approve do not require an existing balance or supply.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the full permit body contains only ECDSA recovery, with no contract-signature branch.
- Ruled out: Direct path: approve changes the same allowance; its pinned read-only call returns true.
- Ruled out: Rechecked commitment: a holder can replace an allowance directly with approve, so a permit is a revocable approval shortcut.
- Ruled out: No replay is supplied in the dossier; no sender-gas failure is claimed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
