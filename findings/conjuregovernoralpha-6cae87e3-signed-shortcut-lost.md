---
id: conjuregovernoralpha-6cae87e3-signed-shortcut-lost
format: 2
title: Governor vote by signature stops for voters whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed vote is lost for such a voter; the direct vote still works. No proposal is open at
  the block.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6cae87e30445665ca5125d574aa02db4aa9edb96'
  name: ConjureGovernorAlpha
  code: verified
  code_url: https://etherscan.io/address/0x6cae87e30445665ca5125d574aa02db4aa9edb96#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Vote with castVote from the account itself, not castVoteBySig, before moving it to real code.
evidence_level: source
checks:
- id: name
  call: '0x6cae87e30445665ca5125d574aa02db4aa9edb96'
  fn: name()(string)
  is: Conjure Governor Alpha
  says: the contract is named Conjure Governor Alpha
  for:
  - what
- id: ecr
  source: '0x6cae87e30445665ca5125d574aa02db4aa9edb96'
  file: ConjureGovernorAlpha.sol
  line: 519
  has: address signatory = ecrecover(digest, v, r, s);
  says: the signed vote recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: bysig
  source: '0x6cae87e30445665ca5125d574aa02db4aa9edb96'
  file: ConjureGovernorAlpha.sol
  line: 524
  has: return _castVote(signatory, proposalId, support);
  says: the vote is cast as the recovered address
  for:
  - evidence-1
- id: direct
  source: '0x6cae87e30445665ca5125d574aa02db4aa9edb96'
  file: ConjureGovernorAlpha.sol
  line: 495
  has: return _castVote(msg.sender, proposalId, support);
  says: castVote votes as the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: votes
  source: '0x6cae87e30445665ca5125d574aa02db4aa9edb96'
  file: ConjureGovernorAlpha.sol
  line: 542
  has: uint96 votes = cnj.getPriorVotes(voter, proposal.startBlock);
  says: the voter's own token votes are counted
  for:
  - whose
- id: active
  source: '0x6cae87e30445665ca5125d574aa02db4aa9edb96'
  file: ConjureGovernorAlpha.sol
  line: 533
  has: state(proposalId) == ProposalState.Active,
  says: a vote needs an Active proposal
  for:
  - notes
- id: prop
  source: '0x6cae87e30445665ca5125d574aa02db4aa9edb96'
  file: ConjureGovernorAlpha.sol
  line: 290
  has: cnj.getPriorVotes(msg.sender, sub256(block.number, 1)) >
  says: propose needs votes above a threshold, not an owner
  for:
  - notes
- id: count
  call: '0x6cae87e30445665ca5125d574aa02db4aa9edb96'
  fn: proposalCount()(uint256)
  is: '3'
  says: three proposals exist
  for:
  - what
- id: s1
  call: '0x6cae87e30445665ca5125d574aa02db4aa9edb96'
  fn: state(uint256)(uint8)
  args:
  - '1'
  is: '3'
  says: proposal 1 is Defeated
  for:
  - justification
  - what
- id: s2
  call: '0x6cae87e30445665ca5125d574aa02db4aa9edb96'
  fn: state(uint256)(uint8)
  args:
  - '2'
  is: '6'
  says: proposal 2 is Expired
  for:
  - justification
  - what
- id: s3
  call: '0x6cae87e30445665ca5125d574aa02db4aa9edb96'
  fn: state(uint256)(uint8)
  args:
  - '3'
  is: '7'
  says: proposal 3 is Executed
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6cae87e3, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): the signed vote recovers with ecrecover only while
    the direct castVote works; dormant as read (the three proposals read are defeated, expired and executed, and
    propose has no gate).'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover at line 519 casts the vote as the signer (524); castVote (495) is the direct path; states 3/6/7 are Defeated/Expired/Executed per the enum; no guardian, pause or isValidSignature exists."
  claims: "d6714bad2a8df8fd783499aa9413d01c7183a3415a1136955a08b7d6ce5f6268"
related: []
---

## What happens

The governor counts a signed vote for whoever ecrecover returns. A voter whose account takes real code can no longer vote by signature; an EIP-7702 delegation still recovers. The voter can still call castVote itself. All three proposals are closed at the block.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x6cae87e30445665ca5125d574aa02db4aa9edb96#code) recovers the signer with ecrecover and votes as that address.
- [castVote](https://etherscan.io/address/0x6cae87e30445665ca5125d574aa02db4aa9edb96#code) votes as the caller.

## Reviewer notes

### Mechanism

ecr and bysig show the signed vote is cast as the ecrecover result; direct shows the caller path; votes shows the weight is read for the voter. s1-s3 and count show the proposals' states at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The governor is dormant at the block, not closed: propose is open to any holder above its threshold (check prop).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
