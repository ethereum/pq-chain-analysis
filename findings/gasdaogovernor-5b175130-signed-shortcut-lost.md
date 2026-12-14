---
id: gasdaogovernor-5b175130-signed-shortcut-lost
format: 2
title: GasDAO voters lose castVoteBySig once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed ballot stops, and only for a voter whose account takes real code; castVote keeps
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b1751306597a76c8e6d2bfb8e952f8855ed976d'
  name: GasDaoGovernor
  code: verified
  code_url: https://etherscan.io/address/0x5b1751306597a76c8e6d2bfb8e952f8855ed976d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell voters to cast ballots directly before moving their accounts to real code; castVoteBySig stops for
  them.
evidence_level: source
checks:
- id: sig-entry
  source: '0x5b1751306597a76c8e6d2bfb8e952f8855ed976d'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 311
  has: function castVoteBySig(
  says: the signed ballot is an entry point of this governor
  for:
  - evidence-1
  - what
- id: sig-recover
  source: '0x5b1751306597a76c8e6d2bfb8e952f8855ed976d'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 318
  has: address voter = ECDSA.recover(
  says: the voter is recovered from the signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-vote
  source: '0x5b1751306597a76c8e6d2bfb8e952f8855ed976d'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 291
  has: function castVote(uint256 proposalId, uint8 support) public virtual override returns (uint256) {
  says: castVote counts the same ballot from the caller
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
- who: r-5b175130, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The governor''s castVoteBySig recovers the voter with ECDSA (Governor.sol lines 311-324) and
    casts the vote for that address, while castVote casts the same ballot from the caller. PQ-19 migration notice,
    severity moved from the study''s LOW to INFORMATIONAL. The refuter agreed: no ERC-1271 path exists and the direct
    call does the same act.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig recovers the voter with ECDSA at line 318, castVote casts the same ballot from the caller at line 291, and no ERC-1271 selector exists."
  claims: "122c345db84a5d476c3039d40deaaa308de0d8f61d61d9db2b6de0974e3ed41b"
related: []
---

## What happens

This governor lets a voter cast a ballot with an off-chain ECDSA signature, which names the voter by recovering the signer from the ballot. A voter whose account takes real code recovers nothing, so castVoteBySig stops working; castVote, a direct call, still counts the same ballot.

## Evidence

- [Governor.sol](https://etherscan.io/address/0x5b1751306597a76c8e6d2bfb8e952f8855ed976d#code) recovers the voter from the ballot signature with ECDSA and casts the vote for that address.
- [Governor.sol](https://etherscan.io/address/0x5b1751306597a76c8e6d2bfb8e952f8855ed976d#code) casts a ballot from the caller with no signature.

## Reviewer notes

### Mechanism

Governor.castVoteBySig (lines 311-324) recovers the voter with ECDSA.recover at line 318 and calls _castVote for that address. castVote (lines 291-294) uses _msgSender() with no signature. This governor is the GasDAO governance contract, whose code is verified at this address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the voter is the ECDSA recovery, with no signature check on that account.
- Ruled out: a direct path for the same act: castVote (lines 291-294) counts the same ballot from the caller.
- Ruled out: a closed path: the governor runs its code at this address.
- Ruled out: a fault usable today: the signature only casts the signer's own ballot.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
