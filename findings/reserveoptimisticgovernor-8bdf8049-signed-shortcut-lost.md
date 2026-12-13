---
id: reserveoptimisticgovernor-8bdf8049-signed-shortcut-lost
format: 2
title: Governor voters lose signed votes if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The relayed vote needs the voter's signature; the direct castVote stays.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x8bdf8049ca08240eb7f57b8d676acb6e577d388e"
  name: "ReserveOptimisticGovernor"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8bdf8049ca08240eb7f57b8d676acb6e577d388e#code
  proxy_of: "0x55b58937b25d8540fb1d35c9eff1a53edc18cd5c"
  copies: 1
  family: "0x02edaa23eee8f6c6b7b3ed5c932525a545b71cddce4bbcaf4e149e525dd7ad3f"
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Cast votes with the direct castVote once the voter's account takes code.
evidence_level: source
checks:
- id: votesig-src
  source: "0x55b58937b25d8540fb1d35c9eff1a53edc18cd5c"
  file: node_modules/@openzeppelin/contracts-upgradeable/governance/GovernorUpgradeable.sol
  lines: [595, 602]
  has: "SignatureChecker.isValidSignatureNow("
  says: castVoteBySig validates the voter's signature with ECDSA first and ERC-1271 only as a fallback
  for: [what, evidence-1, justification]
- id: direct-vote
  source: "0x55b58937b25d8540fb1d35c9eff1a53edc18cd5c"
  file: node_modules/@openzeppelin/contracts-upgradeable/governance/GovernorUpgradeable.sol
  line: 540
  has: "function castVote(uint256 proposalId, uint8 support) public virtual returns (uint256)"
  says: castVote votes by direct call from the voter, no signature
  for: [justification, action, evidence-2]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-19
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: castVoteBySig validates with ECDSA first and ERC-1271 only as fallback (votesig-src); castVote stays a direct call (direct-vote)"
  claims: "0108e27627e35dcb9eb5c5b9fcc4ce65a16fb46566fa1e71f195c625a0437a78"
related: []
---

## What happens

This ReserveOptimisticGovernor instance (an OpenZeppelin Governor) lets a relayer cast a holder's vote on the holder's signature. A voter whose account takes real code stops recovering in castVoteBySig; the direct castVote stays.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x55b58937b25d8540fb1d35c9eff1a53edc18cd5c#code) validates the signature with SignatureChecker.isValidSignatureNow.
- [castVote](https://etherscan.io/address/0x55b58937b25d8540fb1d35c9eff1a53edc18cd5c#code) votes by direct call.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of the Governor 0x55b58937b25d8540fb1d35c9eff1a53edc18cd5c. _validateVoteSig (GovernorUpgradeable.sol lines 595-604) runs SignatureChecker.isValidSignatureNow — ECDSA.tryRecover first against the named voter, ERC-1271 only when the voter already has code. castVote (line 397) votes by direct call. A voter whose account takes real code loses the signed path and keeps the direct one; nothing is locked.

### Checks

- Header facts: this address alone, at block 26,590,000; it holds nothing.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
