---
id: debteurspkcctoken-9ffa7b44-signed-shortcut-lost
format: 2
title: Permit signatures are recovered with ECDSA beside a direct approve
status: confirmed
severity: INFORMATIONAL
justification: Permit and approve both call _approve; a migration notice, so INFORMATIONAL.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ffa7b44295b26cbd99ddb83ace45902909d4dd2'
  name: DebtEURSPKCCToken
  code: verified
  code_url: https://etherscan.io/address/0xa8ee47f77b6119c04cb404506afb2f9f60d89518#code
  proxy_of: '0xa8ee47f77b6119c04cb404506afb2f9f60d89518'
  copies: 2
  family: c1d920ef98333aa04f3c4bc997fd3d4e
  upgradeable: 'yes'
  admin: '0x3da135b265cb609ccc7b555dad66450debb7239f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: permit-head
  source: '0xa8ee47f77b6119c04cb404506afb2f9f60d89518'
  file: ERC20PermitUpgradeable.sol
  line: 49
  has: function permit(
  says: the permit function is declared here
  for:
  - what
- id: permit-body
  source: '0xa8ee47f77b6119c04cb404506afb2f9f60d89518'
  file: ERC20PermitUpgradeable.sol
  lines:
  - 49
  - 72
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the whole permit function recovers the signer with ECDSA.recover
  for:
  - evidence-1
  - what
- id: permit-cmp
  source: '0xa8ee47f77b6119c04cb404506afb2f9f60d89518'
  file: ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: the recovered address is compared with the owner argument
  for:
  - evidence-1
  - what
- id: permit-act
  source: '0xa8ee47f77b6119c04cb404506afb2f9f60d89518'
  file: ERC20PermitUpgradeable.sol
  line: 71
  has: _approve(owner, spender, value);
  says: permit calls _approve
  for:
  - justification
  - what
- id: permit-deadline
  source: '0xa8ee47f77b6119c04cb404506afb2f9f60d89518'
  file: ERC20PermitUpgradeable.sol
  line: 58
  has: if (block.timestamp > deadline) {
  says: permit reverts when the deadline is before the block time
  for:
  - what
- id: approve-head
  source: '0xa8ee47f77b6119c04cb404506afb2f9f60d89518'
  file: ERC20Upgradeable.sol
  line: 155
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: the direct approve is declared here
  for:
  - what
- id: approve-act
  source: '0xa8ee47f77b6119c04cb404506afb2f9f60d89518'
  file: ERC20Upgradeable.sol
  line: 157
  has: _approve(owner, spender, value);
  says: approve calls _approve for the caller
  for:
  - justification
  - what
- id: contract-name
  source: '0xa8ee47f77b6119c04cb404506afb2f9f60d89518'
  file: DebtEURSPKCC.sol
  line: 31
  has: contract DebtEURSPKCCToken is
  says: the implementation's contract declaration
  for:
  - name
- id: no-1271
  bytecode: '0xa8ee47f77b6119c04cb404506afb2f9f60d89518'
  has: 1626ba7e
  absent: true
  says: the implementation's code has no ERC-1271 selector
  for:
  - what
- id: impl-slot
  storage: '0x9ffa7b44295b26cbd99ddb83ace45902909d4dd2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a8ee47f77b6119c04cb404506afb2f9f60d89518'
  says: the address's EIP-1967 implementation slot holds the implementation
  for:
  - notes
- id: supply
  call: '0x9ffa7b44295b26cbd99ddb83ace45902909d4dd2'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: paused
  call: '0x9ffa7b44295b26cbd99ddb83ace45902909d4dd2'
  fn: paused()(bool)
  is: false
  says: paused() reads false
  for:
  - what
- id: permit-ok
  call: '0x9ffa7b44295b26cbd99ddb83ace45902909d4dd2'
  data: '0xd505accf000000000000000000000000e05fcc23807536bee418f142d19fa0d21bb0cff700000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c2aec586395324336db0e400ae596ce7814381d11fb9e8444d1fddfbed582548049a128b46b3bfd454d03d9806169376ef997ad4729cc6c60b10c41743a7fd5f9'
  is: 0x
  says: permit with a signature by a throwaway key over its own owner, spender, value 1 and a far deadline returns
    without reverting
  for:
  - what
- id: permit-bad
  call: '0x9ffa7b44295b26cbd99ddb83ace45902909d4dd2'
  data: '0xd505accf000000000000000000000000e05fcc23807536bee418f142d19fa0d21bb0cff700000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c2aec586395324336db0e400ae596ce7814381d11fb9e8444d1fddfbed582548049a128b46b3bfd454d03d9806169376ef997ad4729cc6c60b10c41743a7fd5f9'
  reverts_with: '0x4b800e46'
  says: the same call with value 2 reverts with the invalid-signer error
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x9ffa7b44, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit and approve both call _approve; a migration notice, so INFORMATIONAL.;
    the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20PermitUpgradeable.sol:49-72) recovers with ECDSA.recover, compares to owner (l.67), calls _approve (l.71); direct approve (ERC20Upgradeable.sol:155-157) does the same; supply 0, paused false read."
  claims: "2f6de4360ccfa5c916cdbc786050803bc95103663617f5676ff50da6d6277045"
related: []
---

## What happens

Permit recovers the signer with ECDSA.recover and requires it to equal owner, then calls _approve; approve also calls _approve. Total supply reads 0 and paused() reads false. A valid throwaway-key signature returns; a changed value reverts.

## Evidence

- [permit](https://etherscan.io/address/0xa8ee47f77b6119c04cb404506afb2f9f60d89518#code) recovers the signer with ECDSA and compares it with owner.

## Reviewer notes

### Mechanism

permit-body recovers with ECDSA.recover and permit-cmp compares the result with owner; permit-act calls _approve, as approve-act does. no-1271 reads no ERC-1271 selector in the implementation; impl-slot shows the implementation behind this address.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: permit-deadline, permit-ok and permit-bad read the deadline guard and a signature accepted then rejected; supply and paused read the state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
