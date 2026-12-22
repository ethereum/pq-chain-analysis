---
id: governoralpha-7341305a-signed-shortcut-lost
format: 2
title: Xdex governance voters whose accounts take real code lose signed voting
status: confirmed
severity: INFORMATIONAL
justification: A voter loses only the signed way to vote, and only by moving its account to real code; the direct
  vote still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7341305afbb15e2e923243e451d26a7c5b04cefa'
  name: GovernorAlpha
  code: verified
  code_url: https://etherscan.io/address/0x7341305afbb15e2e923243e451d26a7c5b04cefa#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell XDEX voters that votes signed off chain stop counting once their account takes real code; a direct
  castVote call keeps working.
evidence_level: source
checks:
- id: name
  source: '0x7341305afbb15e2e923243e451d26a7c5b04cefa'
  file: GovernorAlpha.sol
  line: 1065
  has: string public constant name = "Xdex Governor Alpha";
  says: the governor names itself Xdex Governor Alpha
  for:
  - what
- id: bysig-fn
  source: '0x7341305afbb15e2e923243e451d26a7c5b04cefa'
  file: GovernorAlpha.sol
  line: 1314
  has: function castVoteBySig(uint proposalId, bool support, uint8 v, bytes32 r, bytes32 s) public {
  says: castVoteBySig takes a ballot and an ECDSA signature (v, r, s)
  for:
  - evidence-1
  - justification
  - what
- id: bysig-recover
  source: '0x7341305afbb15e2e923243e451d26a7c5b04cefa'
  file: GovernorAlpha.sol
  lines:
  - 1318
  - 1319
  has: address signatory = ecrecover(digest, v, r, s);
  says: the voter is the address ecrecover returns; only the zero address is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-acts
  source: '0x7341305afbb15e2e923243e451d26a7c5b04cefa'
  file: GovernorAlpha.sol
  line: 1320
  has: return _castVote(signatory, proposalId, support);
  says: the recovered signer's votes are counted
  for:
  - action
  - evidence-1
  - justification
  - what
- id: vote-direct
  source: '0x7341305afbb15e2e923243e451d26a7c5b04cefa'
  file: GovernorAlpha.sol
  lines:
  - 1310
  - 1311
  has: return _castVote(msg.sender, proposalId, support);
  says: castVote counts the caller's own votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: active-only
  source: '0x7341305afbb15e2e923243e451d26a7c5b04cefa'
  file: GovernorAlpha.sol
  line: 1324
  has: 'require(state(proposalId) == ProposalState.Active, "GovernorAlpha::_castVote: voting is closed");'
  says: a vote, signed or direct, counts only while its proposal is Active
  for:
  - what
- id: propose-threshold
  source: '0x7341305afbb15e2e923243e451d26a7c5b04cefa'
  file: GovernorAlpha.sol
  line: 1199
  has: require(xdex.getPriorVotes(msg.sender, sub256(block.number, 1)) > proposalThreshold()
  says: anyone with more than the threshold (1% of XDEX supply) in votes can open a proposal
  for:
  - what
- id: sel-bysig
  selector: '0x7341305afbb15e2e923243e451d26a7c5b04cefa'
  fn: castVoteBySig(uint256,bool,uint8,bytes32,bytes32)
  says: the deployed code has castVoteBySig
  for:
  - what
- id: sel-vote
  selector: '0x7341305afbb15e2e923243e451d26a7c5b04cefa'
  fn: castVote(uint256,bool)
  says: the deployed code has castVote
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  selector: '0x7341305afbb15e2e923243e451d26a7c5b04cefa'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x7341305afbb15e2e923243e451d26a7c5b04cefa'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks an account through the legacy ERC-1271
  for:
  - evidence-1
  - what
- id: proposals
  call: '0x7341305afbb15e2e923243e451d26a7c5b04cefa'
  fn: proposalCount()(uint256)
  is: 0
  says: the governor has had no proposal
  for:
  - what
- id: threshold
  source: '0x7341305afbb15e2e923243e451d26a7c5b04cefa'
  file: GovernorAlpha.sol
  line: 1073
  has: function proposalThreshold() public view returns (uint) { return xdex.totalSupply() / 100; }
  says: the proposal threshold is 1% of the XDEX supply
  for:
  - what
- id: xdex
  call: '0x7341305afbb15e2e923243e451d26a7c5b04cefa'
  fn: xdex()(address)
  is: '0x17e4c54c20152998a569714fd6ea66a481ae234f'
  says: the governor counts votes of this XDEX token
  for:
  - what
- id: supply
  call: '0x17e4c54c20152998a569714fd6ea66a481ae234f'
  fn: totalSupply()(uint256)
  is: 1215689066963143342992948444
  says: the XDEX token has a supply, so holders with votes exist
  for:
  - what
- id: code-here-notes
  code: '0x7341305afbb15e2e923243e451d26a7c5b04cefa'
  is: contract
  says: the address holds the code the notes describe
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
- who: r-7341305a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-120, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: Xdex Governor Alpha counts a castVoteBySig ballot by
    plain ecrecover, with no ERC-1271 path, while castVote stays open. Dormant: no proposal yet, and anyone with
    more than 1% of XDEX votes can open one. Refuter agreed. Reader added a code check so the reviewer notes are
    backed; Card check ran on the final text.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig uses plain ecrecover (GovernorAlpha.sol:1318-1320), no ERC-1271; castVote (1310-1311) stays; proposalCount 0 and propose (1199) open above 1% supply: dormant"
  claims: "3d89dcdc30f56e892854e4af9e6d3eadc19c54c7b6d202564222d644951ba6b0"
related: []
---

## What happens

Xdex Governor Alpha takes a voter's ballot signed with ECDSA or a direct castVote call. A voter whose account takes real code can no longer vote by signature; an EIP-7702 delegation keeps working. It has had no proposal, so nobody can vote now; a holder with over 1% of XDEX in votes can open one.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x7341305afbb15e2e923243e451d26a7c5b04cefa#code) recovers the signer with ECDSA and counts that signer's votes; it never asks the signer's account.
- [castVote](https://etherscan.io/address/0x7341305afbb15e2e923243e451d26a7c5b04cefa#code) counts the caller's own votes and takes no signature.

## Reviewer notes

### Mechanism

castVoteBySig (GovernorAlpha.sol, lines 1314-1321) builds an EIP-712 digest of (proposalId, support) under the domain 'Xdex Governor Alpha', this chain and this address, recovers the signer with ecrecover on line 1318, rejects only the zero address, and calls _castVote(signatory, ...) on line 1320. castVote (lines 1310-1312) calls _castVote(msg.sender, ...). _castVote (lines 1323-1341) requires the proposal to be Active (line 1324), refuses a second vote by the same voter, and adds xdex.getPriorVotes(voter, startBlock) (line 1328). Nothing in the contract calls the voter's account (no ERC-1271). Under EIP-8151 the recovery returns no address for an account with real code, so its signed ballots revert with 'invalid signature'; a delegated (EIP-7702) account still recovers. The direct castVote stays open to the same voter. Voting is possible only while a proposal is Active; propose (line 1199) lets anyone whose prior votes exceed 1% of XDEX supply open one, so a quiet governor can be restarted. At the block proposalCount is 0 and xdex() has a non-zero supply, so the governor is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for voters with code: castVoteBySig and _castVote have none (lines 1314-1341), and neither isValidSignature selector is in the code.
- Ruled out: the delegateBySig in the same verified file (XdexToken, line 914): it belongs to the XDEX token contract at the address xdex() returns, not here; that token is its own row.
- Ruled out: a lasting harm for another party: a signed ballot is checked in the same call that counts it, and the voter can still vote directly, so this is a notice, not a rated issue.
- Ruled out: the old row's note (a Nouns template with SignatureChecker): this code is a Compound GovernorAlpha fork with plain ecrecover, so that note does not describe it.
- Ruled out: a closed path: no proposal exists at the block, but propose lets any holder above 1% of the XDEX supply open one, and that supply is non-zero.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
