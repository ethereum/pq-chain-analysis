---
id: mahaxgovernor-e7d23c2b-signed-shortcut-lost
format: 2
title: MAHAX voters whose accounts take real code lose the signed ballot
status: confirmed
severity: INFORMATIONAL
justification: A voter loses only the signed ballot, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe7d23c2b3e9148c46cec796f018842ab72d5867f'
  name: MAHAXGovernor
  project: mahadao
  code: verified
  code_url: https://etherscan.io/address/0xe7d23c2b3e9148c46cec796f018842ab72d5867f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell voters that castVoteBySig stops once their account takes real code; a direct castVote call keeps working.
evidence_level: source
checks:
- id: bysig-selector
  selector: '0xe7d23c2b3e9148c46cec796f018842ab72d5867f'
  fn: castVoteBySig(uint256,uint8,uint8,bytes32,bytes32)
  says: the deployed code has the signed ballot
  for:
  - action
- id: ext-selector
  selector: '0xe7d23c2b3e9148c46cec796f018842ab72d5867f'
  fn: castVoteWithReasonAndParamsBySig(uint256,uint8,string,bytes,uint8,bytes32,bytes32)
  says: the deployed code has the extended signed ballot
  for:
  - notes
- id: direct-selector
  selector: '0xe7d23c2b3e9148c46cec796f018842ab72d5867f'
  fn: castVote(uint256,uint8)
  says: the deployed code has the direct vote
  for:
  - action
- id: direct-params-selector
  selector: '0xe7d23c2b3e9148c46cec796f018842ab72d5867f'
  fn: castVoteWithReasonAndParams(uint256,uint8,string,bytes)
  says: the deployed code has the direct vote with reason and params
  for:
  - notes
