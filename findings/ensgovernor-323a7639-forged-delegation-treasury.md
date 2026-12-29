---
id: ensgovernor-323a7639-forged-delegation-treasury
format: 2
title: Forged ENS delegations pass proposals that move the DAO treasury
status: confirmed
severity: MEDIUM
justification: A forged delegation passes any proposal and moves the timelock's ENS and ETH; the fix is a new deployment.
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-12-14
block: 26630000
contract:
  address: "0x323a76393544d5ecca80cd6ef2a560c6a395b7e3"
  name: ENSGovernor
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x323a76393544d5ecca80cd6ef2a560c6a395b7e3#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 8924571
  whose: operator
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Give the proposer role to a new governor that counts ENS locked in an escrow taking no ECDSA signatures, and take it from this one."
evidence_level: source
checks:
- id: sigvote
  source: "0x323a76393544d5ecca80cd6ef2a560c6a395b7e3"
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 291
  - 304
  has: address voter = ECDSA.recover(
  says: a signed ballot is counted for the address ECDSA.recover returns, with no ERC-1271 step
  for:
  - what
  - evidence-1
  - justification
  - action
- id: delegateby
  source: "0xc18360217d8f7ab5e7c516566761ea12ce7f9d72"
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 143
  - 159
  has: address signer = ECDSA.recover(
  says: the token's signed delegation recovers the holder with ECDSA and moves their votes to the delegatee the signature names
  for:
  - what
  - evidence-1
  - action
- id: quorums
  source: "0x323a76393544d5ecca80cd6ef2a560c6a395b7e3"
  file: contracts/ENSGovernor.sol
  line: 15
  has: GovernorVotesQuorumFraction(100) // 1%
  says: the quorum is 1% of the votable supply
  for:
  - what
- id: queue
  source: "0x323a76393544d5ecca80cd6ef2a560c6a395b7e3"
  file: contracts/ENSGovernor.sol
  lines:
  - 55
  - 62
  has: override(Governor, GovernorTimelockControl)
  says: proposals queue and execute through the timelock controller
  for:
  - what
- id: proposer
  call: "0xfe89cc7abb2c4183683ab71653c4cdc9b02d44b7"
  fn: hasRole(bytes32,address)(bool)
  args:
  - "0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1"
  - "0x323a76393544d5ecca80cd6ef2a560c6a395b7e3"
  is: true
  says: the governor holds the timelock's proposer role, so its proposals reach the treasury
  for:
  - what
  - whose
- id: tldelay
  call: "0xfe89cc7abb2c4183683ab71653c4cdc9b02d44b7"
  fn: getMinDelay()(uint256)
  is: 172800
  says: the timelock's minimum delay is 48 hours
  for:
  - notes
- id: treasury
  call: "0xc18360217d8f7ab5e7c516566761ea12ce7f9d72"
  fn: balanceOf(address)(uint256)
  args:
  - "0xfe89cc7abb2c4183683ab71653c4cdc9b02d44b7"
  is: 8704326596646019731884049
  says: the timelock holds 8,704,326.60 ENS, the treasury a forged delegation could steer
  for:
  - what
  - whose
  - notes
- id: quorumval
  call: "0x323a76393544d5ecca80cd6ef2a560c6a395b7e3"
  fn: quorum(uint256)(uint256)
  args:
  - 26613760
  is: 1000000000000000000000000
  says: the quorum is 1,000,000 ENS of votes for at the block
  for:
  - notes
- id: pthresh
  call: "0x323a76393544d5ecca80cd6ef2a560c6a395b7e3"
  fn: proposalThreshold()(uint256)
  is: 100000000000000000000000
  says: proposing needs 100,000 ENS of voting power
  for:
  - notes
- id: top1
  call: "0xc18360217d8f7ab5e7c516566761ea12ce7f9d72"
  fn: getVotes(address)(uint256)
  args:
  - "0x89ede5cbe53473a64d6c8df14176a0d658daaedc"
  is: 214226790278025843468446
  says: a delegate held 214,227 votes at the block
  for:
  - what
  - notes
- id: code1
  code: "0x89ede5cbe53473a64d6c8df14176a0d658daaedc"
  is: empty
  says: that delegate is an account without code, so its key signs its ballots
  for:
  - what
  - notes
- id: top2
  call: "0xc18360217d8f7ab5e7c516566761ea12ce7f9d72"
  fn: getVotes(address)(uint256)
  args:
  - "0xfc3d1c09509c4b03670570b5da83ac54996b868a"
  is: 200000000000000000000000
  says: a delegate held 200,000 votes at the block
  for:
  - what
  - notes
- id: code2
  code: "0xfc3d1c09509c4b03670570b5da83ac54996b868a"
  is: empty
  says: that delegate is an account without code, so its key signs its ballots
  for:
  - what
  - notes
- id: top3
  call: "0xc18360217d8f7ab5e7c516566761ea12ce7f9d72"
  fn: getVotes(address)(uint256)
  args:
  - "0x866b3c4994e1416b7c738b9818b31dc246b95eee"
  is: 190754828591666414494411
  says: a delegate held 190,755 votes at the block
  for:
  - what
  - notes
- id: code3
  code: "0x866b3c4994e1416b7c738b9818b31dc246b95eee"
  is: empty
  says: that delegate is an account without code, so its key signs its ballots
  for:
  - what
  - notes
- id: top4
  call: "0xc18360217d8f7ab5e7c516566761ea12ce7f9d72"
  fn: getVotes(address)(uint256)
  args:
  - "0xd5d171a9aa125af13216c3213b5a9fc793fccf2c"
  is: 179935154740449743363419
  says: a delegate held 179,935 votes at the block
  for:
  - what
  - notes
- id: code4
  code: "0xd5d171a9aa125af13216c3213b5a9fc793fccf2c"
  is: empty
  says: that delegate is an account without code, so its key signs its ballots
  for:
  - what
  - notes
- id: top5
  call: "0xc18360217d8f7ab5e7c516566761ea12ce7f9d72"
  fn: getVotes(address)(uint256)
  args:
  - "0xb8c2c29ee19d8307cb7255e1cd9cbde883a267d5"
  is: 144876408874590798839674
  says: a delegate held 144,876 votes at the block
  for:
  - what
  - notes
- id: code5
  code: "0xb8c2c29ee19d8307cb7255e1cd9cbde883a267d5"
  is: empty
  says: that delegate is an account without code, so its key signs its ballots
  for:
  - what
  - notes
- id: top6
  call: "0xc18360217d8f7ab5e7c516566761ea12ce7f9d72"
  fn: getVotes(address)(uint256)
  args:
  - "0x534631bcf33bdb069fb20a93d2fdb9e4d4dd42cf"
  is: 138224909809861166672132
  says: a delegate held 138,225 votes at the block
  for:
  - what
  - notes
- id: code6
  code: "0x534631bcf33bdb069fb20a93d2fdb9e4d4dd42cf"
  is: empty
  says: that delegate is an account without code, so its key signs its ballots
  for:
  - what
  - notes
- id: tl-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0xfe89cc7abb2c4183683ab71653c4cdc9b02d44b7"
  is: 4499789518485555923108
  says: the timelock holds 4,499.79 ETH
  for:
  - what
  - whose
  - notes
- id: tl-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args:
  - "0xfe89cc7abb2c4183683ab71653c4cdc9b02d44b7"
  is: 2435008157713
  says: the timelock holds 2,435,008.16 USDC
  for:
  - what
  - whose
  - notes
- id: ethprice
  call: "0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419"
  fn: latestAnswer()(int256)
  is: 144219255059
  says: the ETH / USD feed answers 1,442.19 at the block
  for:
  - notes
- id: council-exp
  call: "0xb8fa0ce3f91f41c5292d07475b445c35ddf63ee0"
  fn: expiration()(uint256)
  is: 1784919179
  says: the Security Council's veto expired at timestamp 1,784,919,179 (July 2026), before the block
  for:
  - notes
- id: council-role
  call: "0xfe89cc7abb2c4183683ab71653c4cdc9b02d44b7"
  fn: hasRole(bytes32,address)(bool)
  args:
  - "0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1"
  - "0xb8fa0ce3f91f41c5292d07475b445c35ddf63ee0"
  is: false
  says: the Security Council no longer holds the timelock's proposer role, through which it could cancel
  for:
  - notes
- id: tl-cancel
  source: "0xfe89cc7abb2c4183683ab71653c4cdc9b02d44b7"
  file: '@openzeppelin/contracts/governance/TimelockController.sol'
  line: 247
  has: function cancel(bytes32 id) public virtual onlyRole(PROPOSER_ROLE)
  says: only a holder of the proposer role can cancel a queued operation
  for:
  - notes
- id: gov-cancel
  source: "0x323a76393544d5ecca80cd6ef2a560c6a395b7e3"
  file: contracts/ENSGovernor.sol
  line: 79
  has: function _cancel(
  says: the governor cancels only internally; it has no public cancel
  for:
  - notes
- id: fix-grant
  call: "0xfe89cc7abb2c4183683ab71653c4cdc9b02d44b7"
  data: "0x2f2ff15db09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc10000000000000000000000000000000000000000000000000000000000000abc"
  from: "0xfe89cc7abb2c4183683ab71653c4cdc9b02d44b7"
  is: "0x"
  says: "called by the timelock itself, as a passed proposal does, another governor gets the proposer role"
  for: [action, justification, notes]
- id: fix-revoke
  call: "0xfe89cc7abb2c4183683ab71653c4cdc9b02d44b7"
  data: "0xd547741fb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1000000000000000000000000323a76393544d5ecca80cd6ef2a560c6a395b7e3"
  from: "0xfe89cc7abb2c4183683ab71653c4cdc9b02d44b7"
  is: "0x"
  says: "and this governor loses it"
  for: [action, justification, notes]
- id: fix-other
  call: "0xfe89cc7abb2c4183683ab71653c4cdc9b02d44b7"
  data: "0xd547741fb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1000000000000000000000000323a76393544d5ecca80cd6ef2a560c6a395b7e3"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same change from another account is refused"
  for: [notes]
- id: ens-fixed
  selector: "0xc18360217d8f7ab5e7c516566761ea12ce7f9d72"
  fn: "upgradeTo(address)"
  absent: true
  says: "the ENS token has no upgrade function, so its delegateBySig stays as it is"
  for: [action, notes]
- id: ens-slot
  storage: "0xc18360217d8f7ab5e7c516566761ea12ce7f9d72"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "nor does it name an implementation: it is no proxy"
  for: [action, notes]
- id: fix-executor
  call: "0xfe89cc7abb2c4183683ab71653c4cdc9b02d44b7"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0x0000000000000000000000000000000000000000"]
  is: true
  says: "the timelock's executor role is open to anyone, so a proposal the governor queued runs after the delay"
  for: [action, justification, notes]
sources:
- who: skylenet:T-01a2781b-9496-77ed-8ad4-3c8820201e5c
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: skylenet:T-01a2781b-9496-77ed-8ad4-3c8820201e5c, Claude
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: 'tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block: castVoteBySig and the token''s delegateBySig recover with ECDSA only, the quorum reads 1,000,000 ENS, the top delegate holds 14.5% of it, and the escrow is the timelock''s ENS.'
  claims: 816ecd91030ee2bb6e7a909cf9018b3571532d2c2c1f8cea92ad5ffd3e47c459
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig (Governor.sol 291-304) and delegateBySig (ERC20Votes.sol 143-159) use ECDSA only; six codeless delegates hold 1,068,018 votes over the 1M quorum; governor is timelock proposer"
  claims: "2535a0b14d330e6ba55c8d66a14c49579f444c27a3295963c678a01c6231b34d"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The fix, a new governor given the proposer role and this one revoked, runs from the timelock (fix-grant, fix-revoke; refused for others); executor open. usd 8,924,571 matches the feed and USDC."
  claims: "9e4a0c9a32245eb95dcbf813544bb8743aa3e8d28cbbc96f747915496b2214b4"
related:
- ensgovernor-323a7639-signed-shortcut-lost
- ensgovernor-323a7639-sender-gas-limits
---

## What happens

The governor counts a ballot the voter sends or one signed with ECDSA, and the token moves voting power on a signed message the same way. Forged keys of six delegates reach the quorum, so a proposal passes unless more votes oppose it, and moves the timelock's 8,704,327 ENS, 4,500 ETH and 2.4M USDC.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x323a76393544d5ecca80cd6ef2a560c6a395b7e3#code) recovers the voter with ECDSA.recover, and the token's [delegateBySig](https://etherscan.io/address/0xC18360217D8F7Ab5e7c516566761ea12Ce7F9D72#code) moves votes on a signed message; the governor holds the timelock's proposer role.

## Reviewer notes

### Mechanism

The governor is a standalone OpenZeppelin Governor (no proxy) with a quorum of 1% of the votable supply and GovernorTimelockControl over the timelock. castVoteBySig (Governor.sol 291-305) recovers the voter with ECDSA.recover; _castVote (313-328) takes the weight from getVotes at the vote start. The token's delegateBySig (ERC20Votes.sol 143-159) recovers the holder with ECDSA.recover and _delegate moves their whole voting power to the delegatee the signature names.

A proposal passes when its votes for reach the quorum and exceed the votes against; the quorum at the block is 1,000,000 ENS (quorumval) and proposing needs 100,000 ENS (pthresh). Six delegates, each an account without code, held 1,068,018 votes together at the block (top1-top6, code1-code6), above the quorum, and any of them can propose. Forging those six keys passes a proposal that fewer votes oppose.

The escrow is what the timelock holds in ETH and priced tokens: 4,499.79 ETH at 1,442.19 (tl-eth, ethprice) and 2,435,008.16 USDC counted at one dollar (tl-usdc), 8,924,571 dollars. Its 8,704,326.60 ENS (treasury) is on top and unpriced: the registry has no ENS feed.
### Checks

- Header facts: this address alone, at block 26,630,000.
- Ruled out: an ERC-1271 step on the vote path: castVoteBySig recovers with ECDSA.recover alone (Governor.sol 291-305).
- Ruled out: a veto: the governor has no public cancel (gov-cancel), and the timelock cancels only for a proposer-role holder (tl-cancel). The Security Council's veto went through that role; it expired in July 2026 (council-exp) and the council no longer holds the role (council-role).
- The delegates come from the token's DelegateVotesChanged history, each read back at the block.
- Who can change the rules: the governor itself, by a proposal, which a forger of the delegate keys also controls. Neither the governor nor the token is a proxy, so the fix is a new governor. The timelock gives it the proposer role and takes that from this one (fix-grant, fix-revoke). The token's delegateBySig stays forgeable, so the new governor can't read votes from the token. It can count ENS that holders lock in a new vote escrow, where ballots and delegations are direct calls or post-quantum signatures. Who acts: ENS voters, through a proposal this governor queues (proposer) and anyone executes (fix-executor).

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26630000.
- 2026-12-15: second reading (casparschwa): the delegate figures corrected from getVotes at the block (four delegates held more than the earlier largest), the escrow priced from the timelock's ETH and USDC, the lapsed Security Council veto recorded; question settled.
- 2026-12-28: the action no longer asks to change the ENS token, which has no upgrade path; the timelock's change of proposer simulated (#6124). MEDIUM kept.
- 2026-12-28: step 7: the action names the votes the new governor counts, and the open executor role is checked (#6194).
