---
id: kalidao-36a1e54a-signed-shortcut-lost
format: 2
title: Engagemint DAO members with real-code accounts lose signed votes and permit
status: confirmed
severity: INFORMATIONAL
justification: A member loses only the signed way, and only by moving its account to real code; the direct calls
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x36a1e54a51639693779bc8a121724aa446f3f57c'
  name: KaliDAO
  code: verified
  code_url: https://etherscan.io/address/0xfc0fd933d8ef5b7e552e67acfc4c09711b413f30#code
  proxy_of: '0xfc0fd933d8ef5b7e552e67acfc4c09711b413f30'
  copies: 84
  family: 32c95a5ffa31c9f3b15e99be13c5c8b4
value:
  usd: 322
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell members to vote, delegate and approve by direct call before they move their account to real code.
evidence_level: source
checks:
- id: name
  call: '0x36a1e54a51639693779bc8a121724aa446f3f57c'
  fn: name()(string)
  is: Engagemint
  says: the DAO at this address is named Engagemint
  for:
  - what
- id: clone
  bytecode: '0x36a1e54a51639693779bc8a121724aa446f3f57c'
  has: fc0fd933d8ef5b7e552e67acfc4c09711b413f30
  says: this address is a clone that runs the KaliDAO code at 0xfc0fd933
  for:
  - what
- id: init
  call: '0x36a1e54a51639693779bc8a121724aa446f3f57c'
  fn: votingPeriod()(uint32)
  is: 1209600
  says: 'the clone is initialized: its voting period is set'
  for:
  - what
- id: paused
  call: '0x36a1e54a51639693779bc8a121724aa446f3f57c'
  fn: paused()(bool)
  is: true
  says: share transfers are paused at the block
  for:
  - what
- id: transfer-paused
  source: '0xfc0fd933d8ef5b7e552e67acfc4c09711b413f30'
  file: KaliDAO.sol
  line: 141
  has: function transfer(address to, uint256 amount) public payable notPaused
  says: transfer is refused while the DAO is paused
  for:
  - what
- id: permit-recover
  source: '0xfc0fd933d8ef5b7e552e67acfc4c09711b413f30'
  file: KaliDAO.sol
  line: 205
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: permit-match
  source: '0xfc0fd933d8ef5b7e552e67acfc4c09711b413f30'
  file: KaliDAO.sol
  line: 207
  has: recoveredAddress != owner) revert InvalidSignature();
  says: the recovered address must be the owner; the account itself is never asked
  for:
  - evidence-1
  - justification
  - what
- id: delegate-recover
  source: '0xfc0fd933d8ef5b7e552e67acfc4c09711b413f30'
  file: KaliDAO.sol
  line: 275
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the delegator with ECDSA
  for:
  - evidence-1
  - what
- id: vote-recover
  source: '0xfc0fd933d8ef5b7e552e67acfc4c09711b413f30'
  file: KaliDAO.sol
  line: 879
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: voteBySig recovers the signer with ECDSA
  for:
  - evidence-1
- id: vote-match
  source: '0xfc0fd933d8ef5b7e552e67acfc4c09711b413f30'
  file: KaliDAO.sol
  line: 881
  has: recoveredAddress != signer) revert InvalidSignature();
  says: the recovered address must be the named voter; the account itself is never asked
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xfc0fd933d8ef5b7e552e67acfc4c09711b413f30'
  file: KaliDAO.sol
  line: 134
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0xfc0fd933d8ef5b7e552e67acfc4c09711b413f30'
  file: KaliDAO.sol
  line: 258
  has: _delegate(msg.sender, delegatee);
  says: delegate acts for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: vote
  source: '0xfc0fd933d8ef5b7e552e67acfc4c09711b413f30'
  file: KaliDAO.sol
  line: 852
  has: _vote(msg.sender, proposal, approve);
  says: vote acts for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xfc0fd933d8ef5b7e552e67acfc4c09711b413f30'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xfc0fd933d8ef5b7e552e67acfc4c09711b413f30'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-36a1e54a, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: KaliDAO clone (Engagemint): permit, delegateBySig, voteBySig recover with plain ecrecover, direct
    approve/delegate/vote stay open, shares paused at the block; INFORMATIONAL PQ-19 as filed; refuter agreed. Activity
    reads 0 transactions in 90 days (the old row said 5): the card states the tool''s figure.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all source-line checks ok: permit/delegateBySig/voteBySig use ecrecover with no 1271; approve/delegate/vote direct twins exist"
  claims: "6aa7cf96a93822403d1a41b02d8816053cd00a43b3d2991d9fc9b35e22d9a4c9"
related: []
---

## What happens

Engagemint DAO members can approve, delegate or vote with an ECDSA signature, or by calling the DAO themselves. A member whose account takes real code loses the signed way; an EIP-7702 delegation keeps working. The DAO has its share transfers paused.

## Evidence

- [voteBySig](https://etherscan.io/address/0xfc0fd933d8ef5b7e552e67acfc4c09711b413f30#code) recovers the signer with ECDSA and requires it to equal the voter; permit and delegateBySig recover the same way.
- [vote](https://etherscan.io/address/0xfc0fd933d8ef5b7e552e67acfc4c09711b413f30#code), delegate and approve do the same acts by a direct call of the member, with no signature.

## Reviewer notes

### Mechanism

This address is a minimal clone (45 bytes) that delegates to KaliDAO at 0xfc0fd933. permit (KaliDAO.sol 205-207), delegateBySig (275-277) and voteBySig (879-881) recover the signer with ecrecover; permit and voteBySig require it to equal the named owner or voter, delegateBySig acts for whoever is recovered. None asks the account (no ERC-1271). Under EIP-8151 an account with real code recovers to nothing, so those calls revert. approve (133), delegate (257) and vote (851) do the same acts for msg.sender and are not gated by the pause. A pause proposal can flip the pause (line 981); the pause only stops transfer and transferFrom.

### Checks

- Header facts: this address alone, at block 26,438,999; 84 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for signers with code: neither isValidSignature selector is in the code, and the three signed functions have none.
- Ruled out: an unused implementation: this is a clone with its own state, initialized (votingPeriod is 1,209,600) and with a supply.
- Ruled out: a fixed gas amount for the recovery: the code calls the precompile through Solidity's ecrecover and the scan finds no constant gas, so no rated PQ-14 issue.
- Ruled out: a signature held by another party and checked later (PQ-15): permit, delegateBySig and voteBySig act at once for the caller of the function; nothing is stored for later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
