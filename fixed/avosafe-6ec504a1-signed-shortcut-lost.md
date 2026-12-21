---
id: avosafe-6ec504a1-signed-shortcut-lost
format: 2
title: Avocado wallet's relayed casts stop if its owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; the owner can still call cast directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x6ec504a1bf9326a0153829d5c641cf6f3d1b01e7"
  name: "AvoSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6ec504a1bf9326a0153829d5c641cf6f3d1b01e7#code
  proxy_of: "0xdf6bf33f53cc2360085d25fa9f847e2b3c0eff3a"
  copies: 6
  family: "0xd63d840b8b23e1bcb3f1f178386270ea0a076789712ddde3daaff98e5b0bec18"
  upgradeable:
  admin: "0x12b967b8b9eddb5185922375f1f7dc1f3791d9dc"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Send casts directly from the owner, instead of through the forwarder, before the owner's account takes real code.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x6ec504a1bf9326a0153829d5c641cf6f3d1b01e7'
  slot: '0x0'
  is: '0x000000000000000000000001df6bf33f53cc2360085d25fa9f847e2b3c0eff3a'
  says: the wallet's slot 0 names the AvoWallet logic 0xdf6bf33f it delegates to
  for:
  - proxy_of
  - what
- id: recover
  source: '0xdf6bf33f53cc2360085d25fa9f847e2b3c0eff3a'
  file: contracts/AvoWallet/AvoWallet.sol
  lines:
  - 457
  - 459
  has: return recoveredSigner_ == owner;
  says: a signed cast counts only if ECDSA recovers the owner
  for:
  - what
  - evidence-1
- id: forwarder-signed
  source: '0xdf6bf33f53cc2360085d25fa9f847e2b3c0eff3a'
  file: contracts/AvoWallet/AvoWallet.sol
  lines:
  - 167
  - 180
  has: if (!_verifySig(digest_, signature_)) {
  says: a cast relayed by the forwarder needs that signature
  for:
  - what
  - evidence-1
- id: owner-direct
  source: '0xdf6bf33f53cc2360085d25fa9f847e2b3c0eff3a'
  file: contracts/AvoWallet/AvoWallet.sol
  line: 183
  has: '} else if (msg.sender == owner) {'
  says: the owner can call cast itself with no signature
  for:
  - justification
  - action
  - evidence-2
- id: owner
  call: '0x6ec504a1bf9326a0153829d5c641cf6f3d1b01e7'
  fn: owner()(address)
  is: '0x12b967b8b9eddb5185922375f1f7dc1f3791d9dc'
  says: the owner is 0x12b9...d9dc
  for:
  - evidence-2
- id: owner-code
  code: '0x12b967b8b9eddb5185922375f1f7dc1f3791d9dc'
  is: empty
  says: the owner's account has no code
  for:
  - justification
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "skylenet:T-01a25b83-63cd-71c8-936a-45baeb9161e6 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Second reading: cast's forwarder branch needs an ECDSA signature recovering the stored owner with no ERC-1271 branch, and the owner's own call takes none; owner and code state re-read at the block."
  claims: "1af5457e1948ef4a064e3ce410aeb225a4b518e5c40294a155c45213e21ec77c"
related: []
---

## What happens

This Avocado wallet runs batches of calls that its owner signs and a forwarder relays, recovered with ECDSA. If the
owner's account takes real code, relayed casts stop; the owner can still call cast directly. An EIP-7702 delegation
keeps working.

## Evidence

- [cast](https://etherscan.io/address/0xdf6bf33f53cc2360085d25fa9f847e2b3c0eff3a#code) relayed by the forwarder needs an ECDSA signature that recovers the owner, with no ERC-1271 branch.
- [cast](https://etherscan.io/address/0xdf6bf33f53cc2360085d25fa9f847e2b3c0eff3a#code) sent by the owner itself needs no signature; the owner 0x12b9...d9dc is a plain account.

## Reviewer notes

### Mechanism

The address is an AvoSafe proxy whose slot 0 holds the AvoWallet logic 0xdf6bf33f. cast (lines 161-200) checks a
forwarder call's EIP-712 digest with _verifySig (lines 456-460), which compares OpenZeppelin's ECDSA.recover with
the stored owner; a call from the owner itself skips the signature (line 183). upgradeTo is onlySelf, so the owner
upgrades through cast as well. Under EIP-8151 an owner whose account has real code is not recovered, so only the
relayed, signed route is lost.

### Checks

- eth_getCode at block 26,590,000: 170 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,590,000: 0x12b967b8b9eddb5185922375f1f7dc1f3791d9dc
- Sourcify/Blockscout for 0x6ec504a1bf9326a0153829d5c641cf6f3d1b01e7: verified, name AvoSafe
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,590,000: owner 0x12b9...d9dc has no code and nonce 284; avoSafeNonce 1; nothing priced held.
- Copies: six wallets of #524 run this logic (rows 198-200 of #558, 201-203 of the next batch); the owners of 0x714de330 and 0x74fb4307 hold EIP-7702 delegations.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified logic (task #558, rows 198-200).
