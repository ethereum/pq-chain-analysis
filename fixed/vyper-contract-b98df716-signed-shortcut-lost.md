---
id: vyper-contract-b98df716-signed-shortcut-lost
format: 2
title: DAI vault share holders whose accounts take real code lose signed permits
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb98df7163e61bf053564bde010985f67279bbcec'
  name: Vyper_contract
  label: 'Yearn: yvDAI Token 2'
  code: verified
  code_url: https://etherscan.io/address/0xe11ba472f74869176652c35d30db89854b5ae84d#code
  proxy_of: '0xe11ba472f74869176652c35d30db89854b5ae84d'
  copies: 13
  family: dc5f215bd787292d403fcbbfd07fca7d
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders to use approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe11ba472f74869176652c35d30db89854b5ae84d'
  file: Vyper_contract.vy
  line: 692
  has: assert ecrecover(digest, v, r, s) == owner
  says: permit accepts only an ECDSA signature whose recovered address is the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0xe11ba472f74869176652c35d30db89854b5ae84d'
  file: Vyper_contract.vy
  line: 693
  has: self.allowance[owner][spender] = amount
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve
  source: '0xe11ba472f74869176652c35d30db89854b5ae84d'
  file: Vyper_contract.vy
  lines:
  - 611
  - 623
  has: self.allowance[msg.sender][spender] = amount
  says: approve sets the caller's allowance directly, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xb98df7163e61bf053564bde010985f67279bbcec'
  fn: totalSupply()(uint256)
  is: '5156918772243638814'
  says: vault shares are outstanding at the block
  for:
  - whose
- id: gov-shares
  call: '0xb98df7163e61bf053564bde010985f67279bbcec'
  fn: balanceOf(address)(uint256)
  args:
  - '0x16388463d60ffe0661cf7f1f31a7d658ac790ff7'
  is: '0'
  says: the vault's governance address holds none of the shares
  for:
  - whose
- id: deplimit
  call: '0xb98df7163e61bf053564bde010985f67279bbcec'
  fn: depositLimit()(uint256)
  is: '0'
  says: the deposit limit is zero, so new deposits are closed
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b98df716, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19), candidate. A clone of Yearn''s 0.3.0 vault code
    for DAI: permit accepts only an ECDSA signature that recovers to the owner, and approve works directly, so only
    the signed path is lost and nothing is locked. Deposits are closed (depositLimit 0) and about 5.16 shares are
    outstanding. Who runs this vault stays an open question, so project is empty. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == owner (Vyper_contract.vy:692) before setting allowance; approve (611-623) sets it directly; token() is DAI and depositLimit is 0 on the node"
  claims: "486b9aa6f7b8a690d2724dfdddcdb97a92da21296915c4206600854c1213dc1c"
related: []
---

## What happens

This DAI vault lets a share holder approve a spender by an ECDSA-signed permit, or directly with approve. A holder whose account takes real code can no longer use permit; approve keeps working, and an EIP-7702 delegation still signs. New deposits are closed: the deposit limit is zero.

## Evidence

- [permit](https://etherscan.io/address/0xe11ba472f74869176652c35d30db89854b5ae84d#code) requires the recovered ECDSA signer to equal the owner before it sets the allowance.
- [approve](https://etherscan.io/address/0xe11ba472f74869176652c35d30db89854b5ae84d#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is a minimal clone of the Yearn vault code 0.3.0. permit (lines 656-696) builds the EIP-712 digest, recovers the packed r, s, v signature with ecrecover and asserts it equals owner (line 692), then sets allowance[owner][spender] (line 693). approve (lines 611-623) sets allowance[msg.sender][spender] with no signature, so the same act stays open by a direct call. Under EIP-8151 an owner whose account has real code recovers to nothing and permit reverts; nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: an ERC-1271 path in permit: lines 669-696 have none.
- Ruled out: a pause on permit: lines 669-692 read no shutdown flag; emergencyShutdown is false anyway.
- Ruled out: a fixed gas amount: ecrecover is a Vyper builtin that forwards the gas the call needs.

### Questions

- Which team runs this vault? The code's author is yearn.finance, but the address is not among the first DAI vaults of Yearn's registries 0x50c1a2ea0a861a967d9d0ffe2ae4012c2e053804 and 0xe15461b18ee31b7379019dc523231c57d1cbc18c; its governance is 0x16388463d60ffe0661cf7f1f31a7d658ac790ff7.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
