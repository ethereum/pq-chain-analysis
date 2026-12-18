---
id: dotoligovernor-ae248d0d-signed-shortcut-lost
format: 2
title: Dotoli governor voters whose accounts take real code lose signed voting
status: confirmed
severity: INFORMATIONAL
justification: Only signed ballots stop for a voter whose account takes real code; a direct vote still counts.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae248d0dcc7503126744b510d9b6703f1cac8870'
  name: DotoliGovernor
  code: verified
  code_url: https://etherscan.io/address/0xae248d0dcc7503126744b510d9b6703f1cac8870#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell voters to vote by a direct castVote call, not a signed ballot, once their accounts take real code.
evidence_level: source
checks:
- id: bysig
  source: '0xae248d0dcc7503126744b510d9b6703f1cac8870'
  file: Governor.sol
  lines:
  - 446
  - 459
  has: address voter = ECDSA.recover(
  says: castVoteBySig takes the voter from an ECDSA signature and counts its vote
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-params
  source: '0xae248d0dcc7503126744b510d9b6703f1cac8870'
  file: Governor.sol
  line: 474
  has: address voter = ECDSA.recover(
  says: castVoteWithReasonAndParamsBySig also takes the voter from an ECDSA signature
  for:
  - justification
  - what
- id: direct
  source: '0xae248d0dcc7503126744b510d9b6703f1cac8870'
  file: Governor.sol
  lines:
  - 413
  - 416
  has: address voter = _msgSender();
  says: castVote counts the caller's own vote without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-reverts
  source: '0xae248d0dcc7503126744b510d9b6703f1cac8870'
  file: ECDSA.sol
  lines:
  - 157
  - 160
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that returns no address is an error, so the signed ballot is refused
  for:
  - what
- id: gov-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xae248d0dcc7503126744b510d9b6703f1cac8870'
  is: 0
  says: the governor holds no ETH
  for:
  - what
- id: gov-dtl
  call: '0xfd78b26d1e5fcac01ba43479a44afb69a8073716'
  fn: balanceOf(address)(uint256)
  args:
  - '0xae248d0dcc7503126744b510d9b6703f1cac8870'
  is: 0
  says: the governor holds no DTL
  for:
  - what
- id: tl-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf1b610176319992a4f89d078a6674a076bceabc8'
  is: 0
  says: the timelock holds no ETH
  for:
  - what
- id: tl-dtl
  call: '0xfd78b26d1e5fcac01ba43479a44afb69a8073716'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf1b610176319992a4f89d078a6674a076bceabc8'
  is: 0
  says: the timelock holds no DTL
  for:
  - what
- id: token
  call: '0xae248d0dcc7503126744b510d9b6703f1cac8870'
  fn: token()(address)
  is: '0xfd78b26d1e5fcac01ba43479a44afb69a8073716'
  says: the voting token is 0xfd78…3716
  for:
  - what
- id: token-symbol
  call: '0xfd78b26d1e5fcac01ba43479a44afb69a8073716'
  fn: symbol()(string)
  is: DTL
  says: the voting token's symbol is DTL
  for:
  - what
- id: timelock
  call: '0xae248d0dcc7503126744b510d9b6703f1cac8870'
  fn: timelock()(address)
  is: '0xf1b610176319992a4f89d078a6674a076bceabc8'
  says: the governor's timelock is 0xf1b6…abc8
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
- who: r-ae248d0d, the row's refuter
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
  claims: "ff3d30d9b949d75104aa81ce44a385a0bafe08dd9ab694466c84d885857953f2"
related: []
---

## What happens

This governor counts a vote cast by a direct call from the voter, or a ballot signed with ECDSA that anyone can submit. A voter whose account takes real code can no longer vote by signature; an EIP-7702 delegation keeps working. Neither it nor its timelock holds ETH or its voting token, DTL.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xae248d0dcc7503126744b510d9b6703f1cac8870#code) takes the voter from the ECDSA signature; castVote takes it from the caller.

## Reviewer notes

### Mechanism

castVoteBySig (Governor.sol 446-460) and castVoteWithReasonAndParamsBySig (465-492) set the voter to ECDSA.recover of an EIP-712 ballot; ECDSA.tryRecover returns an error for a zero result, so recover reverts. castVote (413-416), castVoteWithReason and castVoteWithReasonAndParams set the voter to msg.sender. All reach _castVote (515-536), whose only guard is that the proposal is Active (line 523); the weight is the voter's past votes in DTL at the snapshot. Under EIP-8151 a voter whose account has real code gets no address back, so the signed ballot reverts, while its direct call still counts. The governor is proposer on its timelock (3,600 s minimum delay); proposal threshold 0, quorum 4%.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signed ballots: none in the sources; the voter comes only from ECDSA.recover (lines 453, 474).
- Ruled out: a rated issue: no fixed gas amount (ECDSA.recover uses the ecrecover builtin with all gas), and no signature is stored and checked later; a ballot is counted when submitted.
- Ruled out: upgradeability: no proxy slots and no upgrade function, as the tool read; nothing to change here, the direct path already exists.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
