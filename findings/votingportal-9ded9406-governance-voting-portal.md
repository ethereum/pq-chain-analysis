---
id: votingportal-9ded9406-governance-voting-portal
format: 2
title: Forged bridge messages queue Aave governance votes on the VotingPortal
status: confirmed
severity: MEDIUM
justification: A forged hub verdict queues a proposal with fabricated vote counts; the fix is an Aave governance upgrade.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x9ded9406f088c10621be628eeff40c1df396c172"
  name: "VotingPortal"
  project: aave
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9ded9406f088c10621be628eeff40c1df396c172#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x5300a1a15135ea4dc7ad5a167152c01efc9b192a"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Have Aave governance plan post-quantum verification for the cross-chain vote path before CRQCs forge a lane committee.
evidence_level: source
checks:
- id: accept
  source: '0x9ded9406f088c10621be628eeff40c1df396c172'
  file: src/contracts/VotingPortal.sol
  lines:
  - 72
  - 83
  has: msg.sender == CROSS_CHAIN_CONTROLLER && originSender == VOTING_MACHINE && originChainId == VOTING_MACHINE_CHAIN_ID
  says: the portal accepts a message only from its cross-chain controller and only when it names the voting machine as origin
  for:
  - what
  - evidence-1
- id: queue
  source: '0x9ded9406f088c10621be628eeff40c1df396c172'
  file: src/contracts/VotingPortal.sol
  lines:
  - 89
  - 92
  has: IGovernanceCore(GOVERNANCE).queueProposal(
  says: an accepted message queues the proposal on Aave's GovernanceCore with the for and against counts it carries
  for:
  - what
  - evidence-2
  - justification
- id: voting-machine
  call: '0x9ded9406f088c10621be628eeff40c1df396c172'
  fn: VOTING_MACHINE()(address)
  is: '0x4D1863d22D0ED8579f8999388BCC833CB057C2d6'
  says: the trusted origin is the voting machine contract, baked in at deployment
  for:
  - what
  - notes
- id: owner
  call: '0x9ded9406f088c10621be628eeff40c1df396c172'
  fn: owner()(address)
  is: '0x5300A1a15135EA4dc7aD5a167152C01EFc9b192A'
  says: Aave's governance Executor owns the portal, whose only settable knob is the bridge gas limit
  for:
  - notes
- id: project
  ref: https://github.com/aave-dao/aave-delivery-infrastructure/blob/6ead2dba5030cc8f89ee6c5ccf6cc9b8d0cd03e8/README.md
  says: the portal is a.DI, Aave's delivery infrastructure
  for:
  - project
- id: vm-chain
  call: '0x9ded9406f088c10621be628eeff40c1df396c172'
  fn: VOTING_MACHINE_CHAIN_ID()(uint256)
  is: 43114
  says: the trusted origin chain is 43114, Avalanche
  for:
  - what
  - evidence-1
- id: hub
  call: '0x9ded9406f088c10621be628eeff40c1df396c172'
  fn: CROSS_CHAIN_CONTROLLER()(address)
  is: '0xed42a7d8559a463722ca4bed50e0cc05a386b0e1'
  says: only Aave's hub 0xed42a7d8 may deliver
  for:
  - what
  - evidence-1
- id: governance
  call: '0x9ded9406f088c10621be628eeff40c1df396c172'
  fn: GOVERNANCE()(address)
  is: '0x9aee0b04504cef83a65ac3f0e838d0593bcb2bc7'
  says: the portal queues on GovernanceCore 0x9aee0b04
  for:
  - what
  - evidence-2
- id: approved
  call: '0x9aee0b04504cef83a65ac3f0e838d0593bcb2bc7'
  fn: isVotingPortalApproved(address)(bool)
  args:
  - '0x9ded9406f088c10621be628eeff40c1df396c172'
  is: true
  says: GovernanceCore approves this portal, so its queue calls are taken
  for:
  - what
  - evidence-2
  - justification
  - action
- id: gas-setter
  source: '0x9ded9406f088c10621be628eeff40c1df396c172'
  file: src/contracts/VotingPortal.sol
  line: 137
  has: function setStartVotingGasLimit(uint128 gasLimit) external onlyOwner {
  says: the owner's only setter is the start-voting gas limit
  for:
  - notes
- id: address-book
  ref: https://github.com/bgd-labs/aave-address-book/blob/c0c9dadeae4927e08035b1cce8f4342bf1ecc519/src/GovernanceV3Ethereum.sol
  says: Aave's address book lists this portal as governance v3's Ethereum-Avalanche voting portal
  for:
  - project
sources:
- who: "parithosh:01a25f3a-cd7a"
  date: 2026-12-13
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a272a2-f258-70fc-b7c1-ca813ab10d10, Claude"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: receiveCrossChainMessage (72-97) trusts the hub and chain 43114 immutables and calls queueProposal on GovernanceCore, which approves this portal"
  claims: "92357bdb2dc2ae3f0ca809e1fdb6fe47f9656d99367d564d5120b21c639c6969"
related:
- crosschaincontrollerupgraderev3-ed42a7d8-operator-quorum
---

## What happens

The portal receives the vote results Aave's hub delivers and queues the proposal on GovernanceCore with the counts carried in the message. Its trust checks are immutable: only the hub may deliver, only the Avalanche voting machine may originate. Forged confirmations queue fabricated counts.

## Evidence

- [receiveCrossChainMessage](https://etherscan.io/address/0x9ded9406f088c10621be628eeff40c1df396c172#code) accepts only the hub as sender and the Avalanche voting machine as origin, then queues the proposal.
- [queueProposal](https://etherscan.io/address/0x9ded9406f088c10621be628eeff40c1df396c172#code) runs on GovernanceCore with the for and against counts from the message.

## Reviewer notes

### Mechanism

The portal is a standalone contract (no proxy): CROSS_CHAIN_CONTROLLER, GOVERNANCE, VOTING_MACHINE and VOTING_MACHINE_CHAIN_ID are deployment immutables, so nothing on the trust path is changeable. receiveCrossChainMessage (lines 72-97) checks the three immutables, decodes (proposalId, forVotes, againstVotes) and calls GovernanceCore.queueProposal; a decode failure only emits an event, so garbage messages queue nothing. The owner (Aave's governance Executor, owner() at the block) can change only the bridge gas limit (setStartVotingGasLimit, line 137). A fix therefore means the hub stops counting forged confirmations (its adapters' committees, each its own card) or a governance redeployment of this portal. The portal also sends "start voting" messages outward (forwardStartVotingMessage, line 115), but that side requires the caller to be GovernanceCore itself and holds no verdict to forge.

### Checks

- The require and queueProposal lines come from the portal's verified source; the trusted origin and owner were read on chain at block 26,590,000.

### History

- 2026-12-13: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-14: confirmed MEDIUM by a second reader; checks added for the origin chain, the hub, GovernanceCore and its approval of this portal; two line numbers in the notes corrected
