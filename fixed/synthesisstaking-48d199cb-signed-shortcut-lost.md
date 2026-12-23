---
id: synthesisstaking-48d199cb-signed-shortcut-lost
format: 2
title: Signed permit and delegation recover the holder with ECDSA
status: confirmed
severity: INFORMATIONAL
justification: permit and delegateBySig recover the holder with ECDSA; direct approve and delegate are declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x48d199cb3a7190fc25c0347c13d9afa658fae1c0'
  name: SynthesisStaking
  code: verified
  code_url: https://etherscan.io/address/0x48d199cb3a7190fc25c0347c13d9afa658fae1c0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x404af5d7fcc29e72b9886301cbce909716612bc6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: permit-head
  source: '0x48d199cb3a7190fc25c0347c13d9afa658fae1c0'
  file: SynthesisStaking.sol
  has: function permit(
  says: line 1189 declares permit
  line: 1189
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x48d199cb3a7190fc25c0347c13d9afa658fae1c0'
  file: SynthesisStaking.sol
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers a signer with ECDSA
  lines:
  - 1189
  - 1208
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0x48d199cb3a7190fc25c0347c13d9afa658fae1c0'
  file: SynthesisStaking.sol
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: line 1205 requires the recovered signer to equal owner
  line: 1205
  for:
  - evidence-1
  - what
- id: permit-act
  source: '0x48d199cb3a7190fc25c0347c13d9afa658fae1c0'
  file: SynthesisStaking.sol
  has: _approve(owner, spender, value);
  says: line 1207 approves for owner
  line: 1207
  for:
  - what
- id: ecrecover-lib
  source: '0x48d199cb3a7190fc25c0347c13d9afa658fae1c0'
  file: SynthesisStaking.sol
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library's tryRecover calls ecrecover
  line: 937
  for:
  - what
- id: approve-head
  source: '0x48d199cb3a7190fc25c0347c13d9afa658fae1c0'
  file: SynthesisStaking.sol
  has: function approve(address spender, uint256 amount)
  says: line 283 declares approve
  line: 283
  for:
  - what
- id: approve-act
  source: '0x48d199cb3a7190fc25c0347c13d9afa658fae1c0'
  file: SynthesisStaking.sol
  has: _approve(owner, spender, amount);
  says: line 285 approves for the caller
  line: 285
  for:
  - justification
  - what
- id: delsig-head
  source: '0x48d199cb3a7190fc25c0347c13d9afa658fae1c0'
  file: SynthesisStaking.sol
  has: function delegateBySig(
  says: line 1719 declares delegateBySig
  line: 1719
  for:
  - evidence-2
  - what
- id: delsig-body
  source: '0x48d199cb3a7190fc25c0347c13d9afa658fae1c0'
  file: SynthesisStaking.sol
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers a signer with ECDSA
  lines:
  - 1719
  - 1736
  for:
  - evidence-2
  - justification
  - what
- id: delsig-act
  source: '0x48d199cb3a7190fc25c0347c13d9afa658fae1c0'
  file: SynthesisStaking.sol
  has: _delegate(signer, delegatee);
  says: line 1735 delegates for the recovered signer
  line: 1735
  for:
  - evidence-2
  - what
- id: delegate-head
  source: '0x48d199cb3a7190fc25c0347c13d9afa658fae1c0'
  file: SynthesisStaking.sol
  has: function delegate(address delegatee)
  says: line 1712 declares delegate
  line: 1712
  for:
  - what
- id: delegate-act
  source: '0x48d199cb3a7190fc25c0347c13d9afa658fae1c0'
  file: SynthesisStaking.sol
  has: _delegate(_msgSender(), delegatee);
  says: line 1713 delegates for the caller
  line: 1713
  for:
  - justification
  - what
- id: name-line
  source: '0x48d199cb3a7190fc25c0347c13d9afa658fae1c0'
  file: SynthesisStaking.sol
  has: contract SynthesisStaking is
  says: the contract declaration
  line: 2843
  for:
  - name
- id: supply
  call: '0x48d199cb3a7190fc25c0347c13d9afa658fae1c0'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: paused
  call: '0x48d199cb3a7190fc25c0347c13d9afa658fae1c0'
  fn: paused()(bool)
  is: false
  says: paused() reads false
  for:
  - what
- id: permit-valid
  call: '0x48d199cb3a7190fc25c0347c13d9afa658fae1c0'
  data: '0xd505accf000000000000000000000000c41698c3747fd0205da138fb7413dbabaccc4f42000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001ce64f6b3b2d4f14e0fa8e9d68ef6bc1ea083889173c71fc9f3bcb4b09c075b9dd4c4e487aa64e7d62274c1b0db139bf10a9ff0995d0baa1bb772be2cbda6430b3'
  is: ''
  says: permit called with a signature from a throwaway key returns without reverting
  for:
  - what
- id: permit-bad
  call: '0x48d199cb3a7190fc25c0347c13d9afa658fae1c0'
  data: '0xd505accf000000000000000000000000c41698c3747fd0205da138fb7413dbabaccc4f42000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000003e900000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001ce64f6b3b2d4f14e0fa8e9d68ef6bc1ea083889173c71fc9f3bcb4b09c075b9dd4c4e487aa64e7d62274c1b0db139bf10a9ff0995d0baa1bb772be2cbda6430b3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same call with a changed value reverts
  for:
  - what
- id: no-1271
  bytecode: '0x48d199cb3a7190fc25c0347c13d9afa658fae1c0'
  has: 1626ba7e
  absent: true
  says: the isValidSignature selector 1626ba7e is absent from the runtime code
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
- who: r-0x48d199cb, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit and delegateBySig recover the holder with ECDSA; direct approve and
    delegate are declared.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: permit and delegateBySig each have head, recover (ECDSA.recover, plus ecrecover-lib), comparison/act checks; direct approve and delegate twins have head and act-line checks for the same acts; supply 0, paused false, permit-valid/permit-bad show the signed path runs (live) with state read."
  claims: "3d8f95a9bd1a03ff02ca977eddb6ceefddf384e5d194610971e232f2d4809880"
related: []
---

## What happens

permit recovers the signer with ECDSA and requires it to equal the owner. delegateBySig recovers the delegator with ECDSA. totalSupply() reads 0, paused() reads false; a valid test signature passes permit, a changed value reverts. Direct approve and delegate functions are declared.

## Evidence

- [permit](https://etherscan.io/address/0x48d199cb3a7190fc25c0347c13d9afa658fae1c0#code) recovers with ECDSA and requires the signer to equal owner.
- [delegateBySig](https://etherscan.io/address/0x48d199cb3a7190fc25c0347c13d9afa658fae1c0#code) recovers its delegator with ECDSA, then delegates for that address.

## Reviewer notes

### Mechanism

permit-body and permit-cmp show the recovery and comparison; permit-act the approval; delsig-body and delsig-act the delegation; approve-act and delegate-act the direct twins; no-1271 shows the isValidSignature selector absent from the runtime code; permit-valid and permit-bad show the function runs for a valid signature and fails for a changed value.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: totalSupply is read by supply; paused by paused; the throwaway-key permit by permit-valid and permit-bad.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
