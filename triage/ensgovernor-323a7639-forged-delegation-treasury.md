---
id: ensgovernor-323a7639-forged-delegation-treasury
format: 2
title: Forged ENS delegations pass proposals that move the DAO treasury
status: candidate
severity: MEDIUM
justification: A forged delegation passes any proposal and moves the timelock's ENS and ETH; the fix is a new deployment.
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-12-14
block: 26630000
contract:
  address: "0x323a76393544d5ecca80cd6ef2a560c6a395b7e3"
  name: "ENSGovernor"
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
  usd:
  whose: operator
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move the governor and token to post-quantum signatures for votes and delegations before a CRQC can forge delegate keys.
evidence_level: source
checks:
- id: sigvote
  source: "0x323a76393544d5ecca80cd6ef2a560c6a395b7e3"
  file: "@openzeppelin/contracts/governance/Governor.sol"
  lines:
  - 291
  - 304
  has: address voter = ECDSA.recover(
  says: a signed ballot is counted for the address ECDSA.recover returns, with no ERC-1271 step
  for:
  - what
  - evidence-1
  - justification
- id: delegateby
  source: "0xc18360217d8f7ab5e7c516566761ea12ce7f9d72"
  file: "@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol"
  lines:
  - 143
  - 159
  has: address signer = ECDSA.recover(
  says: the token's signed delegation recovers the holder with ECDSA and moves their votes to the delegatee the signature names
  for:
  - what
  - evidence-1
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
  - "0xFe89cc7aBB2C4183683ab71653C4cdc9B02D44b7"
  is: 8704326596646019731884049
  says: the timelock holds 8,704,326.60 ENS, the treasury a forged delegation could steer
  for:
  - what
  - whose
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
  - "0xb8c2c29ee19d8307cb7255e1cd9cbde883a267d5"
  is: 144876408874590798839674
  says: the largest delegate held 144,876 votes at the block
  for:
  - notes
- id: top2
  call: "0xc18360217d8f7ab5e7c516566761ea12ce7f9d72"
  fn: getVotes(address)(uint256)
  args:
  - "0x5bfcb4be4d7b43437d5a0c57e908c048a4418390"
  is: 118107247342061557937200
  says: the second delegate held 118,107 votes
  for:
  - notes
sources:
- who: "skylenet:T-01a2781b-9496-77ed-8ad4-3c8820201e5c"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2781b-9496-77ed-8ad4-3c8820201e5c, Claude"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block: castVoteBySig and the token's delegateBySig recover with ECDSA only, the quorum reads 1,000,000 ENS, the top delegate holds 14.5% of it, and the escrow is the timelock's ENS."
  claims: "816ecd91030ee2bb6e7a909cf9018b3571532d2c2c1f8cea92ad5ffd3e47c459"
related:
- ensgovernor-323a7639-signed-shortcut-lost
- ensgovernor-323a7639-sender-gas-limits
---

## What happens

The governor counts a ballot the voter sends or one signed with ECDSA, and the token moves voting power on a signed message the same way. Forged delegate keys pass any proposal, and the governor then moves the timelock's 8,704,327 ENS and its ETH after the timelock's 48-hour delay.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x323a76393544d5ecca80cd6ef2a560c6a395b7e3#code) recovers the voter with ECDSA.recover, and the token's [delegateBySig](https://etherscan.io/address/0xC18360217D8F7Ab5e7c516566761ea12Ce7F9D72#code) moves votes on a signed message; the governor holds the timelock's proposer role.

## Reviewer notes

### Mechanism

The governor is a standalone OpenZeppelin Governor (no proxy) with GovernorVotesQuorumFraction(100) over a 10,000 denominator (quorum 1% of the votable supply) and GovernorTimelockControl over the timelock. castVoteBySig (Governor.sol 291-305) rebuilds the typed digest of (proposalId, support) and recovers the voter with ECDSA.recover; _castVote (313-328) takes the weight from getVotes at the vote start. castVote (public, line ~250 of the same file) is the same act from the caller. The token's delegateBySig (ERC20Votes.sol 143-159) recovers the holder with ECDSA.recover and _delegate moves their whole voting power to the delegatee the signature names.

A proposal passes with more for than against and quorum reached; the quorum at the block is 1,000,000 ENS (quorumval) and proposing needs 100,000 ENS (pthresh). The largest delegations at the block were 144,876 and 118,107 votes (top1-top2; found by a DelegateVotesChanged scan of the token over the 2.63M blocks to the pinned block, then read back at the block). Delegation is spread thin: the top delegate is 14.5% of the quorum, so forging the top ten or so delegate keys reaches it.

The escrow is the timelock's ENS (treasury check), 8,704,326.60 ENS. The timelock also held 4,499.79 ETH at the block; no check kind reads an ETH balance, so the escrow's dollar total is left open: the registry prices ENS by no feed, and the ETH feed would put the ETH alone near 6.5 million dollars at its price at the block.

### Checks

- Header facts: this address alone, at block 26,630,000; the scaffold read the name ENSGovernor from verified source, 0.00 ETH held, no proxy and no admin.
- Ruled out: an ERC-1271 step on the vote path: castVoteBySig recovers with ECDSA.recover and no isValidSignature call (Governor.sol 291-305).
- Ruled out: a canceller or veto beyond the proposer: the Governor's cancel path is the proposer or a guardian the governance itself sets; no canceller beyond the governor and timelock was read at the block.
- Ruled out: copies: the dossier lists one address for this code.
- Who can change the rules: the voting constants live in the deployed implementation's code and storage; the governor can change the quorum through its own proposal path, which an attacker who forges the delegate keys also controls. The token and governor are not proxies (the scaffold read no proxy slots), so the fix is a new deployment the DAO moves to.

### Questions

- The escrow's dollar total: no priced ENS feed, and no check kind reads the timelock's ETH balance.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26630000.
