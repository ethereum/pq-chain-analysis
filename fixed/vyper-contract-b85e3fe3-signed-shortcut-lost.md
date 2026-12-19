---
id: vyper-contract-b85e3fe3-signed-shortcut-lost
format: 2
title: aETHc vault share holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder with real code still approves by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb85e3fe36a6084985e66d704abd4be4ea51e06ce'
  name: Vyper_contract
  code: verified
  code_url: https://etherscan.io/address/0x0f9f39f6aabc86c457901df26275c72de32b26a4#code
  proxy_of: '0x0f9f39f6aabc86c457901df26275c72de32b26a4'
  copies: 10
  family: 552a55ef840ab58798ca0538bc93d4aa
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders to call approve directly, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0x0f9f39f6aabc86c457901df26275c72de32b26a4'
  file: Vyper_contract.vy
  line: 840
  has: assert ecrecover(digest, v, r, s) == owner
  says: permit accepts only an ECDSA signature that recovers to owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0x0f9f39f6aabc86c457901df26275c72de32b26a4'
  file: Vyper_contract.vy
  line: 841
  has: self.allowance[owner][spender] = amount
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
- id: approve
  source: '0x0f9f39f6aabc86c457901df26275c72de32b26a4'
  file: Vyper_contract.vy
  line: 768
  has: self.allowance[msg.sender][spender] = amount
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0xb85e3fe36a6084985e66d704abd4be4ea51e06ce'
  fn: name()(string)
  is: aETHc sVault
  says: the clone is initialized as the aETHc vault
  for:
  - what
- id: token
  call: '0xb85e3fe36a6084985e66d704abd4be4ea51e06ce'
  fn: token()(address)
  is: '0xe95a203b1a91a908f9b9ce46459d101078c2c3cb'
  says: the vault's underlying token is set
  for:
  - notes
- id: supply
  call: '0xb85e3fe36a6084985e66d704abd4be4ea51e06ce'
  fn: totalSupply()(uint256)
  is: '0'
  says: no vault shares exist at the block
  for:
  - what
- id: shutdown
  call: '0xb85e3fe36a6084985e66d704abd4be4ea51e06ce'
  fn: emergencyShutdown()(bool)
  is: 'false'
  says: the vault is not shut down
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
- who: r-b85e3fe3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19). An aETHc sVault clone: permit sets an allowance
    only when ecrecover returns the owner (lines 840-841), with no ERC-1271 path, and approve (line 768) needs no
    signature. No shares exist and the address holds nothing at the block, so the old value does not hold; deposits
    are open, so holders can appear. Project and whose stay empty. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == owner (Vyper_contract.vy:840) with no ERC-1271 branch; approve (line 768) sets the same allowance directly; supply 0 and not shut down on node"
  claims: "9df0cdb89c5333dc6123f74e3afef3f6a91420c5584a8a894ecb79ab26cef4b5"
related: []
---

## What happens

This aETHc vault lets a share holder approve a spender by an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. No vault shares exist at this block.

## Evidence

- [permit](https://etherscan.io/address/0x0f9f39f6aabc86c457901df26275c72de32b26a4#code) sets the allowance only when ecrecover returns the owner; approve sets it for the caller with no signature.

## Reviewer notes

### Mechanism

The address is a minimal clone of a Yearn-style vault (API 0.4.3). permit (lines 803-846) builds the EIP-712 digest, recovers the signer with ecrecover and asserts it equals owner (line 840), then sets allowance[owner][spender] (line 841). There is no ERC-1271 branch. approve (lines 758-770) sets allowance[msg.sender][spender] with no signature, so a holder whose account has real code keeps the same act by a direct call. Under EIP-8151 ecrecover returns nothing for an account with real code, so only the permit path is lost; nothing is locked. At block 26,438,999 the clone is initialized (token aETHc, activation set), not shut down, deposit limit 5,000 tokens, and totalSupply is 0: nobody holds shares now.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 803-846).
- Ruled out: an unused implementation: this clone is initialized itself (activation and token set) and its deposit path is open (emergencyShutdown false, depositLimit 5e21).
- Ruled out: a rated issue: ecrecover is called by the compiler with all gas, not a fixed amount below 6,100, and no other party holds a signature checked later.
- Ruled out: the deposit lockdown for contract callers (lines 950-952): contractLockdown is false at the block, and it is not an EIP-8151 effect.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
