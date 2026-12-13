---
id: vyper-contract-15a2b3cf-signed-shortcut-lost
format: 2
title: yvstETH holders whose accounts take real code lose permit; approve stays
status: confirmed
severity: INFORMATIONAL
justification: Permit fails only for a holder whose account takes real code; that holder can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x15a2b3cfafd696e1c783fe99eed168b78a3a371e'
  name: Vyper_contract
  label: 'deployed by Lido: Deployer 1'
  code: verified
  code_url: https://etherscan.io/address/0x15a2b3cfafd696e1c783fe99eed168b78a3a371e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2155
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve directly, not permit, once your account takes real code; an EIP-7702 delegation keeps permit
  working.
evidence_level: source
checks:
- id: recover
  source: '0x15a2b3cfafd696e1c783fe99eed168b78a3a371e'
  file: Vyper_contract.vy
  line: 186
  has: assert ecrecover(digest, v, r, s) == owner
  says: permit accepts the signature only when ECDSA recovery returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permitfn
  source: '0x15a2b3cfafd696e1c783fe99eed168b78a3a371e'
  file: Vyper_contract.vy
  lines:
  - 162
  - 187
  has: self.allowance[owner][spender] = amount
  says: permit sets the owner's allowance for the spender after the signature check
  for:
  - evidence-1
  - what
- id: approve
  source: '0x15a2b3cfafd696e1c783fe99eed168b78a3a371e'
  file: Vyper_contract.vy
  lines:
  - 155
  - 156
  has: self.allowance[msg.sender][spender] = amount
  says: approve sets the caller's allowance directly, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x15a2b3cfafd696e1c783fe99eed168b78a3a371e'
  file: Vyper_contract.vy
  lines:
  - 114
  - 117
  has: assert ERC20(steth).transfer(recipient, tokens)
  says: holders burn their shares to take the stETH out
  for:
  - whose
- id: supply
  call: '0x15a2b3cfafd696e1c783fe99eed168b78a3a371e'
  fn: totalSupply()(uint256)
  is: '460485609056307622'
  says: holders hold yvstETH shares at the block
  for:
  - whose
- id: gasall
  bytecode: '0x15a2b3cfafd696e1c783fe99eed168b78a3a371e'
  has: 60015afa
  says: the recovery call forwards all remaining gas to the precompile
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-15a2b3cf, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Yearn-style yvstETH vault (no owner, admin or upgrade path): permit recovers the owner by ECDSA
    only, while approve works directly. INFORMATIONAL PQ-19 notice, not LOW. No project set: the source does not
    name the team. Refuter agreed.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(digest) == owner (Vyper_contract.vy:186) with no ERC-1271 path; approve (155-156) sets the caller's allowance directly; symbol() is yvstETH"
  claims: "154cc50686f5c2b4355235d3a4f701ad88fc0375382c42d4ca8b34c350e0158e"
related: []
---

## What happens

This vault wraps stETH into yvstETH shares; permit sets an allowance when the ECDSA signature recovers the holder. A holder whose account takes real code loses permit; approve still works by a direct call.

## Evidence

- [permit](https://etherscan.io/address/0x15a2b3cfafd696e1c783fe99eed168b78a3a371e#code) requires ecrecover of the signed digest to equal the owner, with no other way to ask an account that has code.
- [approve](https://etherscan.io/address/0x15a2b3cfafd696e1c783fe99eed168b78a3a371e#code) sets the caller's allowance for a spender without any signature.

## Reviewer notes

### Mechanism

permit (lines 161-190) builds the EIP-712 digest from owner, spender, amount, the owner's nonce and expiry, splits the 65-byte signature into r, s, v and asserts ecrecover(digest, v, r, s) == owner (line 186), then sets the allowance and bumps the nonce. Under EIP-8151 ecrecover returns nothing when the owner's account has real code, so the assert fails for that owner. approve (lines 154-158) sets allowance[msg.sender][spender] with no signature, so the same act stays open by a direct call. The contract has no owner, admin or upgrade path; the code is fixed. At the block it holds stETH backing 0.46 yvstETH of supply; withdraw (lines 114-117) lets each holder burn shares for stETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all remaining gas (PUSH1 0x01, GAS, STATICCALL in the runtime code), so nothing fails with nobody migrating.
- Ruled out: an ERC-1271 or code-size branch for owners with code: permit has none (lines 161-190).
- Ruled out: a signature checked later on chain that another party relies on: the permit signature is used in the same call that sets the allowance.
- Ruled out: unused address: totalSupply is 460485609056307622 at the block, so holders still hold shares.
- Ruled out: value: the vault holds 960485609056307655 stETH shares against 460485609056307622 yvstETH; withdraw pays stETH only for shares a holder burns, so the surplus is no holder's claim. Not a migration effect.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
