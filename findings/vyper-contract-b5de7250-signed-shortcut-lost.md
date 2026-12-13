---
id: vyper-contract-b5de7250-signed-shortcut-lost
format: 2
title: Yearn sETH vault holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder with real code; a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5de7250128775a317b3f775a7afcec73571b732'
  name: Vyper_contract
  project: yearn
  label: 'Yearn: yvCurve-sETH-f Token'
  code: verified
  code_url: https://etherscan.io/address/0xfa6ebb3a62dde486f87661d238b53bf6557d386a#code
  proxy_of: '0xfa6ebb3a62dde486f87661d238b53bf6557d386a'
  copies: 31
  family: db9712c528fec5d212407a127fd7032d
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders to approve spenders with a direct call, not a permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0xfa6ebb3a62dde486f87661d238b53bf6557d386a'
  file: Vyper_contract.vy
  line: 802
  has: assert ecrecover(digest, v, r, s) == owner
  says: permit accepts the signature only if ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0xfa6ebb3a62dde486f87661d238b53bf6557d386a'
  file: Vyper_contract.vy
  line: 803
  has: self.allowance[owner][spender] = amount
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve
  source: '0xfa6ebb3a62dde486f87661d238b53bf6557d386a'
  file: Vyper_contract.vy
  lines:
  - 720
  - 732
  has: self.allowance[msg.sender][spender] = amount
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shares
  source: '0xfa6ebb3a62dde486f87661d238b53bf6557d386a'
  file: Vyper_contract.vy
  line: 869
  has: self.balanceOf[to] += shares
  says: vault shares are credited to the depositors' addresses
  for:
  - whose
- id: supply
  call: '0xb5de7250128775a317b3f775a7afcec73571b732'
  fn: totalSupply()(uint256)
  is: '60316847564255309013'
  says: holders keep 60.3 vault shares at the block
  for:
  - what
  - whose
- id: deposit-limit
  call: '0xb5de7250128775a317b3f775a7afcec73571b732'
  fn: depositLimit()(uint256)
  is: '0'
  says: the deposit limit is zero at the block
  for:
  - what
- id: deposit-assert
  source: '0xfa6ebb3a62dde486f87661d238b53bf6557d386a'
  file: Vyper_contract.vy
  line: 923
  has: assert self._totalAssets() + amount <= self.depositLimit
  says: a deposit must stay within the deposit limit
  for:
  - what
- id: team
  source: '0xfa6ebb3a62dde486f87661d238b53bf6557d386a'
  file: Vyper_contract.vy
  line: 5
  has: '@author yearn.finance'
  says: the verified source names Yearn as its author
  for:
  - project
  - what
- id: held
  call: '0xa3d87fffce63b53e0d54faa1cc983b7eb0b74a9c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb5de7250128775a317b3f775a7afcec73571b732'
  is: '63104717526180687697'
  says: the vault holds 63.1 Curve sETH LP tokens
  for:
  - notes
- id: gas-all
  bytecode: '0xfa6ebb3a62dde486f87661d238b53bf6557d386a'
  has: 60206000608061052060015afa
  says: the recovery call to the precompile forwards all remaining gas
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5de7250, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Yearn Curve sETH factory vault clone: permit (ecrecover, all gas) beside a direct approve; a
    holder whose account takes real code loses only permit. INFORMATIONAL PQ-19 notice, not LOW. The row''s activity
    figure (161 calls) is not backed and is not on the card. Refuter agreed.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == owner (Vyper_contract.vy:802) before setting allowance (803); approve (720-732) sets the caller's allowance directly; supply and limit re-read ok."
  claims: "b320156eee6665309be686bd229e3599cedfff5b788917eefd4a784d49c0feae"
related: []
---

## What happens

This Yearn vault lets a share holder approve a spender by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working. Deposits are closed; holders keep 60.3 shares.

## Evidence

- [permit](https://etherscan.io/address/0xfa6ebb3a62dde486f87661d238b53bf6557d386a#code) sets the allowance only when ecrecover returns the owner; it never asks the owner's code.
- [approve](https://etherscan.io/address/0xfa6ebb3a62dde486f87661d238b53bf6557d386a#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is a 45-byte clone that delegates to a Yearn Vault 0.4.5 implementation (Vyper 0.3.3) and keeps its own state (name Curve sETH Factory yVault, 60.3 shares, 63.1 Curve sETH LP tokens held). permit (lines 766-807) builds the EIP-712 digest with the owner's nonce, recovers it with ecrecover and asserts the result equals owner (line 802), then sets allowance[owner][spender] (line 803). approve (lines 720-732) sets allowance[msg.sender][spender] with no signature, so the same approval stays open to a holder whose account has real code. Under EIP-8151 ecrecover returns nothing for such an owner and permit reverts; nothing is locked. Deposits: depositLimit is 0 at the block, so deposit with an amount fails the assert at line 923 and the default amount underflows at depositLimit - totalAssets.

### Checks

- Header facts: this address alone, at block 26,438,999; 31 addresses run this code.
- Ruled out: An ERC-1271 path for owners with code: permit has none (lines 766-807), and it is the only ecrecover in the source.
- Ruled out: A fixed gas amount: the precompile call in the implementation's bytecode passes GAS (60015afa), so it forwards all gas and nothing breaks with nobody migrating.
- Ruled out: An unused implementation: this address is an initialized clone with its own shares and holdings (totalSupply and token balance read at the block); the 31 copies of the code are not counted here.
- Ruled out: Activity: the dossier counts no calls in the 90 days to the block, while the row claimed 161; the card states no activity.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
