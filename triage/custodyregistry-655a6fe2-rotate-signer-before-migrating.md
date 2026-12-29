---
id: custodyregistry-655a6fe2-rotate-signer-before-migrating
format: 2
title: Bridge nodes' bonds lock once enough of the committee's accounts take real code
status: candidate
severity: CRITICAL
justification: "Only the committee's own signatures replace the committee, and its members get no bond back while it stands."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-27
block: 26720000
contract:
  address: "0x655a6fe216a861ae4341b136346b540e6cd0152c"
  name: "CustodyRegistry"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x655a6fe216a861ae4341b136346b540e6cd0152c#code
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
  source: "0x655a6fe216a861ae4341b136346b540e6cd0152c"
  file: CustodyRegistry.sol
  line: 190
  has: "Sig.recover(digest, signatures[i]) == roster[i]) credited++;"
  says: "each committee signature is recovered with ecrecover and must match a member"
  for: [what, evidence-1, notes]
- id: hop
  source: "0x655a6fe216a861ae4341b136346b540e6cd0152c"
  file: CustodyRegistry.sol
  lines: [147, 155]
  has: "_requireQuorum(hopDigest(LineageHop(fromRoot, toRoot, tipEpoch, epoch)), fromRoster, signatures);"
  says: "a new committee needs a quorum of the present one's signatures"
  for: [what, evidence-1, justification, action, notes]
- id: birth
  source: "0x655a6fe216a861ae4341b136346b540e6cd0152c"
  file: CustodyRegistry.sol
  lines: [135, 142]
  has: "_requireQuorum(certificateDigest(cert), committee, signatures);"
  says: "so does binding the key a cluster mints with"
  for: [notes]
- id: in-tip
  source: "0x655a6fe216a861ae4341b136346b540e6cd0152c"
  file: CustodyRegistry.sol
  lines: [103, 104]
  has: "if (_member(tipRoster, node)) revert InTip();"
  says: "a member of the present committee is refused its release"
  for: [what, evidence-2, justification, notes]
- id: refused
  call: "0x655a6fe216a861ae4341b136346b540e6cd0152c"
  data: "0x1a9e6aab00000000000000000000000002048118c0a5ddf0cc4e9c2d66e2ced6f0d65354"
  reverts: true
  says: "a member of the present committee is refused at the block"
  for: [what, evidence-2, notes]
- id: member
  call: "0x655a6fe216a861ae4341b136346b540e6cd0152c"
  fn: tipRoster(uint256)(address)
  args: [0]
  is: "0x02048118c0a5ddf0cc4e9c2d66e2ced6f0d65354"
  says: "that account is a member of the present committee"
  for: [evidence-2, notes]
- id: member-code
  code: "0x02048118c0a5ddf0cc4e9c2d66e2ced6f0d65354"
  is: empty
  says: "it is a plain account today"
  for: [notes]
- id: staking
  call: "0x655a6fe216a861ae4341b136346b540e6cd0152c"
  fn: staking()(address)
  is: "0xcab94c7fa1af3276e62a65696df6df67127a116c"
  says: "the staking contract that holds the bonds"
  for: [evidence-3, notes]
- id: registry
  call: "0xcab94c7fa1af3276e62a65696df6df67127a116c"
  fn: registry()(address)
  is: "0x655a6fe216a861ae4341b136346b540e6cd0152c"
  says: "the staking contract asks this registry before it returns a bond"
  for: [what, evidence-3, notes]
- id: bond
  call: "0xcab94c7fa1af3276e62a65696df6df67127a116c"
  fn: bond()(uint256)
  is: 1000000000000000000000000
  says: "each node's bond is 1,000,000 of the staking token"
  for: [evidence-3, notes]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecrecover returns nothing for an account with real code unless that account's own code vouched earlier in the transaction"
  for: [what, justification]
- id: member-13
  call: "0x655a6fe216a861ae4341b136346b540e6cd0152c"
  fn: "tipRoster(uint256)(address)"
  args: ["12"]
  is: "0xe6ad0b37a8cb3267dab32d34ca9c78755c1d3408"
  says: "the thirteenth member of the present committee"
  for: [what, notes]
