---
id: spacebiodao-76e252bf-signed-shortcut-lost
format: 2
title: 'SpaceBioDAO governor: signed votes stop for voters whose accounts take real code'
status: confirmed
severity: INFORMATIONAL
justification: Only signed votes of voters who move to real code stop; castVote still counts their votes directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x76e252bfe784d4cb1f063d2caef37f3778ef9203'
  name: SpaceBioDAO
  code: verified
  code_url: https://etherscan.io/address/0x76e252bfe784d4cb1f063d2caef37f3778ef9203#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell DSCI voters to vote with castVote, not by signature, once their accounts take real code.
evidence_level: source
checks:
- id: name
  call: '0x76e252bfe784d4cb1f063d2caef37f3778ef9203'
  fn: name()(string)
  is: SpaceBioDAO
  says: the governor's name is SpaceBioDAO
  for:
  - what
- id: token
  call: '0x76e252bfe784d4cb1f063d2caef37f3778ef9203'
  fn: token()(address)
  is: '0x31Ec3CFFBF1B551ac2B9b08743BB018Ae8c460b5'
  says: votes are counted in the token at 0x31ec...60b5
  for:
  - what
- id: tok-sym
  call: '0x31ec3cffbf1b551ac2b9b08743bb018ae8c460b5'
  fn: symbol()(string)
  is: DSCI
  says: the voting token's symbol is DSCI
  for:
  - action
  - what
- id: tok-supply
  call: '0x31ec3cffbf1b551ac2b9b08743bb018ae8c460b5'
  fn: getPastTotalSupply(uint256)(uint256)
  args:
  - '26438000'
  is: '100000000000000000000000000'
  says: the token keeps vote checkpoints, with a supply of 1e26 units
  for:
  - notes
- id: votes-src
  source: '0x76e252bfe784d4cb1f063d2caef37f3778ef9203'
  file: SpaceBioDAO.sol
  line: 5029
  has: return token.getPastVotes(account, blockNumber);
  says: the governor reads a voter's weight from the token's getPastVotes
  for:
  - what
- id: sig-src
  source: '0x76e252bfe784d4cb1f063d2caef37f3778ef9203'
  file: SpaceBioDAO.sol
  lines:
  - 4679
  - 4693
  has: address voter = ECDSA.recover(
  says: castVoteBySig recovers the voter with ECDSA from the ballot digest and casts that address's vote
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig2-src
  source: '0x76e252bfe784d4cb1f063d2caef37f3778ef9203'
  file: SpaceBioDAO.sol
  lines:
  - 4698
  - 4724
  has: address voter = ECDSA.recover(
  says: castVoteWithReasonAndParamsBySig does the same for the extended ballot
  for:
  - what
- id: direct-src
  source: '0x76e252bfe784d4cb1f063d2caef37f3778ef9203'
  file: SpaceBioDAO.sol
  lines:
  - 4646
  - 4649
  has: address voter = _msgSender();
  says: castVote casts the caller's vote with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-src
  source: '0x76e252bfe784d4cb1f063d2caef37f3778ef9203'
  file: SpaceBioDAO.sol
  lines:
  - 2935
  - 2937
  has: if (signer == address(0)) {
  says: a zero ecrecover result is an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: throw-src
  source: '0x76e252bfe784d4cb1f063d2caef37f3778ef9203'
  file: SpaceBioDAO.sol
  line: 2810
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts on an invalid signature
  for:
  - evidence-1
  - what
- id: sig-zero
  call: '0x76e252bfe784d4cb1f063d2caef37f3778ef9203'
  data: '0x3bccf4fd00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ECDSA: invalid signature'
  says: a signed vote whose signature recovers zero reverts
  for:
  - evidence-1
  - justification
  - what
- id: direct-call
  call: '0x76e252bfe784d4cb1f063d2caef37f3778ef9203'
  fn: castVote(uint256,uint8)(uint256)
  args:
  - '1'
  - '1'
  reverts_with: 'Governor: unknown proposal id'
  says: castVote takes no signature and reaches the proposal check
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x76e252bfe784d4cb1f063d2caef37f3778ef9203'
  has: 1626ba7e
  absent: true
  says: the governor's code holds no ERC-1271 selector
  for:
  - what
- id: no1271-legacy
  bytecode: '0x76e252bfe784d4cb1f063d2caef37f3778ef9203'
  has: 20c13b0b
  absent: true
  says: the governor's code holds no legacy ERC-1271 selector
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
- who: r-76e252bf, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: SpaceBioDAO OpenZeppelin Governor signed votes ECDSA-only, castVote open; voting
    live, threshold 0. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: spacebiodao-76e252bf-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "fa783dbea224fa23517babc8e8fd1eab7a519138d04f3fef41a5b1b3a39272c6"
related: []
---

## What happens

SpaceBioDAO is a governor that counts DSCI token votes, cast by ECDSA signature or by a direct castVote call. A voter whose account takes real code loses the signed vote and keeps castVote; an EIP-7702 delegation keeps working.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x76e252bfe784d4cb1f063d2caef37f3778ef9203#code) counts the vote of the address ECDSA recovers; a zero recovery reverts. castVote counts the caller's vote.

## Reviewer notes

### Mechanism

castVoteBySig and castVoteWithReasonAndParamsBySig (lines 4679-4724 of the flattened source) recover the voter from an EIP-712 ballot digest with OpenZeppelin ECDSA.recover, which calls ecrecover with all gas and reverts with 'ECDSA: invalid signature' on a zero result (lines 2935-2937, 2810). Under EIP-8151 ecrecover returns zero for a voter whose account has real code, so that voter's signed vote reverts. castVote, castVoteWithReason and castVoteWithReasonAndParams count the caller's own vote with no signature (lines 4646-4674). Both paths end in _castVote, whose only guard is that the proposal is Active (line 4756); it reads the voter's weight from the DSCI token's getPastVotes (lines 4758, 5029). There is no pause flag or role check on voting. The governor holds the timelock's proposer role; the timelock's executor role is open to anyone. The governor cannot be upgraded.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: neither ERC-1271 selector is in the governor's code, and the signed vote functions have no such branch (lines 4679-4724).
- Ruled out: a closed path: the token answers getPastVotes and getPastTotalSupply at the block (supply 1e26), so proposals and votes can count; proposalThreshold is 0.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas, and no party holds a signature that the governor checks later; a signed vote is cast once, by whoever submits it.
- Ruled out: value: the governor and its timelock hold 0 ETH and 0 DSCI at the block; other tokens of the timelock were not listed, so the card claims nothing about holdings and whose stays empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
