---
id: tokenholdergovernor-d101f2b2-signed-shortcut-lost
format: 2
title: Threshold DAO vote by signature stops for voters whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed vote is lost for such a voter; the voter can still vote with a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd101f2b25bcbf992bdf55db67c104fe7646f5447'
  name: TokenholderGovernor
  project: threshold-network
  code: verified
  code_url: https://etherscan.io/address/0xd101f2b25bcbf992bdf55db67c104fe7646f5447#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Vote with castVote from the account itself, not castVoteBySig, before moving the account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd101f2b25bcbf992bdf55db67c104fe7646f5447'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 332
  has: address voter = ECDSA.recover(
  says: castVoteBySig recovers the voter from the signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: bysig
  source: '0xd101f2b25bcbf992bdf55db67c104fe7646f5447'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 338
  has: return _castVote(proposalId, voter, support, "");
  says: the vote is cast as the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xd101f2b25bcbf992bdf55db67c104fe7646f5447'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 305
  - 307
  has: address voter = _msgSender();
  says: castVote votes as the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: votes
  source: '0xd101f2b25bcbf992bdf55db67c104fe7646f5447'
  file: contracts/governance/TokenholderGovernorVotes.sol
  lines:
  - 52
  - 54
  has: return liquidVotes + stakedVotes;
  says: a vote weighs the voter's own liquid and staked T votes
  for:
  - whose
- id: team
  source: '0xd101f2b25bcbf992bdf55db67c104fe7646f5447'
  file: contracts/governance/BaseTokenholderGovernor.sol
  line: 34
  has: Threshold's Tokenholder DAO
  says: the source names Threshold's Tokenholder DAO
  for:
  - project
  - what
- id: sel
  selector: '0xd101f2b25bcbf992bdf55db67c104fe7646f5447'
  fn: castVoteBySig(uint256,uint8,uint8,bytes32,bytes32)
  says: the deployed code has castVoteBySig
  for:
  - evidence-1
- id: no1271
  bytecode: '0xd101f2b25bcbf992bdf55db67c104fe7646f5447'
  has: 631626ba7e
  absent: true
  says: the code never pushes the ERC-1271 isValidSignature selector
  for:
  - what
- id: proposer
  call: '0x87f005317692d05baa4193ab0c961c69e175f45f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0xd101f2b25bcbf992bdf55db67c104fe7646f5447'
  is: 'true'
  says: the DAO timelock gives this governor its proposer role at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d101f2b2, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Threshold''s TokenholderGovernor: castVoteBySig counts a vote for whatever ECDSA recovers, with
    no ERC-1271 path; castVote and castVoteWithReason vote directly, and the DAO timelock still grants it the proposer
    role. A migration notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-19). whose users backed. Refuter
    agreed.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "d0e02e7750c71b9fbf31f349f49a5070fb1adc2153b4e66e8b60c9170d8a5ad2"
related: []
---

## What happens

Threshold's Tokenholder DAO governor counts a signed vote for whatever address ECDSA recovery returns. A voter whose account takes real code can no longer vote by signature; an EIP-7702 delegation still recovers. The voter can still call castVote itself.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xd101f2b25bcbf992bdf55db67c104fe7646f5447#code) recovers the signer with ECDSA and casts the vote as that address.
- [castVote](https://etherscan.io/address/0xd101f2b25bcbf992bdf55db67c104fe7646f5447#code) casts the vote as the caller, with no signature.

## Reviewer notes

### Mechanism

castVoteBySig (Governor.sol, lines 325-339) recovers the voter with ECDSA.recover over the EIP-712 ballot hash and calls _castVote for that address; castVote (lines 305-308) calls _castVote for _msgSender(). _castVote (BaseTokenholderGovernor, then GovernorPreventLateQuorum, then Governor) requires an Active proposal and counts getVotes(account), which adds the account's liquid T votes and its staked votes (TokenholderGovernorVotes lines 52-54). The governor holds the timelock's proposer role at the block, so it is the DAO's live governor.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with real code: the runtime code has no push of the isValidSignature selector 0x1626ba7e, and castVoteBySig calls ECDSA.recover only.
- Ruled out: a fault that breaks with nobody migrating: the recovery goes through the ECDSA library, which forwards all gas to the precompile; no fixed gas amount.
- Ruled out: the delegateBySig and permit of the T token (0xcdf7028ceab81fa0c6971208e83fa7872994bee5) are another contract and not part of this card.
- Ruled out: which proposals are active at the block: proposal ids are hashes known only from logs, so the card states no proposal state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