- id: member-14
  call: "0x655a6fe216a861ae4341b136346b540e6cd0152c"
  fn: "tipRoster(uint256)(address)"
  args: ["13"]
  reverts: true
  says: "there is no fourteenth"
  for: [what, notes]
- id: quorum
  call: "0x655a6fe216a861ae4341b136346b540e6cd0152c"
  fn: "quorum(uint256)(uint256)"
  args: ["13"]
  is: 9
  says: "thirteen members need nine signatures"
  for: [what, notes]
- id: no-owner
  selector: "0x655a6fe216a861ae4341b136346b540e6cd0152c"
  fn: "owner()"
  absent: true
  says: "the contract has no owner"
  for: [notes]
- id: not-a-proxy
  storage: "0x655a6fe216a861ae4341b136346b540e6cd0152c"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "no implementation is stored: it is not an EIP-1967 proxy"
  for: [notes]
- id: no-upgrade-to
  selector: "0x655a6fe216a861ae4341b136346b540e6cd0152c"
  fn: "upgradeTo(address)"
  absent: true
  says: "it has no upgradeTo function"
  for: [notes]
- id: no-upgrade-call
  selector: "0x655a6fe216a861ae4341b136346b540e6cd0152c"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "nor an upgradeToAndCall function"
  for: [notes]
- id: no-delegatecall
  bytecode: "0x655a6fe216a861ae4341b136346b540e6cd0152c"
  has: "5af4"
  absent: true
  says: "its code never hands a call over to other code (no GAS, DELEGATECALL in it)"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This registry keeps the committee of a Monero bridge. Its nodes can't take back their bonds while they sit on it, and only a quorum of the committee's own signatures, checked with ecrecover, installs a new one. Once enough members' accounts take real code, the other members' bonds lock.

## Evidence

- The [source](https://etherscan.io/address/0x655a6fe216a861ae4341b136346b540e6cd0152c#code) recovers each signature with ecrecover, and hop, the only way to a new committee, needs a quorum of them.
- [checkRelease](https://etherscan.io/address/0x655a6fe216a861ae4341b136346b540e6cd0152c#code) refuses every member of the present committee.
- The [staking contract](https://etherscan.io/address/0xcab94c7fa1af3276e62a65696df6df67127a116c#code) holds 1,000,000 tokens per node and calls it before it pays a bond back.

## Reviewer notes

### Mechanism

hop takes the present roster, the next one and signatures over the change, and requires a quorum of the present members who still hold a bond, each recovered with ecrecover. ZFIStaking.releaseExit calls checkRelease first, which reverts for a member of the present roster and for one who left too recently. There is no owner, no upgrade and no exit by time, so a committee that can't reach its quorum stands for good: its members' bonds stay, including those of members who never touched their accounts, and birth can bind no new cluster key for the bridged token to mint with. Anyone may submit the signatures. Under the amended EIP-8151 a member whose account has real code recovers to nothing unless its own code vouched earlier in the same transaction; whoever submits loses by the failure and can't bring that about: third-party. A member with code is no worse off than the others, but the others can't repair it.

### Checks

- eth_getCode at block 26,720,000: 7,407 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,720,000: no answer
- Sourcify for 0x655a6fe216a861ae4341b136346b540e6cd0152c: verified, name CustodyRegistry
- value at block 26,720,000: 0.00 ETH + 0 priced tokens = $0
- Read in the source: every function of the registry that writes, and releaseExit, requestExit and slash in the staking contract. The registry address there is set once.
- The staking token has no price on chain, so no amount in dollars is stated.
- This is a later version of the registry at 0xa59bc21366b4dd229353926f86f6a10c55212d36, which has its own entry.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26720000.
- 2026-12-27: filed for #5740; skylenet named it there too.
- 2026-12-28: the committee's size and quorum are now read; a line on use that no check showed is dropped (#6034).
- 2026-12-29: checks added that it has no owner, no proxy and no upgrade (batch 28, #6034).
