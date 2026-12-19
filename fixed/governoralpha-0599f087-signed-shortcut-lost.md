---
id: governoralpha-0599f087-signed-shortcut-lost
format: 2
title: 'Retired Empty Set governor: vote by signature fails for real-code accounts'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a voter who moves its account to real code, and that voter can still vote by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0599f087df7900a1f806c5d149387ee6e0a8bfcb'
  name: GovernorAlpha
  code: verified
  code_url: https://etherscan.io/address/0x0599f087df7900a1f806c5d149387ee6e0a8bfcb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell voters whose accounts take real code to vote with castVote from their own account instead of by signature.
evidence_level: source
checks:
- id: ecdsa
  source: '0x0599f087df7900a1f806c5d149387ee6e0a8bfcb'
  file: Users/lewi/Documents/ethereum/emptyset/protocol/contracts/src/governance/GovernorAlpha.sol
  line: 288
  has: address signatory = ecrecover(digest, v, r, s);
  says: castVoteBySig recovers the voter from an ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x0599f087df7900a1f806c5d149387ee6e0a8bfcb'
  file: Users/lewi/Documents/ethereum/emptyset/protocol/contracts/src/governance/GovernorAlpha.sol
  lines:
  - 289
  - 290
  has: 'require(signatory != address(0), "GovernorAlpha::castVoteBySig: invalid signature");'
  says: an empty recovery is refused; otherwise the recovered address votes
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x0599f087df7900a1f806c5d149387ee6e0a8bfcb'
  file: Users/lewi/Documents/ethereum/emptyset/protocol/contracts/src/governance/GovernorAlpha.sol
  lines:
  - 280
  - 282
  has: return _castVote(msg.sender, proposalId, support);
  says: castVote counts the caller's vote with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: timelock
  call: '0x0599f087df7900a1f806c5d149387ee6e0a8bfcb'
  fn: timelock()(address)
  args: []
  is: '0x1bba92f379375387bf8f927058da14d47464cb7a'
  says: the governor's timelock
  for:
  - what
- id: tl-admin
  call: '0x1bba92f379375387bf8f927058da14d47464cb7a'
  fn: admin()(address)
  args: []
  is: '0x47c61a54b1d24d571f07a79d54543231292f769b'
  says: the timelock's admin is another address, not this governor
  for:
  - what
- id: new-gov
  call: '0x47c61a54b1d24d571f07a79d54543231292f769b'
  fn: name()(string)
  args: []
  is: Empty Set Governor Alpha
  says: the timelock's admin is another Empty Set governor
  for:
  - what
- id: count
  call: '0x0599f087df7900a1f806c5d149387ee6e0a8bfcb'
  fn: proposalCount()(uint256)
  args: []
  is: 4
  says: 4 proposals were made here
  for:
  - what
- id: last-state
  call: '0x0599f087df7900a1f806c5d149387ee6e0a8bfcb'
  fn: state(uint256)(uint8)
  args:
  - 4
  is: 3
  says: proposal 4 is Defeated
  for:
  - what
- id: guardian
  call: '0x0599f087df7900a1f806c5d149387ee6e0a8bfcb'
  fn: guardian()(address)
  args: []
  is: '0x460661bd4a5364a3abcc9cfc4a8ce7038d05ea22'
  says: a guardian is set
  for:
  - what
- id: accept
  source: '0x0599f087df7900a1f806c5d149387ee6e0a8bfcb'
  file: Users/lewi/Documents/ethereum/emptyset/protocol/contracts/src/governance/GovernorAlpha.sol
  lines:
  - 313
  - 316
  has: timelock.acceptAdmin();
  says: the guardian can make this governor the timelock admin again once it is named pending admin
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
- who: r-0599f087, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Empty Set GovernorAlpha: castVoteBySig accepts only ECDSA, beside a direct castVote: PQ-19, INFORMATIONAL.
    Retired at the block (the timelock''s admin is a newer governor, proposal 4 of 4 defeated) but proposals and
    votes still work, so dormant rather than closed. Refuter agreed.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig recovers via ecrecover with only a zero check (GovernorAlpha.sol:284-291) beside castVote(msg.sender) (280-282); timelock reads and __acceptAdmin back the dormant state"
  claims: "d282253665b31e89a8d0dd56088be2a8c2c0651d48c52fd5fa5cd88a83e83dd7"
related: []
---

## What happens

This governor counts an ECDSA-signed vote as the vote of the recovered address. A voter whose account takes real code has its signature refused; an EIP-7702 delegation keeps working, and a direct vote stays open. The timelock's admin is now another Empty Set governor; proposal 4 of 4 was defeated.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x0599f087df7900a1f806c5d149387ee6e0a8bfcb#code) recovers the signer with ecrecover, refuses a zero result and votes for the signer.
- [castVote](https://etherscan.io/address/0x0599f087df7900a1f806c5d149387ee6e0a8bfcb#code) votes for the caller without a signature.

## Reviewer notes

### Mechanism

castVoteBySig (lines 284-291) builds an EIP-712 digest over (proposalId, support), calls ecrecover, requires a nonzero result and passes the recovered address to _castVote, which counts that address's prior votes from the stake token. Under EIP-8151 ecrecover returns nothing for an account with real code, so line 289 refuses the vote. castVote (lines 280-282) passes msg.sender to the same _castVote, so the voter still votes directly. There is no ERC-1271 path. At the block the governor's timelock 0x1bba92f379375387bf8f927058da14d47464cb7a has admin 0x47c61a54b1d24d571f07a79d54543231292f769b, another contract named Empty Set Governor Alpha, so this governor is retired: proposalCount is 4 and proposal 4 is Defeated (state 3). Its guardian 0x460661bd4a5364a3abcc9cfc4a8ce7038d05ea22 is set, and __acceptAdmin (lines 313-316) lets it take the timelock back if the newer governor names this one pending admin, so the path is dormant, not closed for good. Proposing and voting here still work for anyone above the threshold.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: castVoteBySig has none (lines 284-291).
- Ruled out: a gas amount fixed in code: ecrecover is called through Solidity's builtin, which forwards all gas (line 288).
- Ruled out: not-affected because retired: the guardian is set and __acceptAdmin (lines 313-316) can make this governor the timelock admin again once the newer governor names it pending admin.
- Ruled out: assets at stake: the address holds $0 at the block, so no holder is named.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
