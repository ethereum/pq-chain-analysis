---
id: contract-eb8be1b1-rotate-signer-before-migrating
format: 2
title: Launch factory's signed launches stop if its signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; that key also owns the upgrade and can act first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xeb8be1b1e8982b23dfcc58fd4a18dc5380cfc378"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xeb8be1b1e8982b23dfcc58fd4a18dc5380cfc378#code
  proxy_of: "0x1ee3c6ec591f59d9c8ad0b1536918508d9d002a1"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x241966a3d309e06733cf29b6f8aff713bce18b0c"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Upgrade to logic that trusts another launch signer before the current signer's account takes real code.
evidence_level: trace
checks:
- id: impl-slot
  storage: '0xeb8be1b1e8982b23dfcc58fd4a18dc5380cfc378'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001ee3c6ec591f59d9c8ad0b1536918508d9d002a1'
  says: the EIP-1967 slot names the logic 0x1ee3c6ec
  for:
  - what
- id: signer-slot
  storage: '0xeb8be1b1e8982b23dfcc58fd4a18dc5380cfc378'
  slot: '0x6'
  is: '0x0000000000000000000000004cc50fe62d4ae2d76572778aa9e5573dd95b0f98'
  says: the factory stores the key 0x4cc5...0f98
  for:
  - what
  - evidence-1
- id: launch-tx
  tx: '0x6f4c76e2932db7fde81da2530edc79eebe6ce214fd0d1e08639668cea2259cc5'
  to: '0xeb8be1b1e8982b23dfcc58fd4a18dc5380cfc378'
  ok: true
  says: a launch through 0x15461639 succeeded; its trace recovers 0x4cc5...0f98 with ecrecover, then calls the token, fee and revenue deployers
  for:
  - what
  - evidence-1
- id: no-1271
  bytecode: '0x1ee3c6ec591f59d9c8ad0b1536918508d9d002a1'
  has: 631626ba7e
  absent: true
  says: the logic never calls isValidSignature, so the check is ECDSA only
  for:
  - what
- id: admin-slot
  storage: '0xeb8be1b1e8982b23dfcc58fd4a18dc5380cfc378'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000241966a3d309e06733cf29b6f8aff713bce18b0c'
  says: the proxy's admin is the ProxyAdmin 0x2419...8b0c
  for:
  - admin
  - evidence-2
- id: admin-owner
  call: '0x241966a3d309e06733cf29b6f8aff713bce18b0c'
  fn: owner()(address)
  is: '0x4cc50fe62d4ae2d76572778aa9e5573dd95b0f98'
  says: the same key 0x4cc5...0f98 owns the ProxyAdmin
  for:
  - justification
  - evidence-2
- id: upgrade-owner
  call: '0x241966a3d309e06733cf29b6f8aff713bce18b0c'
  fn: upgradeAndCall(address,address,bytes)()
  args:
  - '0xeb8be1b1e8982b23dfcc58fd4a18dc5380cfc378'
  - '0x1ee3c6ec591f59d9c8ad0b1536918508d9d002a1'
  - 0x
  from: '0x4cc50fe62d4ae2d76572778aa9e5573dd95b0f98'
  is: []
  says: that key can upgrade the factory by a direct call
  for:
  - justification
  - action
  - evidence-2
- id: signer-code
  code: '0x4cc50fe62d4ae2d76572778aa9e5573dd95b0f98'
  is: empty
  says: the key's account has no code today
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
  note: "tools/verify_card.py, another model, from --prepare: Launch selector 0x15461639 recovers the slot-6 key and the same key owns the ProxyAdmin; a trace shows a launch recovering it live. Claims match checks."
  claims: "c06414584542ad36611c42b617e72b9013a78aebc774bf732f8be4f84f74b452"
related: []
---

## What happens

This factory launches projects (token, fee and revenue contracts) only with an ECDSA signature of one stored key.
If that key's account takes real code, launches stop until the factory is upgraded; the same key owns the upgrade.
An EIP-7702 delegation keeps working.

## Evidence

- A [launch](https://etherscan.io/tx/0x6f4c76e2932db7fde81da2530edc79eebe6ce214fd0d1e08639668cea2259cc5) recovers the stored key 0x4cc5...0f98 with ecrecover before it deploys the project.
- The same key owns the [proxy admin](https://etherscan.io/address/0x241966a3d309e06733cf29b6f8aff713bce18b0c#code) and can upgrade the factory directly.

## Reviewer notes

### Mechanism

The address is a transparent proxy for unverified logic 0x1ee3c6ec, administered by ProxyAdmin 0x241966a3.
Selector 0x15461639 recovers a signer with ecrecover, compares it with the key stored in slot 6 (slot 5 holds the
same address), then calls the token, fee, dividend and revenue deployers. No setter for the key exists besides
initialize; upgradeAndCall on the ProxyAdmin answers its owner, the same key. Under EIP-8151 a key whose account
has real code is not recovered.

### Checks

- eth_getCode at block 26,590,000: 813 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x1ee3c6ec591f59d9c8ad0b1536918508d9d002a1
- EIP-1967 admin slot at block 26,590,000: 0x241966a3d309e06733cf29b6f8aff713bce18b0c
- Sourcify/Blockscout for 0xeb8be1b1e8982b23dfcc58fd4a18dc5380cfc378: not verified
- Sourcify/Blockscout for 0x1ee3c6ec591f59d9c8ad0b1536918508d9d002a1: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,590,000: holds nothing priced; key 0x4cc5...0f98 has no code and nonce 48.
- Read from the callTracer trace of 0x6f4c76e2 and the decompiled logic; the decompiled code is not added under code/.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from bytecode and a trace (task #558, row 107).
