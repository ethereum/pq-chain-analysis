---
id: wowdgovernor-b0bda0bd-signed-shortcut-lost
format: 2
title: Signed votes stop counting for WOWD voters whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed ballots stop, and only for voters who move to real code; a direct vote still counts.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0bda0bd3edc66dd88c977ce1c915bef9f7ea765'
  name: WOWDGovernor
  code: verified
  code_url: https://etherscan.io/address/0xb0bda0bd3edc66dd88c977ce1c915bef9f7ea765#code
  copies: 1
  upgradeable: 'no'
  admin: '0x09f68f771272640f0d16cdfb84a821215054d49e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell voters whose accounts take real code to vote with castVote; their ECDSA-signed ballots stop counting.
evidence_level: source
checks:
- id: votesig
  source: '0xb0bda0bd3edc66dd88c977ce1c915bef9f7ea765'
  file: WOWDCFO.sol
  line: 1368
  has: address voter = ECDSA.recover(
  says: castVoteBySig takes the voter from an ECDSA recovery of the ballot
  for:
  - action
  - evidence-1
  - justification
  - what
- id: votedirect
  source: '0xb0bda0bd3edc66dd88c977ce1c915bef9f7ea765'
  file: WOWDCFO.sol
  lines:
  - 1336
  - 1343
  has: address voter = _msgSender();
  says: castVote counts the caller's own vote with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: count
  source: '0xb0bda0bd3edc66dd88c977ce1c915bef9f7ea765'
  file: WOWDCFO.sol
  line: 1627
  has: uint256[] memory tokens = token.walletOfOwner(account);
  says: a vote weighs the voter's NFTs of the token
  for:
  - what
- id: token-const
  source: '0xb0bda0bd3edc66dd88c977ce1c915bef9f7ea765'
  file: WOWDCFO.sol
  lines:
  - 1007
  - 1008
  has: IWorldOfWhiteDudes(0xD00D1e06a2680E02919f4F5c5EC5dC45d67bB0b5)
  says: the voting token is fixed at 0xD00D1e06…b0b5
  for:
  - what
- id: token-name
  call: '0xd00d1e06a2680e02919f4f5c5ec5dc45d67bb0b5'
  fn: name()(string)
  is: World Of White Dudes
  says: the voting token is named World Of White Dudes
  for:
  - what
- id: total
  call: '0xb0bda0bd3edc66dd88c977ce1c915bef9f7ea765'
  fn: totalProposals()(uint256)
  is: '1'
  says: one proposal was ever created
  for:
  - what
- id: index0
  call: '0xb0bda0bd3edc66dd88c977ce1c915bef9f7ea765'
  fn: proposalIndexes(uint256)(uint256)
  args:
  - '0'
  is: '100040270547741451756382011991864912026944198194322177227215434275559006366534'
  says: the id of that proposal
  for:
  - what
- id: defeated
  call: '0xb0bda0bd3edc66dd88c977ce1c915bef9f7ea765'
  fn: state(uint256)(uint8)
  args:
  - '100040270547741451756382011991864912026944198194322177227215434275559006366534'
  is: '3'
  says: that proposal is Defeated at the block
  for:
  - what
- id: closed-now
  call: '0xb0bda0bd3edc66dd88c977ce1c915bef9f7ea765'
  fn: castVote(uint256,uint8)(uint256)
  args:
  - '100040270547741451756382011991864912026944198194322177227215434275559006366534'
  - '1'
  reverts_with: 'Governor: vote not currently active'
  says: no vote can be cast on it at the block
  for:
  - notes
- id: propose-anyone
  call: '0xb0bda0bd3edc66dd88c977ce1c915bef9f7ea765'
  fn: proposeShout(string,string)(uint256)
  args:
  - t
  - review-test
  from: '0x000000000000000000000000000000000000dEaD'
  is: '34591868280043031103078758275507505395838237456100582486009009293529831929581'
  says: an arbitrary address can open a new proposal at the block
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
- who: r-b0bda0bd, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "04785ff3b14937ca06b556d6a5e816af557ff4f2fec4b599a4f2fd8471e6e9b0"
related: []
---

## What happens

This governor counts votes of World Of White Dudes NFT holders cast directly or by an ECDSA-signed ballot. A voter whose account takes real code loses the signed ballot and still votes directly; an EIP-7702 delegation keeps working. Its one proposal is defeated; anyone can open a new one.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xb0bda0bd3edc66dd88c977ce1c915bef9f7ea765#code) takes the voter from ECDSA.recover; castVote takes the caller as the voter.

## Reviewer notes

### Mechanism

castVoteBySig (lines 1361-1377) recovers the voter from an EIP-712 Ballot(proposalId, support) hash with ECDSA.recover, which calls ecrecover with all gas and reverts on a zero result, and passes it to _castVote. castVote (lines 1336-1344) passes msg.sender instead. _castVote requires the proposal to be Active, then _countVote marks every NFT of the voter (token.walletOfOwner) not yet counted and requires at least one. Under EIP-8151 a voter whose account has real code recovers nothing, so its signed ballot reverts; the same voter still calls castVote. The governor has no owner-only voting path; owner() only holds Ownable functions, none used in voting.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: castVoteBySig has none (lines 1361-1377) and the source has no isValidSignature.
- Ruled out: the vote being open now: the only proposal is Defeated at the block and castVote on it reverts 'Governor: vote not currently active'; proposeShout from an arbitrary address succeeds, so the signed path can be reopened by anyone.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover with all remaining gas, so nothing breaks with nobody migrating.
- Ruled out: funds held: 0 ETH at the block and 0 WOWD NFTs; what it holds is not settled for other tokens, so the card makes no claim about holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
