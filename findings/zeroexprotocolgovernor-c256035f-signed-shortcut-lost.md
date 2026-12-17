---
id: zeroexprotocolgovernor-c256035f-signed-shortcut-lost
format: 2
title: Voters whose accounts take real code lose the signed vote; castVote stays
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
  address: '0xc256035fe8533f9ce362012a6ae0aefed4df30f4'
  name: ZeroExProtocolGovernor
  code: verified
  code_url: https://etherscan.io/address/0xc256035fe8533f9ce362012a6ae0aefed4df30f4#code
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
  source: '0xc256035fe8533f9ce362012a6ae0aefed4df30f4'
  file: lib/openzeppelin-contracts/contracts/governance/Governor.sol
  lines:
  - 453
  - 459
  has: address voter = ECDSA.recover(
  says: castVoteBySig takes the voter from ECDSA.recover of the signed ballot and counts that voter's vote
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xc256035fe8533f9ce362012a6ae0aefed4df30f4'
  file: lib/openzeppelin-contracts/contracts/governance/Governor.sol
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
  source: '0xc256035fe8533f9ce362012a6ae0aefed4df30f4'
  file: lib/openzeppelin-contracts/contracts/governance/Governor.sol
  lines:
  - 421
  - 428
  has: return _castVote(proposalId, voter, support, reason);
  says: castVoteWithReason counts the caller's own vote with a reason
  for:
  - action
  - justification
- id: zero
  source: '0xc256035fe8533f9ce362012a6ae0aefed4df30f4'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 151
  - 155
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is an invalid signature, which recover turns into a revert
  for:
  - what
- id: name
  call: '0xc256035fe8533f9ce362012a6ae0aefed4df30f4'
  fn: name()(string)
  args: []
  is: ZeroExProtocolGovernor
  says: the governor names itself ZeroExProtocolGovernor on chain
  for:
  - what
- id: proposer
  call: '0xb6a1f58c5df9f13312639cddda0d128bf28cdd87'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0xc256035fe8533f9ce362012a6ae0aefed4df30f4'
  is: true
  says: the governor holds PROPOSER_ROLE on its timelock at the block
  for:
  - notes
- id: timelock
  call: '0xc256035fe8533f9ce362012a6ae0aefed4df30f4'
  fn: timelock()(address)
  args: []
  is: '0xb6a1f58c5df9f13312639cddda0d128bf28cdd87'
  says: the governor's timelock
  for:
  - notes
- id: active
  source: '0xc256035fe8533f9ce362012a6ae0aefed4df30f4'
  file: lib/openzeppelin-contracts/contracts/governance/Governor.sol
  line: 523
  has: require(state(proposalId) == ProposalState.Active
  says: both vote paths require the proposal to be Active
  for:
  - notes
- id: sig2-src
  source: '0xc256035fe8533f9ce362012a6ae0aefed4df30f4'
  file: lib/openzeppelin-contracts/contracts/governance/Governor.sol
  lines:
  - 465
  - 476
  has: address voter = ECDSA.recover(
  says: castVoteWithReasonAndParamsBySig also takes the voter from ECDSA.recover
  for:
  - what
- id: sig2
  selector: '0xc256035fe8533f9ce362012a6ae0aefed4df30f4'
  fn: castVoteWithReasonAndParamsBySig(uint256,uint8,string,bytes,uint8,bytes32,bytes32)
  says: a second signed vote function is in the runtime code
  for:
  - what
- id: votes-token
  call: '0xc256035fe8533f9ce362012a6ae0aefed4df30f4'
  fn: token()(address)
  args: []
  is: '0x9c766e51b46cbc1fa4f8b6718ed4a60ac9d591fb'
  says: the governor reads votes from ZeroExVotes
  for:
  - what
- id: supply
  call: '0xfcfaf7834f134f5146dbb3274bab9bed4bafa917'
  fn: totalSupply()(uint256)
  args: []
  is: '1061789144651315555064'
  says: Wrapped ZRX, the voting token, has about 1,062 tokens in all
  for:
  - what
- id: past-supply
  call: '0x9c766e51b46cbc1fa4f8b6718ed4a60ac9d591fb'
  fn: getPastTotalSupply(uint256)(uint256)
  args:
  - 26438998
  is: '1061789144651315555064'
  says: the total voting power is about 1,062 votes
  for:
  - what
- id: threshold
  call: '0xc256035fe8533f9ce362012a6ae0aefed4df30f4'
  fn: proposalThreshold()(uint256)
  args: []
  is: '1000000000000000000000000'
  says: proposing needs 1,000,000 votes
  for:
  - what
- id: quorum-src
  source: '0xc256035fe8533f9ce362012a6ae0aefed4df30f4'
  file: src/ZeroExProtocolGovernor.sol
  line: 51
  has: return 10000000e18;
  says: quorum is 10,000,000 votes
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
- who: r-c256035f, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: dormancy: the card should state the governor is dormant: no calls in 90 days and the whole Wrapped
    ZRX voting supply (about 1,062 tokens) is below the 1,000,000 proposal threshold and 10,000,000 quorum, so no
    vote can happen until holders wrap more ZRX; what-1 (minor): castVoteWithReasonAndParamsBySig is a second signed
    vote path lost the same way; the card names only castVoteBySig (the card was edited after this answer)'
- who: reader-155, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ECDSA-only signed votes beside a direct castVote, a migration notice, INFORMATIONAL (was LOW).
    Reader correction on the refuter''s objections: the card now names both signed vote functions and says the governor
    is dormant (about 1,062 votes in all against a 1,000,000 proposal threshold), backed by the refuter''s checks.'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "5b17b6e73d01dd68c1e1a7af20ab7457b67430c86274df0f8f1bc98ef502ce3b"
related: []
---

## What happens

This governor counts a vote from the voter's own call or from the voter's ECDSA signature (two signed functions). A voter whose account takes real code loses the signed vote and keeps the direct one. It is dormant: all voting power is about 1,062 votes, far below the 1,000,000 needed to propose.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xc256035fe8533f9ce362012a6ae0aefed4df30f4#code) takes the voter from ECDSA.recover; castVote takes msg.sender.

## Reviewer notes

### Mechanism

castVoteBySig (Governor.sol lines 446-460) and castVoteWithReasonAndParamsBySig (lines 465-492) recover the voter from an EIP-712 ballot with ECDSA.recover (OpenZeppelin 4.x, ECDSA only, no ERC-1271) and count that voter's weight through _castVote. When ecrecover returns nothing, tryRecover gives InvalidSignature (ECDSA.sol lines 151-155) and recover reverts, so the signed vote of a voter whose account has real code fails. castVote (lines 413-416), castVoteWithReason and castVoteWithReasonAndParams count msg.sender's vote through the same _castVote. The only guard on both paths is _castVote's require that the proposal is Active (line 523); ZeroExProtocolGovernor overrides none of the vote functions. At the block the governor still holds PROPOSER_ROLE on its timelock, so it is in use as governance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: castVoteBySig uses ECDSA.recover only (line 453) and asks no contract.
- Ruled out: a lost act: castVote and castVoteWithReason count the caller's vote with the same weight, so the act stays open by a direct call.
- Ruled out: breaks by itself: the recovery is a plain ecrecover with all gas forwarded, no fixed gas amount; the dossier lists no replays for this address and no transactions in the 90 days to the block.
- Ruled out: the address is not a proxy or unused implementation: it is the timelock's proposer (hasRole true at the block).
- Ruled out: delegating voting power by signature is the voting token's own concern, not this governor's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
