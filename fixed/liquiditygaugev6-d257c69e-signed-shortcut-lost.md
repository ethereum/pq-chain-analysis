---
id: liquiditygaugev6-d257c69e-signed-shortcut-lost
format: 2
title: Curve gauge permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves its account to real code loses permit; approve still works from the account.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd257c69e5fd2e286e312d05bd50dee74feec916c'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xd257c69e5fd2e286e312d05bd50dee74feec916c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell gauge token holders that permit stops working once their account takes real code, and to call approve
  from the account instead.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd257c69e5fd2e286e312d05bd50dee74feec916c'
  file: LiquidityGaugeV6.vy
  lines:
  - 558
  - 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: 'permit''s path from entry to acceptance: the signature must ECDSA-recover to the owner named in the call'
  for:
  - evidence-1
  - justification
  - what
- id: owner-arg
  source: '0xd257c69e5fd2e286e312d05bd50dee74feec916c'
  file: LiquidityGaugeV6.vy
  line: 558
  has: assert _owner != empty(address)
  says: permit requires a non-zero owner, so an empty recovery cannot match
  for:
  - what
- id: permit-sets
  source: '0xd257c69e5fd2e286e312d05bd50dee74feec916c'
  file: LiquidityGaugeV6.vy
  lines:
  - 575
  - 576
  has: self.allowance[_owner][_spender] = _value
  says: once the signature passes, permit sets the named owner's allowance and bumps its nonce
  for:
  - evidence-1
- id: approve
  source: '0xd257c69e5fd2e286e312d05bd50dee74feec916c'
  file: LiquidityGaugeV6.vy
  lines:
  - 514
  - 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: live
  call: '0xd257c69e5fd2e286e312d05bd50dee74feec916c'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at the block
  for:
  - what
- id: supply
  call: '0xd257c69e5fd2e286e312d05bd50dee74feec916c'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge tokens exist at the block
  for:
  - what
- id: name
  call: '0xd257c69e5fd2e286e312d05bd50dee74feec916c'
  fn: name()(string)
  is: Curve.fi USDxc Gauge Deposit
  says: the gauge's own token name names Curve as its project
  for:
  - project
- id: team
  source: '0xd257c69e5fd2e286e312d05bd50dee74feec916c'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as its author
  for:
  - project
- id: erc1271
  selector: '0xd257c69e5fd2e286e312d05bd50dee74feec916c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is absent from the runtime code; ECDSA recovery is the only check
  for:
  - notes
- id: gas-forward
  bytecode: '0xd257c69e5fd2e286e312d05bd50dee74feec916c'
  has: '0x602061024060806101c060015afa'
  says: the signature precompile is called with all remaining gas, not a fixed amount
  for:
  - notes
- id: delegation
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a recovery returns the address only for empty code or a 7702 delegation indicator
  for:
  - what
- id: valid-sig
  call: '0xd257c69e5fd2e286e312d05bd50dee74feec916c'
  data: '0xd505accf0000000000000000000000005a776c128d032328278f1c039faae038849fb1ad000000000000000000000000d257c69e5fd2e286e312d05bd50dee74feec916c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b78e774988c6fd3074b063a095cb555508c4ab8826332519587da5d3eb3370128320cd2c4cb93a88178ae6bfa59a65408c7b46cea093f46bc1712cd01e0f99da0'
  from: '0x00000000000000000000000000000000000dEaD0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a permit signed off chain with a fresh holder key over the contract's own domain succeeds when an unrelated
    address submits it
  for:
  - what
