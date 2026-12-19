---
id: governoralpha-5a2b0183-signed-shortcut-lost
format: 2
title: Whiteswap voters with real code lose the signed vote, keep castVote
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing locks: the direct vote stays open to every voter.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5a2b018352a1bd9831de2cbe5e8f24333bccbb8b'
  name: GovernorAlpha
  project: whiteswap
  code: verified
  code_url: https://etherscan.io/address/0x5a2b018352a1bd9831de2cbe5e8f24333bccbb8b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x592da9d913484496b7dc59e9bd294b219469aa08'
value:
  usd: 36
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have voters who move their accounts to real code vote by calling castVote directly.
evidence_level: source
checks:
- id: name
  source: '0x5a2b018352a1bd9831de2cbe5e8f24333bccbb8b'
  file: Governor.sol
  line: 10
  has: Whiteswap Governor Alpha
  says: the governor's own name is Whiteswap Governor Alpha
  for:
  - project
- id: ecrecover
  source: '0x5a2b018352a1bd9831de2cbe5e8f24333bccbb8b'
  file: Governor.sol
  line: 275
  has: address signatory = ecrecover(digest, v, r, s);
  says: castVoteBySig recovers the voter with ecrecover alone
  for:
  - evidence-1
  - what
- id: bysig
  source: '0x5a2b018352a1bd9831de2cbe5e8f24333bccbb8b'
  file: Governor.sol
  line: 277
  has: return _castVote(signatory, proposalId, support);
  says: the recovered address casts the vote
  for:
  - what
- id: direct
  source: '0x5a2b018352a1bd9831de2cbe5e8f24333bccbb8b'
  file: Governor.sol
  lines:
  - 267
  - 268
  has: return _castVote(msg.sender, proposalId, support);
  says: castVote counts the caller's own vote
  for:
  - action
  - evidence-1
  - justification
  - what
- id: count
  call: '0x5a2b018352a1bd9831de2cbe5e8f24333bccbb8b'
  fn: proposalCount()(uint256)
  is: 3
  says: three proposals exist
  for:
  - what
- id: s1
  call: '0x5a2b018352a1bd9831de2cbe5e8f24333bccbb8b'
  fn: state(uint256)(uint8)
  args:
  - 1
  is: 3
  says: proposal 1 is in state 3
  for:
  - notes
- id: s2
  call: '0x5a2b018352a1bd9831de2cbe5e8f24333bccbb8b'
  fn: state(uint256)(uint8)
  args:
  - 2
  is: 3
  says: proposal 2 is in state 3
  for:
  - notes
- id: s3
  call: '0x5a2b018352a1bd9831de2cbe5e8f24333bccbb8b'
  fn: state(uint256)(uint8)
  args:
  - 3
  is: 3
  says: proposal 3 is in state 3
  for:
  - notes
- id: enum
  source: '0x5a2b018352a1bd9831de2cbe5e8f24333bccbb8b'
  file: Governor.sol
  lines:
  - 109
  - 118
  has: Defeated,
  says: state 3 is Defeated
  for:
  - notes
- id: p2
  call: '0x5a2b018352a1bd9831de2cbe5e8f24333bccbb8b'
  fn: proposals(uint256)(uint256,address,uint256,uint256,uint256,uint256,uint256,bool,bool)
  args:
  - 2
  is:
  - 2
  - '0x3a6155406D905B99a789AD173b59D7EC6e6602BE'
  - 1712931659
  - 19574986
  - 1712748983
  - 44666265578978582287060931
  - 0
  - false
  - true
  says: proposal 2 has an eta and executed=true
  for:
  - what
- id: p3
  call: '0x5a2b018352a1bd9831de2cbe5e8f24333bccbb8b'
  fn: proposals(uint256)(uint256,address,uint256,uint256,uint256,uint256,uint256,bool,bool)
  args:
  - 3
  is:
  - 3
  - '0x3a6155406D905B99a789AD173b59D7EC6e6602BE'
  - 1717163003
  - 19924081
  - 1716969479
  - 40125292983350780500000000
  - 0
  - false
  - true
  says: proposal 3 has an eta and executed=true
  for:
  - what
- id: quorum
  call: '0x5a2b018352a1bd9831de2cbe5e8f24333bccbb8b'
  fn: quorumPercent()(uint256)
  is: 90000000000000000000
  says: quorum is 90% of supply
  for:
  - what
- id: threshold
  call: '0x5a2b018352a1bd9831de2cbe5e8f24333bccbb8b'
  fn: thresholdPercent()(uint256)
  is: 90000000000000000000
  says: the proposal threshold is 90% of supply
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5a2b0183, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: proposals 2 and 3 were executed (executed=true, eta set); they read Defeated only because
    quorumPercent is now 90%. Say instead: voting is dormant (quorum and proposal threshold are 90% of supply, so
    nobody can propose; no proposal is open; two earlier proposals ran), the admin EOA can reopen it by resetting
    both. (the card was edited after this answer)'
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Whiteswap GovernorAlpha: a vote counts from the voter''s own castVote or from a relayed ECDSA
    castVoteBySig (no ERC-1271); a voter with real code loses only the signed path, so PQ-19, re-rated from the
    old LOW to INFORMATIONAL. The refuter objected that ''all three proposals are defeated'' is false (proposals
    2 and 3 ran in 2024; quorum and the proposal threshold were raised to 90% of supply, so nobody can propose,
    but the admin, a live EOA, can reopen voting): the reader replaced it with ''voting is dormant'', with the refuter''s
    checks. whose stays empty.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig takes the voter from ecrecover (Governor.sol:275-277) while castVote counts msg.sender (267-268); no ERC-1271; admin has no code and sets quorum/threshold percent."
  claims: "8dd02d818e01b2e56aa16e1670d61c512f6fb8d315adddb1bb2b08503dd0c06f"
related: []
---

## What happens

Whiteswap's governor counts a vote from the voter's own call or a relayed ECDSA signature. A voter whose account takes real code loses the signed vote and keeps castVote; a 7702 delegation keeps both. Voting is dormant: quorum and the proposal threshold are 90% of supply; the admin can reopen it.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x5a2b018352a1bd9831de2cbe5e8f24333bccbb8b#code) takes the voter from ecrecover; castVote takes msg.sender.

## Reviewer notes

### Mechanism

castVoteBySig (Governor.sol lines 271-278) recovers the voter from an EIP-712 ballot with ecrecover and calls _castVote for the recovered address; castVote (lines 267-269) calls _castVote for msg.sender. Both count the voter's WSD votes at the proposal's start block. Under EIP-8151 an account with real code recovers to nothing, so only the direct call counts for it. At the block a proposal needs more than 90% of the WSD supply in its proposer's votes and a quorum of 90% of the supply; the admin, an account with no code, can change both percentages and the admin itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: castVoteBySig uses ecrecover only (lines 275-277).
- Ruled out: a signed path to anything else: the contract recovers a signature in one place only.
- Ruled out: a key shared with other acts: castVoteBySig compares no stored key; the voter is whoever signed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
