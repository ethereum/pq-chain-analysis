---
id: wrappedpcetoken-40a8a7be-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit and vote-by-signature
status: confirmed
severity: INFORMATIONAL
justification: Signed approvals and votes stop for holders whose accounts take real code; direct calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x40a8a7be3c11c752196e4397da45f361e7c01043'
  name: WrappedPCEToken
  code: verified
  code_url: https://etherscan.io/address/0x37393703edca6e00da47ef9fe9228f31dd0a75ea#code
  proxy_of: '0x37393703edca6e00da47ef9fe9228f31dd0a75ea'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb3ff2e1abbb6194ff2d47047642981f12d37610a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve and delegate from their own account, not signatures, once their account takes
  real code.
evidence_level: source
checks:
- id: impl
  storage: '0x40a8a7be3c11c752196e4397da45f361e7c01043'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000037393703edca6e00da47ef9fe9228f31dd0a75ea'
  says: the proxy runs the implementation at 0x3739..75ea
  for:
  - what
- id: permit
  source: '0x37393703edca6e00da47ef9fe9228f31dd0a75ea'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 67
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and compares it with the owner
  for:
  - evidence-1
  - justification
  - what
- id: delegatesig
  source: '0x37393703edca6e00da47ef9fe9228f31dd0a75ea'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 176
  - 177
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x37393703edca6e00da47ef9fe9228f31dd0a75ea'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 155
  has: function approve(address spender, uint256 value)
  says: approve is a direct call with no signature
  for:
  - action
  - justification
  - what
- id: delegate
  source: '0x37393703edca6e00da47ef9fe9228f31dd0a75ea'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 157
  has: function delegate(address delegatee)
  says: delegate is a direct call with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x40a8a7be3c11c752196e4397da45f361e7c01043'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token is minted at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-40a8a7be, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): permit and delegateBySig recover the signer with
    ECDSA only, no ERC-1271 branch; approve and delegate stay direct calls; the bare implementation was already
    removed with this proxy as the address that runs its code.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20PermitUpgradeable.sol:66) and delegateBySig (VotesUpgradeable.sol:176) use plain ECDSA.recover with no ERC-1271; approve and delegate are direct; totalSupply is 0 at the block."
  claims: "8d7e471c82e457480132daf1e63e1d8ff270126fe561ef9cc7bf7b5dbe6193d4"
related: []
---

## What happens

This upgradeable wrapped token accepts permit and delegateBySig signatures checked with plain ECDSA. A holder whose account takes real code can no longer use them; an EIP-7702 delegation keeps working. Direct approve and delegate calls still work, and at the block the total supply is zero.

## Evidence

- [permit](https://etherscan.io/address/0x40a8a7be3c11c752196e4397da45f361e7c01043#code) recovers the signer with ECDSA and requires it to equal the owner.
- [delegateBySig](https://etherscan.io/address/0x40a8a7be3c11c752196e4397da45f361e7c01043#code) recovers the signer with ECDSA and delegates votes from it.

## Reviewer notes

### Mechanism

The proxy runs the implementation at the EIP-1967 slot. ERC20PermitUpgradeable.permit (lines 49-71) and VotesUpgradeable.delegateBySig (lines 164-179) recover the signer with ECDSA.recover and compare it with the owner or use it as the delegator. Neither asks ERC-1271. Under EIP-8151 recovery returns nothing for an account with real code, so both revert for such holders. approve (ERC20Upgradeable line 155) and delegate (VotesUpgradeable line 157) need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit and delegateBySig have none.
- Ruled out: funds held: totalSupply is 0 at the block.
- Ruled out: a fixed gas amount for the recovery: both call ECDSA.recover, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