- id: erc1271-absent
  call: '0xd257c69e5fd2e286e312d05bd50dee74feec916c'
  data: '0x1626ba7edd5f4a40891243106ad927058f4519a6fd2037f7356b0a02219316326a4f20250000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000003c19457468657265756d205369676e6564204d6573736167653a0a3332dd5f4a40891243106ad927058f4519a6fd2037f7356b0a02219316326a4f202500000000'
  reverts: true
  says: 'calling ERC-1271 isValidSignature on the contract reverts: the code has no contract-wallet path'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d257c69e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-102, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Curve LiquidityGaugeV6 reward gauge: a spender is approved by a direct call or by an owner-signed
    EIP-2612 permit, and permit accepts only a signature ECDSA recovers to the named owner. INFORMATIONAL PQ-19
    migration notice: nothing breaks unless a holder''s own account takes real code, approve keeps working, and
    an EIP-7702 delegation recovers permit (fix: approve directly or keep the delegation). Corrections per the lead''s
    ruling in PR #2756: added the attempts as checks — valid-sig (a fresh valid permit succeeds at block 26438999)
    and erc1271-absent (an ERC-1271 isValidSignature call reverts) — wired into what[0] and what[1]. Refuter agreed
    on every part.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check: the source checks pin permit's recovery to the call's owner argument and approve's signature-free path, the node checks show the gauge live with zero supply at the block, and the two new attempts execute both sides of the claim (a fresh valid permit succeeds from an unrelated sender; the ERC-1271 isValidSignature call reverts). Header facts re-read clean; project curve is named by the token's own name and the verified source's @author line."
  claims: "2080ba35dc61a3de6c39d4c6bf30afe8b3f11218ad864dbd874c3024b9a64762"
related: []
---

## What happens

A spender is approved by a direct call or by an owner-signed EIP-2612 permit. Permit accepts only a signature ECDSA recovers to the named owner, so an account taking real code loses permit; approve and an EIP-7702 delegation keep working. At the block the gauge is live with no token supply.

## Evidence

- [permit](https://etherscan.io/address/0xd257c69e5fd2e286e312d05bd50dee74feec916c#code) requires ECDSA to recover the owner named in the call, then sets that owner's allowance (lines 573, 575).
- [approve](https://etherscan.io/address/0xd257c69e5fd2e286e312d05bd50dee74feec916c#code) sets the same allowance for the caller with no signature (line 527).

## Reviewer notes

### Mechanism

permit (lines 534-579) takes the owner, spender, value, deadline and signature from the call, requires a non-zero owner and an unexpired deadline, builds the EIP-712 digest from the contract's domain separator and the Permit typehash with the owner's current nonce, then asserts ecrecover(digest, v, r, s) == _owner (line 573) and sets allowance[_owner][_spender] = value, bumping nonces[_owner]. The value the recovery is compared with is the call's own owner argument; nothing is stored. approve (lines 514-530) sets the same allowance from msg.sender with no signature, so the same act stays open by a direct call. The ERC-1271 interface is declared (lines 27-28) but never called, and the final ERC-1271 selector is absent from the runtime code, so an owner whose account has code is never asked another way. The compiled recovery is the runtime code's only call to the signature precompile; it passes all remaining gas (GAS, no constant), so nothing fails for everyone under the change: a successful recovery costs 200 or 3,100 gas more, and no real transaction of this code is listed as failing on its sender's gas limit (the dossier lists no replay). At the block the gauge is not killed and its token supply is zero; permit reads no pause flag, so the path is open. The gauge is factory-deployed, not upgradeable, and nothing can change what permit compares.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for owners whose accounts have code: the interface is declared but never called, and the final ERC-1271 selector is absent from the runtime code (erc1271).
- Ruled out: A fixed gas amount for the recovery: the one call to the signature precompile passes all remaining gas, so nothing fails for everyone under the change (gas-forward).
- Ruled out: A stored key: permit compares the recovery with the owner argument of the call, so there is no key to unset, rotate or replace.
- Ruled out: A closed path: permit reads no pause flag and stores no deadline; is_killed is false at the block (live), so nothing needs reopening.
- Ruled out: A rated issue beside this notice: no real transaction of this code is listed as failing on its sender's gas limit, and the dossier lists no replay.
- Ruled out: Not in use: the dossier counts 1 transaction calling this address in the 90 days before the block; the row's copies list is empty, so no other copy is in use.
- Ruled out: Wrong code: the runtime code at the block is 10,725 bytes and its hash matches the verified LiquidityGaugeV6 v6.1.0 source the checks cite.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
