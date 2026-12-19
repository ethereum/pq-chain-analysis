---
id: governoralpha-604cb55e-signed-shortcut-lost
format: 2
title: Voters whose accounts take real code can no longer vote here by signature
status: confirmed
severity: INFORMATIONAL
justification: Only voting by signature stops for a voter whose account takes real code; a direct vote still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x604cb55e89568b68e125e1c0272a71ff1faab46b'
  name: GovernorAlpha
  code: verified
  code_url: https://etherscan.io/address/0x604cb55e89568b68e125e1c0272a71ff1faab46b#code
  copies: 2
  family: d4335b6e507481d17aae91bf9d043e75
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Vote with castVote from your own account once it takes real code; a vote signed for castVoteBySig then fails.
evidence_level: source
checks:
- id: ecr
  source: '0x604cb55e89568b68e125e1c0272a71ff1faab46b'
  file: Governance.sol
  line: 271
  has: address signatory = ecrecover(digest, v, r, s);
  says: castVoteBySig takes the voter from ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nozero
  source: '0x604cb55e89568b68e125e1c0272a71ff1faab46b'
  file: Governance.sol
  line: 272
  has: 'require(signatory != address(0), "GovernorAlpha::castVoteBySig: invalid signature");'
  says: a signature that recovers no address reverts
  for:
  - action
- id: sigvote
  source: '0x604cb55e89568b68e125e1c0272a71ff1faab46b'
  file: Governance.sol
  line: 273
  has: return _castVote(signatory, proposalId, support);
  says: the vote is counted for the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x604cb55e89568b68e125e1c0272a71ff1faab46b'
  file: Governance.sol
  lines:
  - 263
  - 265
  has: return _castVote(msg.sender, proposalId, support);
  says: castVote counts the caller's vote with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x604cb55e89568b68e125e1c0272a71ff1faab46b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: fxs
  call: '0x604cb55e89568b68e125e1c0272a71ff1faab46b'
  fn: fxs()(address)
  is: '0xb9bd175a67209182e987b7cfd5f4008ba3a2405a'
  says: votes are read from the token at 0xb9bd...405a
  for:
  - what
- id: fxs-name
  call: '0xb9bd175a67209182e987b7cfd5f4008ba3a2405a'
  fn: symbol()(string)
  is: FXS
  says: that token's symbol is FXS
  for:
  - what
- id: count
  call: '0x604cb55e89568b68e125e1c0272a71ff1faab46b'
  fn: proposalCount()(uint256)
  is: '0'
  says: no proposal has been made
  for:
  - what
- id: no-proposal
  call: '0x604cb55e89568b68e125e1c0272a71ff1faab46b'
  fn: castVote(uint256,bool)()
  args:
  - '1'
  - true
  reverts_with: 'GovernorAlpha::state: invalid proposal id'
  says: voting on proposal 1 reverts because it does not exist
  for:
  - notes
- id: timelock
  call: '0x604cb55e89568b68e125e1c0272a71ff1faab46b'
  fn: timelock()(address)
  is: '0xb72b885694d46897a50ab83911849604eafd69be'
  says: the governor's timelock is 0xb72b...69be
  for:
  - what
- id: tl-admin
  call: '0xb72b885694d46897a50ab83911849604eafd69be'
  fn: admin()(address)
  is: '0x510b35338c8e3b53f12aa109c38995acd9127ae0'
  says: the timelock's admin is 0x510b...7ae0, not this governor
  for:
  - what
- id: tl-admin-code
  code: '0x510b35338c8e3b53f12aa109c38995acd9127ae0'
  is: empty
  says: the timelock's admin has no code
  for:
  - notes
- id: queue-refused
  call: '0xb72b885694d46897a50ab83911849604eafd69be'
  fn: queueTransaction(address,uint256,string,bytes,uint256)(bytes32)
  args:
  - '0xb72b885694d46897a50ab83911849604eafd69be'
  - '0'
  - setPendingAdmin(address)
  - 0x
  - '1900000000'
  from: '0x604cb55e89568b68e125e1c0272a71ff1faab46b'
  reverts_with: 'Timelock::queueTransaction: Call must come from admin.'
  says: the timelock refuses to queue a transaction from this governor
  for:
  - what
- id: guardian
  call: '0x604cb55e89568b68e125e1c0272a71ff1faab46b'
  fn: guardian()(address)
  is: '0xff1a627aff8b005e9666c8facdc8f11f4f9caa2a'
  says: the guardian is 0xff1a...aa2a
  for:
  - notes
- id: guardian-code
  code: '0xff1a627aff8b005e9666c8facdc8f11f4f9caa2a'
  is: empty
  says: the guardian has no code
  for:
  - notes
- id: guardian-nonce
  nonce: '0xff1a627aff8b005e9666c8facdc8f11f4f9caa2a'
  is: 1
  says: the guardian has sent one transaction
  for:
  - notes
- id: set-timelock
  source: '0x604cb55e89568b68e125e1c0272a71ff1faab46b'
  file: Governance.sol
  lines:
  - 311
  - 314
  has: timelock = TimelockInterface(timelock_);
  says: the guardian can point the governor at another timelock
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
- who: r-604cb55e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: FXS GovernorAlpha castVoteBySig takes the voter from ecrecover only (Governance.sol
    271), castVote open; dormant (0 proposals), live guardian can repoint the timelock. LOW -> INFORMATIONAL. Refuter
    agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: governoralpha-604cb55e-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "d4127c42753b6148a77b853be137e13ab6cca1b3c2e58d02664b3b0193f8f817"
related: []
---

## What happens

This governor counts FXS votes cast by the voter's own call or by an ECDSA signature anyone submits. A voter whose account takes real code loses the signed vote and keeps castVote; an EIP-7702 delegation keeps both. It is dormant: no proposal exists and its timelock answers to another account.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x604cb55e89568b68e125e1c0272a71ff1faab46b#code) takes the voter from ecrecover with no ERC-1271 branch; castVote takes msg.sender.

## Reviewer notes

### Mechanism

castVoteBySig (Governance.sol lines 267-274) builds an EIP-712 ballot digest, recovers the signatory with ecrecover, rejects the zero address and calls _castVote for it; castVote (lines 263-265) calls the same _castVote for msg.sender. _castVote counts the voter's votes on fxs() (0xb9bd...405a, name Frax Share) at the proposal's start block. Under EIP-8151 an account with real code recovers nothing, so its signed vote reverts as an invalid signature and only the direct call counts for it. At the block proposalCount is 0, and both vote functions revert with an invalid proposal id. The timelock 0xb72b...69be has admin 0x510b...7ae0, an account with no code, and refuses queueTransaction from this governor, so a proposal could not be queued today. The guardian 0xff1a...aa2a, an account with no code that has sent one transaction, can still point the governor at another timelock (__setTimelockAddress, lines 311-314), and anyone with 1,000,000 FXS of votes can propose, so the signed path is not closed for good.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for voters with code: castVoteBySig uses ecrecover only (line 271) and the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount: ecrecover is called as a Solidity builtin, which forwards all gas.
- Ruled out: a signature another party already holds and acted on: a vote signature is used once, in the call that submits it, and the voter can cast the same vote directly, so this is a notice.
- Ruled out: a path closed for good: the guardian is an account with no code that can repoint the timelock, and propose() is open to any holder above the threshold.
- Ruled out: a proxy or upgrade path: the tool read no proxy and upgradeable no; the guardian setters change the voting period and timelock only, not the signature check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
