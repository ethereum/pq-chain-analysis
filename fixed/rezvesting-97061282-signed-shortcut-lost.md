---
id: rezvesting-97061282-signed-shortcut-lost
format: 2
title: REZ vesting holders whose accounts take real code lose delegateBySig
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, by moving its account to real code; the direct delegate call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9706128269f3476a1bd1a511c75bea75422a1edb'
  name: REZVesting
  code: verified
  code_url: https://etherscan.io/address/0xed64c2c8aab9f7a1628dd39ae35f26905bdae94e#code
  proxy_of: '0xed64c2c8aab9f7a1628dd39ae35f26905bdae94e'
  copies: 2
  family: 2c0f6c3fcd15ce6abefb253bfea721d7
  upgradeable: 'yes'
  admin: '0x9115ac0dec6c3f6e0b700d166ff79c5154dc6fd6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 39
impact: liveness
action: Tell holders to delegate with a direct delegate call, not a signature, once their account takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0x9706128269f3476a1bd1a511c75bea75422a1edb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ed64c2c8aab9f7a1628dd39ae35f26905bdae94e'
  says: the proxy runs the implementation whose source is read
  for:
  - notes
- id: sig
  source: '0xed64c2c8aab9f7a1628dd39ae35f26905bdae94e'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  line: 143
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xed64c2c8aab9f7a1628dd39ae35f26905bdae94e'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  line: 126
  has: function delegate(address delegatee) public virtual override {
  says: delegate lets the caller delegate with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0xed64c2c8aab9f7a1628dd39ae35f26905bdae94e'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-97061282, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: re-rated
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers the signer by ECDSA (VotesUpgradeable.sol:143, no ERC-1271); delegate(address) (line 126) does the same act for msg.sender; REZVesting.sol overrides neither."
  claims: "6dcecb9c368ec82a3ee83d4dea24b57e584c7e2d171915bcabf7ee733e6560ab"
related: []
---

## What happens

REZVesting lets a holder delegate voting power by an ECDSA signature or by calling delegate itself. A holder whose account takes real code can no longer sign a delegation; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xed64c2c8aab9f7a1628dd39ae35f26905bdae94e#code) recovers the signer with ECDSA and delegates for that address.
- [delegate](https://etherscan.io/address/0xed64c2c8aab9f7a1628dd39ae35f26905bdae94e#code) delegates for the caller with no signature.

## Reviewer notes

### Mechanism

VotesUpgradeable.delegateBySig (lines 134-150) recovers the signer with ECDSAUpgradeable.recover and delegates for it. delegate (line 126) does the same for msg.sender. Under EIP-8151 ecrecover returns nothing for a signer with real code, so only the signed path is lost. The proxy points at the implementation by the EIP-1967 slot.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the implementation holds no isValidSignature selector.
- Ruled out: a rated issue: claim() and the owner functions use msg.sender or onlyOwner, no recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
