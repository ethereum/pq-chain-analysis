---
id: governoralpha-6cd5c9c3-signed-shortcut-lost
format: 2
title: Governor vote by signature stops for voters whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed vote is lost for such a voter; the direct vote still works. No proposal exists yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6cd5c9c34f01f89f5693d5ea2fc72f89d516ff1f'
  name: GovernorAlpha
  code: verified
  code_url: https://etherscan.io/address/0x6cd5c9c34f01f89f5693d5ea2fc72f89d516ff1f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Vote with castVote from the account itself, not castVoteBySig, before moving it to real code.
evidence_level: source
checks:
- id: name
  source: '0x6cd5c9c34f01f89f5693d5ea2fc72f89d516ff1f'
  file: GovernorAlpha.sol
  line: 182
  has: string public constant name = "TEA Governor Alpha";
  says: the contract is named TEA Governor Alpha
  for:
  - what
- id: ecr
  source: '0x6cd5c9c34f01f89f5693d5ea2fc72f89d516ff1f'
  file: GovernorAlpha.sol
  line: 534
  has: address signatory = ecrecover(digest, v, r, s);
  says: the signed vote recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: bysig
  source: '0x6cd5c9c34f01f89f5693d5ea2fc72f89d516ff1f'
  file: GovernorAlpha.sol
  line: 536
  has: return _castVote(signatory, proposalId, support);
  says: the vote is cast as the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x6cd5c9c34f01f89f5693d5ea2fc72f89d516ff1f'
  file: GovernorAlpha.sol
  line: 497
  has: return _castVote(msg.sender, proposalId, support);
  says: castVote votes as the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: votes
  source: '0x6cd5c9c34f01f89f5693d5ea2fc72f89d516ff1f'
  file: GovernorAlpha.sol
  line: 550
  has: uint256 votes = tea.getPriorVotes(voter, proposal.startBlock);
  says: the voter's own token votes are counted
  for:
  - whose
- id: active
  source: '0x6cd5c9c34f01f89f5693d5ea2fc72f89d516ff1f'
  file: GovernorAlpha.sol
  line: 546
  has: require(state(proposalId) == ProposalState.Active,
  says: a vote needs an Active proposal
  for:
  - notes
- id: prop
  source: '0x6cd5c9c34f01f89f5693d5ea2fc72f89d516ff1f'
  file: GovernorAlpha.sol
  line: 322
  has: require(tea.getPriorVotes(msg.sender, sub256(block.number, 1)) > proposalThreshold(),
  says: propose needs token votes above a threshold, not an owner
  for:
  - what
- id: no-1271
  bytecode: '0x6cd5c9c34f01f89f5693d5ea2fc72f89d516ff1f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x6cd5c9c34f01f89f5693d5ea2fc72f89d516ff1f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: bysig-fn
  selector: '0x6cd5c9c34f01f89f5693d5ea2fc72f89d516ff1f'
  fn: castVoteBySig(uint256,bool,uint8,bytes32,bytes32)
  says: the code at the address has castVoteBySig
  for:
  - notes
- id: direct-fn
  selector: '0x6cd5c9c34f01f89f5693d5ea2fc72f89d516ff1f'
  fn: castVote(uint256,bool)
  says: the code at the address has castVote
  for:
  - notes
- id: threshold
  call: '0x6cd5c9c34f01f89f5693d5ea2fc72f89d516ff1f'
  fn: proposalThreshold()(uint256)
  is: '108518906079081810071946933923201'
  says: the token answers initSupply, so the proposal threshold is set and propose can run
  for:
  - what
- id: count
  call: '0x6cd5c9c34f01f89f5693d5ea2fc72f89d516ff1f'
  fn: proposalCount()(uint256)
  is: '0'
  says: no proposal has been made at the block
  for:
  - justification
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
- who: r-6cd5c9c3, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: TEA Governor Alpha counts a castVoteBySig ballot by
    plain ecrecover, with no ERC-1271 path, while castVote stays open. Dormant: no proposal yet, and anyone with
    enough TEA votes can open one. The old note described another governor. Refuter agreed after a live redo of
    the uncached reads; Card check ran on the final text.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig votes as the ecrecover result (GovernorAlpha.sol:534-536), castVote as msg.sender (:497); no 1271 selector; proposalCount 0 and propose needs only votes (:322)"
  claims: "cdf1e31bfe177faa1af3ffe1fe8e8e6157b9f9fd50783c3dbffae14c0bd0fc6c"
related: []
---

## What happens

TEA Governor Alpha counts a signed vote for whoever ecrecover returns. A voter whose account takes real code can no longer vote by signature; an EIP-7702 delegation still recovers. The voter can still call castVote itself. No proposal exists yet; a holder above the vote threshold can open one.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x6cd5c9c34f01f89f5693d5ea2fc72f89d516ff1f#code) recovers the signer with ecrecover and votes as that address.
- [castVote](https://etherscan.io/address/0x6cd5c9c34f01f89f5693d5ea2fc72f89d516ff1f#code) votes as the caller.

## Reviewer notes

### Mechanism

castVoteBySig (lines 500-537) builds an EIP-712 digest over the name, chain id and this address, recovers the signer with ecrecover (line 534), requires a non-zero result (line 535) and calls _castVote as that address (line 536). _castVote (lines 539-563) requires an Active proposal (line 546) and no earlier vote by that voter (line 549), and counts the voter's own TEA votes at the proposal's start block (line 550). castVote (line 497) runs the same _castVote for msg.sender. propose (line 322) needs the caller's TEA votes above proposalThreshold, which reads tea.initSupply(); no owner gates it, so the governor can be restarted by any holder above the threshold. The source has no isValidSignature call and no delegatecall: the address is not a proxy. At the block proposalCount is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: the source has no isValidSignature, and the code holds neither ERC-1271 selector (checks no-1271, no-1271-legacy).
- Ruled out: a proxy: the verified source has no delegatecall and no fallback; the code read at the block runs castVote and castVoteBySig itself (checks bysig-fn, direct-fn).
- Ruled out: a closed path: propose is gated only by TEA votes above a threshold (check prop), not by an owner or guardian, and the threshold reads (check threshold); with no proposal yet the governor is unused, not closed.
- Ruled out: the row's old note names a Nouns template (proposals by signatures, SignatureChecker): this code is a Compound GovernorAlpha modified for TEA, with no proposal by signature and no SignatureChecker; its only signed path is castVoteBySig.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
