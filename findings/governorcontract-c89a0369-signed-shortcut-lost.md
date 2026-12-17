---
id: governorcontract-c89a0369-signed-shortcut-lost
format: 2
title: GovernorContract voters whose accounts take real code lose the signed vote
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing locks: a voter loses only the signed vote, by moving to real code; the direct vote stays
  open.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc89a0369d948df88bd82586b421997560b814a75'
  name: GovernorContract
  code: verified
  code_url: https://etherscan.io/address/0xc89a0369d948df88bd82586b421997560b814a75#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell voters who move their accounts to real code to vote by calling castVote or castVoteWithReason directly.
evidence_level: source
checks:
- id: bysig
  source: '0xc89a0369d948df88bd82586b421997560b814a75'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 446
  - 460
  has: address voter = ECDSA.recover(
  says: castVoteBySig takes the voter from ECDSA.recover of the signed ballot and counts that voter's vote
  for:
  - evidence-1
  - justification
  - what
- id: bysig2
  source: '0xc89a0369d948df88bd82586b421997560b814a75'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 465
  - 474
  has: address voter = ECDSA.recover(
  says: castVoteWithReasonAndParamsBySig also takes the voter from ECDSA.recover
  for:
  - notes
- id: direct
  source: '0xc89a0369d948df88bd82586b421997560b814a75'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 413
  - 416
  has: address voter = _msgSender();
  says: castVote counts the caller's own vote
  for:
  - action
  - evidence-1
  - justification
  - what
- id: reason
  source: '0xc89a0369d948df88bd82586b421997560b814a75'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 421
  - 428
  has: return _castVote(proposalId, voter, support, reason);
  says: castVoteWithReason counts the caller's own vote with a reason
  for:
  - action
  - justification
- id: active
  source: '0xc89a0369d948df88bd82586b421997560b814a75'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 523
  has: require(state(proposalId) == ProposalState.Active
  says: both vote paths need an active proposal
  for:
  - notes
- id: zero
  source: '0xc89a0369d948df88bd82586b421997560b814a75'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 156
  - 160
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is an invalid signature
  for:
  - what
- id: throw
  source: '0xc89a0369d948df88bd82586b421997560b814a75'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover turns an invalid signature into a revert
  for:
  - what
- id: weight
  source: '0xc89a0369d948df88bd82586b421997560b814a75'
  file: '@openzeppelin/contracts/governance/extensions/GovernorVotes.sol'
  line: 29
  has: return token.getPastVotes(account, blockNumber);
  says: a vote's weight is the voter's past votes in the token
  for:
  - what
- id: token
  call: '0xc89a0369d948df88bd82586b421997560b814a75'
  fn: token()(address)
  args: []
  is: '0xAE3b0fB22cffD8929a3A0Bab446F596ea78849BB'
  says: the governor's voting token
  for:
  - evidence-2
  - what
- id: supply
  call: '0xae3b0fb22cffd8929a3a0bab446f596ea78849bb'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: the voting token has no supply at the block
  for:
  - evidence-2
  - what
- id: period
  call: '0xc89a0369d948df88bd82586b421997560b814a75'
  fn: votingPeriod()(uint256)
  args: []
  is: '5'
  says: a proposal is open for five blocks
  for:
  - notes
- id: mint
  call: '0xae3b0fb22cffd8929a3a0bab446f596ea78849bb'
  fn: mint(address,uint256)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Restricted to admins
  says: the token's mint is gated to admins, so supply can still be created by them
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-c89a0369, the row's refuter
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
  claims: "aab2ecc4c25fbf492614e0d9119fa1719bececad0714949e3e8cceefc208776d"
related: []
---

## What happens

This governor counts a vote cast directly (castVote) or by an ECDSA signature anyone relays (castVoteBySig). A voter whose account takes real code loses the signed vote and keeps the direct one; an EIP-7702 delegation keeps both. Its voting token has no supply today, so no vote carries weight.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xc89a0369d948df88bd82586b421997560b814a75#code) takes the voter from ECDSA.recover; castVote takes msg.sender.
- [The voting token](https://etherscan.io/address/0xae3b0fb22cffd8929a3a0bab446f596ea78849bb) reports a total supply of zero.

## Reviewer notes

### Mechanism

castVoteBySig (Governor.sol lines 446-460) and castVoteWithReasonAndParamsBySig (lines 465-492) recover the voter from an EIP-712 ballot with OpenZeppelin 4.x ECDSA.recover, which asks no contract, and count that voter through _castVote. If ecrecover returns nothing, tryRecover gives address(0) and recover reverts with 'ECDSA: invalid signature' (ECDSA.sol lines 156-160, 26-27). castVote (413-416), castVoteWithReason (421-428) and castVoteWithReasonAndParams (433-441) count msg.sender through the same _castVote. Guards on both paths: the proposal must be Active (line 523) and the account must not have voted (GovernorCountingSimple line 94); no pause or role check. Weight is token.getPastVotes (GovernorVotes line 29). At the block the token (token()) reports totalSupply 0, votingPeriod is 5 blocks and proposalThreshold 0. The token has a mint function that reverts 'Restricted to admins' for an outside caller, the timelock and this governor; who its admins are was not read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: both signed functions use ECDSA.recover only (lines 453, 474).
- Ruled out: a lost act: castVote, castVoteWithReason and castVoteWithReasonAndParams count the caller's vote with the same weight.
- Ruled out: path closed for good: the token supply is zero today, but the token's mint is admin-gated and its admins were not enumerated, so voting weight could be minted again.
- Ruled out: breaks by itself: the dossier lists no replays and no transactions in the last 90 days; nothing here gives the precompile a fixed gas amount (OpenZeppelin ecrecover forwards all gas).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
