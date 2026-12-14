---
id: strsrp1votes-0212584d-signed-shortcut-lost
format: 2
title: Staked RSR holders lose signed delegation when their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signed delegation stops for a holder whose account takes real code; delegating by a direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0212584d485d5994026d10cb607ae0ae38f6bdae'
  name: StRSRP1Votes
  code: verified
  code_url: https://etherscan.io/address/0x7af9cd3d081ff3df92c19294a6e8056262dd7c93#code
  proxy_of: '0x7af9cd3d081ff3df92c19294a6e8056262dd7c93'
  copies: 14
  family: 9e1867874c1e89e18f856f319e855c84
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell stRSR holders to set their vote delegate with delegate before moving their account to real code.
evidence_level: source
checks:
- id: impl
  storage: '0x0212584d485d5994026d10cb607ae0ae38f6bdae'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000007af9cd3d081ff3df92c19294a6e8056262dd7c93'
  says: the proxy runs the implementation StRSRP1Votes
  for:
  - evidence-1
  - what
- id: recover
  source: '0x7af9cd3d081ff3df92c19294a6e8056262dd7c93'
  file: contracts/p1/StRSRVotes.sol
  line: 127
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA only
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: direct
  source: '0x7af9cd3d081ff3df92c19294a6e8056262dd7c93'
  file: contracts/p1/StRSRVotes.sol
  lines:
  - 114
  - 116
  has: _delegate(_msgSender(), delegatee);
  says: delegate lets the caller delegate with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0212584d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Staked RSR holders lose signed delegation when their account takes real code. PQ-19 INFORMATIONAL
    (a migration notice), was LOW. Filed as confirmed. Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig (StRSRVotes.sol:118-133) recovers with ECDSAUpgradeable only, no ERC-1271 branch; delegate (114) is the direct twin; permit alone uses ERC-1271 (Permit.sol:19); PQ-19 fits."
  claims: "87d83ec07096196913eaa8c70076435b43f15d462f519187942859f2051c62fa"
related: []
---

## What happens

This staked RSR token lets a holder delegate voting power by a signature, which it recovers with ECDSA. A holder whose account takes real code can no longer sign this; an EIP-7702 delegation keeps working. Delegating by a direct call stays open.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x7af9cd3d081ff3df92c19294a6e8056262dd7c93#code) recovers the signer with ECDSA and delegates for that address.
- [delegate](https://etherscan.io/address/0x7af9cd3d081ff3df92c19294a6e8056262dd7c93#code) delegates for the caller with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to StRSRP1Votes. delegateBySig (StRSRVotes.sol 118-133) recovers the signer with ECDSAUpgradeable.recover, checks the nonce and calls _delegate for that signer; there is no ERC-1271 path. delegate (line 114) does the same for msg.sender. permit is separate: it asks a signer with code through ERC-1271 (Permit.sol), so it is not lost.

### Checks

- Header facts: this address alone, at block 26,438,999; 14 addresses run this code.
- Ruled out: permit: PermitLib asks owners with code through ERC-1271, so permit is not lost.
- Ruled out: A fixed gas amount for the recovery: none, ecrecover is reached through the library with all gas.
- Ruled out: Funds: no claim made about holdings; delegation moves votes, not tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
