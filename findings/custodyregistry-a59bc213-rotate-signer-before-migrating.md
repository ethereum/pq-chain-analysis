---
id: custodyregistry-a59bc213-rotate-signer-before-migrating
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
  address: "0xa59bc21366b4dd229353926f86f6a10c55212d36"
  name: "CustodyRegistry"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa59bc21366b4dd229353926f86f6a10c55212d36#code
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
  source: "0xa59bc21366b4dd229353926f86f6a10c55212d36"
  file: CustodyRegistry.sol
  line: 129
  has: "a = ecrecover(digest, v, r, s); if (a == address(0)) revert BadPayload();"
  says: "each committee signature is recovered with ecrecover and must match a member"
  for: [what, evidence-1, notes]
- id: hop
  source: "0xa59bc21366b4dd229353926f86f6a10c55212d36"
  file: CustodyRegistry.sol
  lines: [64, 72]
  has: "_checkQuorum(fromRoster, hopDigest(LineageHop(fromRoot, toRoot, tipEpoch, epoch)), signatures);"
  says: "a new committee needs a quorum of the present one's signatures"
  for: [what, evidence-1, justification, action, notes]
- id: birth
  source: "0xa59bc21366b4dd229353926f86f6a10c55212d36"
  file: CustodyRegistry.sol
  lines: [51, 58]
  has: "_checkQuorum(committee, certificateDigest(c), signatures);"
  says: "so does binding the key a cluster mints with"
  for: [notes]
- id: in-tip
  source: "0xa59bc21366b4dd229353926f86f6a10c55212d36"
  file: CustodyRegistry.sol
  lines: [91, 92]
  has: "if (_contains(tipRoster, node)) revert InTip();"
  says: "a member of the present committee is refused its release"
  for: [what, evidence-2, justification, notes]
- id: refused
  call: "0xa59bc21366b4dd229353926f86f6a10c55212d36"
  data: "0x1a9e6aab00000000000000000000000012be2c42cbceaba278eba5855dc01d1590fcb951"
  reverts: true
  says: "a member of the present committee is refused at the block"
  for: [what, evidence-2, notes]
- id: member
  call: "0xa59bc21366b4dd229353926f86f6a10c55212d36"
  fn: tipRoster(uint256)(address)
  args: [0]
  is: "0x12be2c42cbceaba278eba5855dc01d1590fcb951"
  says: "that account is a member of the present committee"
  for: [evidence-2, notes]
- id: member-code
  code: "0x12be2c42cbceaba278eba5855dc01d1590fcb951"
  is: empty
  says: "it is a plain account today"
  for: [notes]
- id: staking
  call: "0xa59bc21366b4dd229353926f86f6a10c55212d36"
  fn: staking()(address)
  is: "0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101"
  says: "the staking contract that holds the bonds"
  for: [evidence-3, notes]
- id: registry
  call: "0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101"
  fn: registry()(address)
  is: "0xa59bc21366b4dd229353926f86f6a10c55212d36"
  says: "the staking contract asks this registry before it returns a bond"
  for: [what, evidence-3, notes]
- id: bond
  call: "0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101"
  fn: bond()(uint256)
  is: 1000000000000000000000000
  says: "each node's bond is 1,000,000 of the staking token"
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
  note: "tools/verify_card.py, another model, from --prepare: ECDSA hop quorum needed to change the committee, checkRelease refuses present members, bond 1,000,000 and staking asks the registry; no owner/upgrade."
  claims: "60b01b36db061fb6b2857ecd9cc0ec1532042aae2fb8d2e284a60b462f369270"
related: []
---

## What happens

This registry keeps the committee of a Monero bridge. Its nodes can't take back their bonds while they sit on it, and only a quorum of the committee's own signatures, checked with ecrecover, installs a new one. Once enough members' accounts take real code, the other members' bonds lock.

## Evidence

- The [source](https://etherscan.io/address/0xa59bc21366b4dd229353926f86f6a10c55212d36#code) recovers each signature with ecrecover, and hop, the only way to a new committee, needs a quorum of them.
- [checkRelease](https://etherscan.io/address/0xa59bc21366b4dd229353926f86f6a10c55212d36#code) refuses every member of the present committee.
- The [staking contract](https://etherscan.io/address/0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101#code) holds 1,000,000 tokens per node and calls it before it pays a bond back.

## Reviewer notes

### Mechanism

hop takes the present roster, the next one and signatures over the change, and requires a quorum of the present members who still hold a bond, each recovered with ecrecover. ZFIStaking.releaseExit calls checkRelease first, which reverts for a member of the present roster and for one who left too recently. There is no owner, no upgrade and no exit by time, so a committee that can't reach its quorum stands for good: its members' bonds stay, including those of members who never touched their accounts, and birth can bind no new cluster key for the bridged token to mint with. Anyone may submit the signatures. Under the amended EIP-8151 a member whose account has real code recovers to nothing unless its own code vouched earlier in the same transaction; whoever submits loses by the failure and can't bring that about: third-party. A member with code is no worse off than the others, but the others can't repair it.

### Checks

- eth_getCode at block 26,720,000: 7,195 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,720,000: no answer
- Sourcify for 0xa59bc21366b4dd229353926f86f6a10c55212d36: verified, name CustodyRegistry
- value at block 26,720,000: 0.00 ETH + 0 priced tokens = $0
- Read in the source: every function of the registry that writes, and releaseExit, requestExit and slash in the staking contract. The registry address there is set once.
- The staking token has no price on chain, so no amount in dollars is stated.
- The bridged token that mints with this registry's keys has its own entry (contract-6a704e4c-group-schnorr-mint).

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26720000.
- 2026-12-27: filed for #5740.
