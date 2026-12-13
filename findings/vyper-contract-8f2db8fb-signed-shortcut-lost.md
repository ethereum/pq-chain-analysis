---
id: vyper-contract-8f2db8fb-signed-shortcut-lost
format: 2
title: Vault share permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its account to real code loses the permit; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8f2db8fbefc24389f09587085d73f80dafc9700a'
  name: Vyper_contract
  code: verified
  code_url: https://etherscan.io/address/0x8f2db8fbefc24389f09587085d73f80dafc9700a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 71
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders to approve spenders with approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x8f2db8fbefc24389f09587085d73f80dafc9700a'
  file: Vyper_contract.vy
  line: 823
  has: assert ecrecover(digest, v, r, s) == owner
  says: permit requires the ECDSA-recovered address to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0x8f2db8fbefc24389f09587085d73f80dafc9700a'
  file: Vyper_contract.vy
  line: 824
  has: self.allowance[owner][spender] = amount
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
- id: permit-guards
  source: '0x8f2db8fbefc24389f09587085d73f80dafc9700a'
  file: Vyper_contract.vy
  lines:
  - 800
  - 801
  has: assert expiry == 0 or expiry >= block.timestamp
  says: permit's only guards are a non-zero owner and the permit's own expiry
  for:
  - what
- id: approve
  source: '0x8f2db8fbefc24389f09587085d73f80dafc9700a'
  file: Vyper_contract.vy
  line: 751
  has: self.allowance[msg.sender][spender] = amount
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shares-issued
  source: '0x8f2db8fbefc24389f09587085d73f80dafc9700a'
  file: Vyper_contract.vy
  line: 890
  has: self.balanceOf[to] += shares
  says: deposits issue shares to the depositor's chosen recipient
  for:
  - whose
- id: supply
  call: '0x8f2db8fbefc24389f09587085d73f80dafc9700a'
  fn: totalSupply()(uint256)
  args: []
  is: '26960467'
  says: vault shares are outstanding at the block
  for:
  - what
  - whose
- id: token
  call: '0x8f2db8fbefc24389f09587085d73f80dafc9700a'
  fn: token()(address)
  args: []
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: the vault's underlying token is USDC
  for:
  - what
- id: gas-all
  bytecode: '0x8f2db8fbefc24389f09587085d73f80dafc9700a'
  has: 61024060015afa
  says: the recovery calls precompile 1 with all remaining gas
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8f2db8fb, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed: INFORMATIONAL PQ-19; permit live beside approve, users'' shares.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ecrecover==owner (Vyper_contract.vy:823, no ERC-1271), approve:751 sets the same allowance directly; guards 800-801 only, supply 26960467: live"
  claims: "1a4465bfa284b98b41dbf376c1c6d6581c4fe3990221b57f3f87325a33f7a8b8"
related: []
---

## What happens

This USDC vault lets a share holder approve a spender by an ECDSA-signed permit or by calling approve. The permit has no pause or cap and shares are outstanding, so it is live. A holder whose account takes real code loses the permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x8f2db8fbefc24389f09587085d73f80dafc9700a#code) sets an allowance only if the ECDSA-recovered address equals the owner.
- [approve](https://etherscan.io/address/0x8f2db8fbefc24389f09587085d73f80dafc9700a#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (lines 787-828) checks owner != 0 and that expiry is 0 or not passed (lines 800-801), builds the EIP-712 digest with the owner's nonce, splits the 65-byte signature into r, s, v and requires ecrecover(digest, v, r, s) == owner (line 823), then writes allowance[owner][spender] (line 824). No other guard: emergency shutdown, the deposit limit and the whitelist touch deposit and withdraw, not permit or approve. approve (lines 742-754) writes allowance[msg.sender][spender] directly. The contract is not upgradeable, so nothing changes the permit path. The recovery is a STATICCALL to the precompile with all remaining gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with real code: permit has none (lines 787-828).
- Ruled out: a fixed gas amount for the recovery: the bytecode calls precompile 1 with GAS (61024060015afa), not a constant.
- Ruled out: a closed path: totalSupply is 26960467 base units at the block and permit has no flag, window or cap; governance (a Safe) has no setting over it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
