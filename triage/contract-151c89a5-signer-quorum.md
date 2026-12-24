---
id: contract-151c89a5-signer-quorum
format: 2
title: "Bridge pays withdrawals on three of five guardians' ECDSA keys"
status: candidate
severity: MEDIUM
justification: "Three forged guardian keys withdraw what the bridge holds once it is unpaused; there is no upgrade."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x151c89a5584a91d1b8369596dd4d671e2d53f833#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x5a95b0c7186fa515579358c6f3a4bfc894740552"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Keep the bridge paused and move to one that checks post-quantum guardian signatures."
evidence_level: bytecode
checks:
- id: "guardian-check"
  bytecode: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  has: "5369676e6572206e6f7420696e20677561726469616e20736574"
  says: "the code rejects a recovered signer with 'Signer not in guardian set'"
  for:
  - evidence-1
  - what
- id: "set-update"
  bytecode: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  has: "53657420494420657869737473"
  says: "the code has the guardian-set update, which refuses an existing set id ('Set ID exists')"
  for:
  - evidence-1
- id: "set-now"
  call: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  data: "0xe1a08a64"
  is: "0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000006aedc52f000000000000000000000000000000000000000000000000000000000000000500000000000000000000000056c91543de3ede09d641c5550da819a5074c6b1c000000000000000000000000d24e8166bd07a5d0f55ddaafee6326fa684633cc000000000000000000000000c3385ecf44d999ab1487f0f9d4c9c1a54de3c6b7000000000000000000000000e7eb1b934c0b85e60ccf569e8a737487496d38090000000000000000000000003bb748b97d67cf0b9251d3ee9782000a3da02ae3000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  says: "getCurrentGuardianSet returns set 1: five guardians of weight 1 and threshold 3"
  for:
  - what
- id: "paused"
  call: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  fn: "paused()(bool)"
  is: true
  says: "the contract is paused at the block"
  for:
  - what
  - justification
  - action
- id: "admin"
  call: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  fn: "admin()(address)"
  is: "0x5a95b0c7186fa515579358c6f3a4bfc894740552"
  says: "the admin is 0x5a95"
  for:
  - justification
  - action
- id: "unpause-other"
  call: "0x151c89a5584a91d1b8369596dd4d671e2d53f833"
  fn: "unpause()()"
  from: "0x56c91543de3ede09d641c5550da819a5074c6b1c"
  reverts_with: "Only admin"
  says: "an unpause call from anyone else reverts"
  for:
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-151c89a5-rotate-signer-before-migrating
---

## What happens

This bridge pays withdrawals that three of its five guardians have signed with ECDSA. It is paused at the block. Once the admin unpauses it, a quantum attacker who derives three keys can take what it holds and choose the next guardians.

## Evidence

- The [bytecode](https://etherscan.io/address/0x151c89a5584a91d1b8369596dd4d671e2d53f833#code) rejects a signer not in the guardian set; a guardian-signed function installs the next set.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. The withdrawal function (selector 0xb3d7f14f) requires the contract unpaused (slot 11, low byte) and the withdrawal id not executed, hashes the withdrawal with the Ethereum signed-message prefix and calls the internal verifier at 0x1415, which recovers each (v, r, s) with ecrecover, requires ascending signer order ('Invalid signature order') and membership in the current guardian set ('Signer not in guardian set'), and sums the guardians' weights against the stored threshold. The set update (selector 0xf4829d4a) also requires the contract unpaused, a non-empty guardian list ('No guardians'), equal lengths, a positive threshold, id equal to the current id plus one ('Invalid set ID', 'Set ID exists'), and signatures of the current set through the same verifier ('Invalid signatures'). The admin (slot 11 above the pause byte) can pause, unpause, transfer the admin role, set token support and a proof-of-work difficulty; no admin function writes the guardian set. Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is only a new deployment that users move to.

### Checks

- eth_getCode at block 26,700,000: 9,220 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,700,000: 0x5a95b0c7186fa515579358c6f3a4bfc894740552
- Sourcify and Etherscan for 0x151c89a5584a91d1b8369596dd4d671e2d53f833: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
