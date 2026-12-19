---
id: contract-3fc8e602-signed-shortcut-lost
format: 2
title: Voters lose signed ballots on this governor once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A voter that moves to real code loses only its signed ballots; it still votes by calling the governor
  itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3fc8e6024d84e3f24a3b413de14c8bb0119770aa'
  code: bytecode
  code_url: https://etherscan.io/address/0x3fc8e6024d84e3f24a3b413de14c8bb0119770aa#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before moving a voting account to real code, plan to vote by calling castVote from it; its signed ballots
  stop counting.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x3fc8e6024d84e3f24a3b413de14c8bb0119770aa'
  has: 6000600182888888604051600081526020016040526040516110cd9493929190613f71565b6020604051602081039080840390855afa15
  says: castVoteBySig calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalidsig
  bytecode: '0x3fc8e6024d84e3f24a3b413de14c8bb0119770aa'
  has: 476f7665726e6f72416c7068613a3a63617374566f746542795369673a20696e
  says: 'the revert text ''GovernorAlpha::castVoteBySig: in(valid signature)'' for a zero recovered address is in
    the code'
  for:
  - evidence-1
  - what
- id: sigsel
  selector: '0x3fc8e6024d84e3f24a3b413de14c8bb0119770aa'
  fn: castVoteBySig(uint256,bool,uint8,bytes32,bytes32)
  says: castVoteBySig is a function of this contract
  for:
  - evidence-1
  - what
- id: castsel
  selector: '0x3fc8e6024d84e3f24a3b413de14c8bb0119770aa'
  fn: castVote(uint256,bool)
  says: castVote is a function of this contract
  for:
  - evidence-2
- id: direct
  bytecode: '0x3fc8e6024d84e3f24a3b413de14c8bb0119770aa'
  has: 5b61068c338383611e12
  says: castVote passes the caller (CALLER) to the same internal vote function the signed path uses (0x1e12)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: count
  call: '0x3fc8e6024d84e3f24a3b413de14c8bb0119770aa'
  fn: proposalCount()(uint256)
  is: '1'
  says: one proposal has been made
  for:
  - what
- id: state1
  call: '0x3fc8e6024d84e3f24a3b413de14c8bb0119770aa'
  fn: state(uint256)(uint8)
  args:
  - 1
  is: '7'
  says: proposal 1 is Executed, so it takes no votes
  for:
  - what
- id: threshold
  call: '0x3fc8e6024d84e3f24a3b413de14c8bb0119770aa'
  fn: proposalThreshold()(uint256)
  is: '10000000000000000000000'
  says: proposing needs more than 10,000 tokens of votes
  for:
  - notes
- id: proposer
  call: '0xa5c6232b29654404eec62198ff2810424e609942'
  fn: getCurrentVotes(address)(uint96)
  args:
  - '0x9d31e30003f253563ff108bc60b16fdf2c93abb5'
  is: '979889999999999999951268'
  says: the proposer of proposal 1 holds votes far above the proposal threshold
  for:
  - notes
- id: proposer-eoa
  code: '0x9d31e30003f253563ff108bc60b16fdf2c93abb5'
  is: empty
  says: that proposer is an account without code
  for:
  - notes
- id: token
  call: '0x3fc8e6024d84e3f24a3b413de14c8bb0119770aa'
  fn: nft()(address)
  is: '0xa5c6232b29654404eec62198ff2810424e609942'
  says: the governor reads votes from this token
  for:
  - notes
- id: no1271
  bytecode: '0x3fc8e6024d84e3f24a3b413de14c8bb0119770aa'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is not in the code
  for:
  - notes
- id: no1271old
  bytecode: '0x3fc8e6024d84e3f24a3b413de14c8bb0119770aa'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is not in the code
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
- who: r-3fc8e602, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: NFT DAO Governor Alpha (unverified): castVoteBySig recovers the voter with ecrecover only,
    all gas, no ERC-1271; castVote counts the caller. PQ-19 INFORMATIONAL, a candidate (bytecode evidence). Refuter
    agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig recovers with ecrecover only and castVote counts the caller, per bytecode checks; the one proposal is Executed at the block"
  claims: "bc5eff3972e179704be6caa940fd3642fd24fcfc9314d8075a1e514037f6067e"
related: []
---

## What happens

This governor counts token votes cast by a direct call or by an ECDSA-signed ballot that anyone can submit. A voter whose account takes real code loses the signed ballot but still votes directly; an EIP-7702 delegation keeps working. Its one proposal is executed, so no vote is open at the block.

## Evidence

- [Contract code](https://etherscan.io/address/0x3fc8e6024d84e3f24a3b413de14c8bb0119770aa#code): castVoteBySig recovers the voter with ecrecover and rejects a zero result as an invalid signature.
- [Contract code](https://etherscan.io/address/0x3fc8e6024d84e3f24a3b413de14c8bb0119770aa#code): castVote counts the vote of the caller itself, with no signature.

## Reviewer notes

### Mechanism

Unverified bytecode of a Compound-style GovernorAlpha (revert strings 'GovernorAlpha::...'). castVoteBySig (0x4634c61f) builds the EIP-712 digest from DOMAIN_TYPEHASH and BALLOT_TYPEHASH, calls the ecrecover precompile with all remaining gas (PUSH1 1 ... GAS STATICCALL at 0x10a9-0x10de), requires the result to be non-zero ('castVoteBySig: invalid signature') and passes the signatory to _castVote (0x1e12). castVote (0x15373e3d) dispatches to 0x0681, which passes CALLER to the same _castVote. _castVote requires the proposal to be Active ('voting is closed') and the voter not to have voted ('voter already voted'), then adds the voter's prior votes from the token (getPriorVotes, 0x782d6fe1). At the block proposalCount is 1 and state(1) is 7 (Executed), so no vote is open. propose needs prior votes above proposalThreshold (1e22); the proposer of proposal 1, an account without code, holds about 9.8e23 current votes of a 1e24 supply, so a new proposal and vote can be opened. The timelock's admin is this governor.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a fixed gas amount to the precompile: the call forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: a signature re-checked later: the ballot is checked and counted in the same call.
- Ruled out: the path closed for good: proposal 1 is executed, but its proposer, an account without code, holds votes far above the proposal threshold and can open a new vote.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
