---
id: pendlestargatelpsy-30256809-signed-shortcut-lost
format: 2
title: SY Stargate USDT holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves to real code loses permit; it can still call approve, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3025680925349c9c01c0f01cf300ec963832ec64'
  name: PendleStargateLPSY
  code: verified
  code_url: https://etherscan.io/address/0x3025680925349c9c01c0f01cf300ec963832ec64#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Tell holders to use approve instead of permit once their accounts take real code; an EIP-7702 delegation
  keeps permit.
evidence_level: source
checks:
- id: permit
  source: '0x3025680925349c9c01c0f01cf300ec963832ec64'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 53
  - 56
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA, requires it to equal the owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x3025680925349c9c01c0f01cf300ec963832ec64'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 135
  - 138
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: name
  call: '0x3025680925349c9c01c0f01cf300ec963832ec64'
  fn: name()(string)
  is: SY Stargate USDT
  says: the token's name is SY Stargate USDT
  for:
  - what
- id: supply
  call: '0x3025680925349c9c01c0f01cf300ec963832ec64'
  fn: totalSupply()(uint256)
  is: '7536340931'
  says: 7,536.34 SY tokens are held by their holders at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-30256809, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle SY Stargate USDT: permit accepts only the owner''s ECDSA signature (no ERC-1271 path,
    all gas); holders who move to real code keep approve. Not paused; supply about 7,536 SY. PQ-19 migration notice,
    INFORMATIONAL (was LOW). Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; ECDSA-only permit beside a direct call, a PQ-19 INFORMATIONAL notice"
  claims: "be9400603fa1e417f50a427472238c2f8d39753af5b62b7f2853d6a6da8c6c89"
related: []
---

## What happens

The SY Stargate USDT token lets a holder set an allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x3025680925349c9c01c0f01cf300ec963832ec64#code) recovers the signer with ECDSA and requires it to be the owner; approve sets the caller's allowance directly.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 36-57) hashes the EIP-712 Permit struct, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover with all gas forwarded) and requires signer == owner, then calls _approve(owner, spender, value). There is no ERC-1271 branch. approve (PendleERC20.sol, lines 135-139) sets the allowance of msg.sender with no signature. Under EIP-8151 an owner whose account has real code recovers to nothing, so permit reverts for it; approve stays open. At the block the token is not paused and has a supply of 7,536.34 SY (6 decimals) held by users.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 36-57).
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover, which forwards all gas.
- Ruled out: other recoveries: the only recovery in the verified source is in permit (PendleERC20Permit.sol line 53); the dossier lists no replays and no copies.
- Ruled out: a proxy: the tool reads no proxy and the code is not upgradeable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
