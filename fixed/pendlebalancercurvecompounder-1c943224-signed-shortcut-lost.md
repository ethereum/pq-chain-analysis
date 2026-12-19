---
id: pendlebalancercurvecompounder-1c943224-signed-shortcut-lost
format: 2
title: Vault share holders lose permit when their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Migrating holders lose signed approvals under EIP-8151; direct approve remains available.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c9432248c5437c52a6cdff701259c247f870f88'
  name: PendleBalancerCurveCompounder
  code: verified
  code_url: https://etherscan.io/address/0x1c9432248c5437c52a6cdff701259c247f870f88#code
  copies: 3
  family: 717336b883d6eec2d7e3b489fb890b52
  upgradeable: 'no'
  admin: '0x2c3b135cd7dc6c673b358bef214843dab3464278'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders to switch from permit to direct approve before moving their accounts to real code.
evidence_level: source
checks:
- id: permit
  source: '0x1c9432248c5437c52a6cdff701259c247f870f88'
  file: src/strategies/BaseStrategy.sol
  lines:
  - 303
  - 369
  has: if (recoveredAddress == address(0) || recoveredAddress != owner)
  says: Permit checks the deadline, recovers the holder's typed signature and sets the allowance without a contract-signature
    fallback.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x1c9432248c5437c52a6cdff701259c247f870f88'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 159
  has: _approve(owner, spender, value);
  says: Direct approve uses the caller as holder and does not check a signature.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allowance
  source: '0x1c9432248c5437c52a6cdff701259c247f870f88'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 287
  - 319
  has: $._allowances[owner][spender] = value;
  says: Both approval routes reach the same allowance write with address checks, not a balance or pause condition.
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x1c9432248c5437c52a6cdff701259c247f870f88'
  fn: totalSupply()(uint256)
  is: 0
  says: There are no outstanding vault shares at the pinned block.
  for:
  - what
- id: name
  call: '0x1c9432248c5437c52a6cdff701259c247f870f88'
  fn: name()(string)
  is: VaultCraft Pendle USDe Adapter
  says: The deployed vault exposes its configured share name.
  for:
  - notes
- id: asset
  call: '0x1c9432248c5437c52a6cdff701259c247f870f88'
  fn: asset()(address)
  is: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  says: The deployed vault exposes its underlying asset.
  for:
  - notes
- id: pause
  call: '0x1c9432248c5437c52a6cdff701259c247f870f88'
  fn: paused()(bool)
  is: false
  says: The vault is not paused at the pinned block.
  for:
  - notes
- id: domain
  call: '0x1c9432248c5437c52a6cdff701259c247f870f88'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xec24153d216794f299ffa41c78774d08a2cf06138de0bb8f1e70b403579619c8'
  says: The permit domain getter succeeds at this address.
  for:
  - notes
- id: direct-call
  call: '0x1c9432248c5437c52a6cdff701259c247f870f88'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 0
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: A read-only direct approval succeeds despite zero share supply.
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-1c943224, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: The configured vault shares use permit beside direct approve through the same allowance writer.
    Zero supply is disclosed and does not gate approvals; deposit and withdrawal availability is not asserted. PQ-19
    INFORMATIONAL replaces LOW because the holder must migrate before losing the shortcut; prepare direct approvals.
    Author and refuter agree; no corrections.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified permit and direct approve share the allowance writer; pinned metadata establishes the vault address and zero shares do not gate approvals."
  claims: "eda3a46aebb0c469bdb81be47762421cd705e738d465a79a38ca64cd5e0efadf"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified permit and direct approve share the allowance writer; pinned metadata establishes the vault address and zero shares do not gate approvals."
  claims: "eda3a46aebb0c469bdb81be47762421cd705e738d465a79a38ca64cd5e0efadf"
related: []
---

## What happens

This vault accepts signed share approvals through permit. Under EIP-8151, holders moving to real code lose permit but retain direct approve; EIP-7702 delegations keep working. Its share supply is currently zero.

## Evidence

- [permit](https://etherscan.io/address/0x1c9432248c5437c52a6cdff701259c247f870f88#code) requires recovery to match the holder before setting an allowance.
- [approve](https://etherscan.io/address/0x1c9432248c5437c52a6cdff701259c247f870f88#code) sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

BaseStrategy.permit (303-347) checks a caller-supplied deadline and recovers the EIP-712 digest containing holder, spender, value and holder nonce. DOMAIN_SEPARATOR (349-369) supplies the domain. Recovery must be nonzero and equal the supplied holder; _approve then updates that holder's share allowance. There is no pause, supply, deposit-cap or external-contract guard on this approval path. ERC20Upgradeable.approve (155-159) reaches the same _approve without recovery. Its internal overloads (287-319) reject invalid addresses and write the allowance. The deployed address reports the name VaultCraft Pendle USDe Adapter, a configured asset, an available domain separator, paused=false and zero share supply. Zero share supply does not disable approvals. This notice does not assess deposit or withdrawal availability.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271 fallback: the full permit body has none; real-code holders can instead call approve.
- Ruled out: Stored operator-key rotation: the recovered address is the holder argument, not the vault administrator.
- Ruled out: Permanent approval-path closure: permit has a per-request deadline but no pause or supply guard; direct approve succeeds in a read-only call at the pinned block.
- Ruled out: Signature rechecked later: permit sets an allowance immediately, and the holder can replace it with approve.
- Ruled out: The dossier supplies no replay evidence for a sender-gas regression; this is a source-based migration notice, not an executed fork test. No claim is made that the vault holds no assets.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
