---
id: custodyregistry-0c526f7f-rotate-signer-before-migrating
format: 2
title: Bridge nodes' bonds lock once enough of the committee's accounts take real code
status: confirmed
severity: CRITICAL
justification: "Only the committee's own signatures replace the committee, and its members get no bond back while it stands."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-27
block: 26720000
contract:
  address: "0x0c526f7fe895391e7a509b71d560d73a5c724409"
  name: "CustodyRegistry"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0c526f7fe895391e7a509b71d560d73a5c724409#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Hand the committee over to new keys before its members' accounts take real code; add an exit that needs no signatures."
evidence_level: source
checks:
- id: recover
  source: "0x0c526f7fe895391e7a509b71d560d73a5c724409"
  file: src/CustodyRegistry.sol
  lines: [182, 184]
  has: "if (signer != roster[i]) revert WrongSigner(i);"
  says: "each committee signature is recovered with ECDSA and must match a member"
  for: [what, evidence-1, notes]
- id: advance
  source: "0x0c526f7fe895391e7a509b71d560d73a5c724409"
  file: src/CustodyRegistry.sol
  lines: [126, 136]
  has: "_checkQuorum(roster, digest, step.signerBitmap, step.signatures);"
  says: "a new committee needs a quorum of the present one's signatures"
  for: [what, evidence-1, justification, action, notes]
- id: releasable
  source: "0x0c526f7fe895391e7a509b71d560d73a5c724409"
  file: src/CustodyRegistry.sol
  lines: [229, 233]
  has: "if (last == _tip.index) return false;"
  says: "a member of the present committee is not releasable"
  for: [what, evidence-2, justification, notes]
- id: refused
  call: "0x0c526f7fe895391e7a509b71d560d73a5c724409"
  fn: isReleasable(address)(bool)
  args: ["0x19c59aadb7a604707c3103d151678b9e9f54a33b"]
  is: false
  says: "this member of the present committee is refused at the block"
  for: [what, evidence-2, notes]
- id: member-code
  code: "0x19c59aadb7a604707c3103d151678b9e9f54a33b"
  is: empty
  says: "it is a plain account today"
  for: [notes]
- id: staking
  call: "0x0c526f7fe895391e7a509b71d560d73a5c724409"
  fn: staking()(address)
  is: "0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458"
  says: "the staking contract that holds the bonds"
  for: [evidence-3, notes]
- id: hold
  source: "0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458"
  file: src/ZeroFiStaking.sol
  line: 268
  has: "if (!registry.isReleasable(msg.sender)) revert RegistryHold();"
  says: "the staking contract asks this registry before it returns a bond"
  for: [what, evidence-3, notes]
- id: registry
  call: "0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458"
  fn: registry()(address)
  is: "0x0c526f7fe895391e7a509b71d560d73a5c724409"
  says: "and it is this registry it asks"
  for: [evidence-3, notes]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecrecover returns nothing for an account with real code unless that account's own code vouched earlier in the transaction"
  for: [what, justification]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2bd2a-87a0-77cf-8be7-1f4da1c4dabf, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA quorum needed for applyUpdate, isReleasable false for the present committee, staking release asks the registry; no owner, upgrade or timed exit."
  claims: "182cecde0e8c8f1c3f8fe511592dea1dead4ca93061450bc63547ec7f89ea60c"
related: []
---

## What happens

This registry keeps the committee of a Monero bridge. Its nodes can't take back their bonds while they sit on it, and only a quorum of the committee's own signatures, checked with ECDSA, installs a new one. Once enough members' accounts take real code, the other members' bonds lock.

## Evidence

- The [source](https://etherscan.io/address/0x0c526f7fe895391e7a509b71d560d73a5c724409#code) recovers each signature with ECDSA, and applyUpdate, the only way to a new committee, needs a quorum of them.
- [isReleasable](https://etherscan.io/address/0x0c526f7fe895391e7a509b71d560d73a5c724409#code) answers no for every member of the present committee.
- The [staking contract](https://etherscan.io/address/0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458#code) asks it before it pays a bond back.

## Reviewer notes

### Mechanism

applyUpdate carries steps from one roster to the next, each with signatures of the present roster, and _checkQuorum recovers each with OpenZeppelin ECDSA and requires a quorum of the members who still hold a bond. ZeroFiStaking.release reverts with RegistryHold for a member of the present roster and for one who left too recently. There is no owner, no upgrade and no exit by time, so a committee that can't reach its quorum stands for good: its members' bonds stay, including those of members who never touched their accounts, and no new cluster key can be bound. Anyone may submit the signatures. Under the amended EIP-8151 a member whose account has real code recovers to nothing unless its own code vouched earlier in the same transaction; whoever submits loses by the failure and can't bring that about: third-party. A member with code is no worse off than the others, but the others can't repair it.

### Checks

- eth_getCode at block 26,720,000: 7,345 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,720,000: no answer
- Sourcify for 0x0c526f7fe895391e7a509b71d560d73a5c724409: verified, name CustodyRegistry
- value at block 26,720,000: 0.00 ETH + 0 priced tokens = $0
- Read in the source: every function of the registry that writes, and requestExit, release and slash in the staking contract, whose registry is set once.
- Four nodes staked, all on this committee; nothing has been called since block 26,659,360.
- The staking token has no price on chain, so no amount in dollars is stated.
- The registries at 0xa59bc21366b4dd229353926f86f6a10c55212d36 and 0x655a6fe216a861ae4341b136346b540e6cd0152c are the same bridge's other versions, each with its own entry.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26720000.
- 2026-12-27: filed for #5740.