- id: bysig-recover
  source: '0xe7d23c2b3e9148c46cec796f018842ab72d5867f'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 453
  - 458
  has: address voter = ECDSA.recover(
  says: the signed ballot recovers the voter with ECDSA over the ballot hash
  for:
  - evidence-1
  - justification
  - what
- id: bysig-casts-recovered
  source: '0xe7d23c2b3e9148c46cec796f018842ab72d5867f'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  line: 459
  has: return _castVote(proposalId, voter, support, "");
  says: 'the vote is cast for the recovered address: whoever signs is the voter'
  for:
  - evidence-1
  - what
- id: bysig-ext
  source: '0xe7d23c2b3e9148c46cec796f018842ab72d5867f'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 474
  - 491
  has: address voter = ECDSA.recover(
  says: the extended signed ballot recovers the voter the same way and casts for it
  for:
  - justification
- id: ecrecover-raw
  source: '0xe7d23c2b3e9148c46cec796f018842ab72d5867f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile called with (v, r, s)
  for:
  - evidence-1
  - what
- id: direct-vote
  source: '0xe7d23c2b3e9148c46cec796f018842ab72d5867f'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 413
  - 417
  has: address voter = _msgSender();
  says: the direct vote takes the voter from the caller, with no signature
  for:
  - evidence-2
  - justification
  - what
- id: direct-params
  source: '0xe7d23c2b3e9148c46cec796f018842ab72d5867f'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 433
  - 441
  has: address voter = _msgSender();
  says: the direct vote with reason and params takes the voter from the caller too
  for:
  - what
- id: weight-staker
  call: '0x2684861ba9dada685a11c4e9e5aed8630f08afe0'
  fn: staker()(address)
  is: '0x608917F8392634428Ec71C6766F3eC3f5cc8f421'
  says: the votes weighed are the staking token the registry names
  for:
  - what
- id: domain
  call: '0xe7d23c2b3e9148c46cec796f018842ab72d5867f'
  fn: name()(string)
  is: MAHAXGovernor
  says: the ballots sign over this governor's EIP-712 domain
  for:
  - notes
- id: domain-version
  call: '0xe7d23c2b3e9148c46cec796f018842ab72d5867f'
  fn: version()(string)
  is: '1'
  says: the EIP-712 domain version is 1
  for:
  - notes
- id: typehash
  call: '0xe7d23c2b3e9148c46cec796f018842ab72d5867f'
  fn: BALLOT_TYPEHASH()(bytes32)
  is: '0x150214d74d59b7d1e90c73fc22ef3d991dd0a76b046543d4d80ab92d2a50328f'
  says: the on-chain ballot type hash matches the type string the source hashes
  for:
  - notes
- id: project
  source: '0xe7d23c2b3e9148c46cec796f018842ab72d5867f'
  file: contracts/governors/MAHAXGovernor.sol
  line: 13
  has: security@mahadao.com
  says: the verified source names mahadao.com as the security contact
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xe7d23c2b, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The MAHAX governor (mahadao, backed by the verified security-contact line): its two signed ballot
    paths, castVoteBySig and castVoteWithReasonAndParamsBySig, recover the voter with raw ecrecover and count the
    ballot for whoever recovers, so a voter whose account takes real code loses only the signed path (its ballot
    counts zero) while direct castVote takes _msgSender and an EIP-7702 delegation keeps recovering; no ERC-1271
    selector in the deployed code. PQ-19 (signed-shortcut-lost) re-rated LOW to INFORMATIONAL as a migration notice.
    Use is unproven and the card rests on code: no VoteCast event turned up in nine sampled 2,000-block windows
    across the contract''s life and the dossier carries no use leads. The row''s earlier recipe auto-rejection (no
    permit or delegateBySig) was wrong for this shape - the signed shortcuts are the two ballot functions. Author
    and refuter agree; no correction was needed.'
- who: "reader-123"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran ok; source confirms castVoteBySig casts for the recovered signer (Governor.sol:453-459), castVote takes the caller (413-417), no ERC-1271 twin, no other finding."
  claims: "9dad62e93dcf56f28aac72d4313e7d46f3338c922908ee75d5541344b084ca81"
related: []
---

## What happens

The governor counts a signed ballot for whoever signs, and a direct call for the caller. A voter whose account takes real code has its signed ballot stop counting; an EIP-7702 delegation keeps working, and the direct call still works. Votes carry the weight of the staking token the registry names.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xe7d23c2b3e9148c46cec796f018842ab72d5867f#code) recovers the voter with ECDSA, and the vote is cast for that recovered address.
- [castVote](https://etherscan.io/address/0xe7d23c2b3e9148c46cec796f018842ab72d5867f#code) takes the voter from the caller, so the direct call needs no signature.

## Reviewer notes

### Mechanism

castVoteBySig (Governor.sol, lines 446-460) takes the proposal, the support and (v, r, s); line 453 recovers the voter with ECDSA over the EIP-712 ballot hash (the domain is name "MAHAXGovernor", version "1", read on chain, and the on-chain ballot type hash equals the keccak of the type string in the source), and line 459 casts the vote for the recovered address. castVoteWithReasonAndParamsBySig (lines 465-492) does the same over the extended ballot hash with the reason and params. The recovered address is used as the voter itself: nothing compares it with a stored value, and nothing asks the voter's account - no isValidSignature call anywhere in the verified source. _castVote (lines 500-522) requires the proposal active and unvoted, weighs the vote with _getVotes - this governor reads the staking token the registry names (MAHAXGovernor.sol, lines 53-59) - and counts that weight for the account. castVote (lines 413-417) and castVoteWithReasonAndParams (lines 433-441) take the voter from the caller instead. Under EIP-8151 the precompile returns no address for an account with real code, so such a voter's signed ballot counts address zero, weighed 0: the vote stops counting the voter. An EIP-7702 delegation still recovers, and a direct call from the account itself keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 ask of the voter's account: nothing on the ballot's path calls the recovered address, it is only named as the voter; the counting reads no code at the voter (lines 453-459 with _castVote lines 500-522).
- Ruled out: another signed function beside the two ballots: the only recoveries in the verified source are the two ballot functions and the ECDSA library they call; propose, execute, cancel and relay have no signed form.
- Ruled out: a pause or guard on the ballots: the vote path only requires the proposal to be active and unvoted (lines 505-511), and the late-quorum extension only moves the deadline.
- Ruled out: the change breaking something here by itself: nothing in this code gives the recovery a fixed gas amount, and the study's record holds no replay for this address.
- Ruled out: no vote event of this governor in nine 2,000-block samples from block 16,000,000 to 26,438,999; whether a vote was ever cast is a log question, and nothing on the card rests on it.
- Ruled out: a copy of this code elsewhere: the dossier reads no copies and no dependents of this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
