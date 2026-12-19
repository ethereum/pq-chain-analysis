---
id: contract-3114e048-rotate-signer-before-migrating
format: 2
title: Orbit receipt deposits stop if the deposit authorizer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the authorizer moves its account to real code; the owner can change the contract first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x3114e048fc91f4fa6e82f2153825b3918d22ff6c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3114e048fc91f4fa6e82f2153825b3918d22ff6c#code
  proxy_of: "0x04bdcde0ce5cf169ea1191abac95e36e12f1b79f"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x63885952c0f88ff6b3cf56944d39170107dfd20e"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Replace the deposit authorizer, by a configuration change or an upgrade, before its account takes real code.
evidence_level: trace
checks:
- id: impl-slot
  storage: '0x3114e048fc91f4fa6e82f2153825b3918d22ff6c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000004bdcde0ce5cf169ea1191abac95e36e12f1b79f'
  says: the contract's EIP-1967 slot names the logic 0x04bdcde0
  for:
  - what
- id: authorizer
  call: '0x3114e048fc91f4fa6e82f2153825b3918d22ff6c'
  fn: depositAuthorizer()(address)
  is: '0x0d5389c43fe2f77278d836949f770b63ba65be36'
  says: the contract stores one deposit authorizer, 0x0d53...be36
  for:
  - what
  - evidence-1
- id: authorizer-code
  code: '0x0d5389c43fe2f77278d836949f770b63ba65be36'
  is: empty
  says: the authorizer is a plain account today
  for:
  - justification
- id: authorizer-slot
  storage: '0x3114e048fc91f4fa6e82f2153825b3918d22ff6c'
  slot: '0x06'
  is: '0x0000000000000000000000000d5389c43fe2f77278d836949f770b63ba65be36'
  says: slot 6, the field the apply step writes, holds the deposit authorizer
  for:
  - notes
- id: owner-gate
  call: '0x3114e048fc91f4fa6e82f2153825b3918d22ff6c'
  fn: proposeUpgrade(address,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0x30cd7471'
  says: the upgrade entry rejects a stranger with NotOwner
  for:
  - upgradeable
  - action
- id: apply-gate
  call: '0x3114e048fc91f4fa6e82f2153825b3918d22ff6c'
  data: '0x837247e2000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000069434400000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0x30cd7471'
  says: the configuration apply entry rejects a stranger with NotOwner
  for:
  - notes
- id: deposit-selector
  bytecode: '0x04bdcde0ce5cf169ea1191abac95e36e12f1b79f'
  has: 6332ffbc22
  says: the logic has the signed deposit entry 0x32ffbc22
  for:
  - what
- id: deposit-tx
  tx: '0x7f109638f59c2fa8e7b518da640add3025e43f870cdc57166de6157cd1adce1d'
  to: '0x3114e048fc91f4fa6e82f2153825b3918d22ff6c'
  ok: true
  says: a deposit through 0x32ffbc22 succeeded; its trace recovers 0x0d53...be36 with ecrecover, then pulls USDT
  for:
  - what
  - evidence-1
- id: name
  call: '0x3114e048fc91f4fa6e82f2153825b3918d22ff6c'
  fn: name()(string)
  is: Orbit Position Receipt
  says: the contract is the Orbit Position Receipt token
  for:
  - what
- id: owner
  call: '0x3114e048fc91f4fa6e82f2153825b3918d22ff6c'
  fn: owner()(address)
  is: '0x63885952c0f88ff6b3cf56944d39170107dfd20e'
  says: the owner is 0x6388...d20e
  for:
  - evidence-2
  - action
- id: upgrade-fn
  selector: '0x04bdcde0ce5cf169ea1191abac95e36e12f1b79f'
  fn: proposeUpgrade(address,bytes32,bytes32)
  says: the logic has an owner upgrade path, proposeUpgrade
  for:
  - upgradeable
  - action
  - evidence-2
- id: config-delay
  call: '0x3114e048fc91f4fa6e82f2153825b3918d22ff6c'
  fn: CONFIG_DELAY()(uint256)
  is: 172800
  says: configuration changes wait 48 hours
  for:
  - justification
  - action
  - evidence-2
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
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Upgrade and configuration paths read from bytecode and probes: both owner-gated, apply writes the authorizer slot; card matches."
  claims: "c10c39cca8da4f41ba7c7c225803662068e8897cca412a20806bde4f4a3eb8a0"
related: []
---

## What happens

This receipt token takes USDT deposits that a stored deposit authorizer approves with an ECDSA signature. If the
authorizer's account takes real code, new deposits stop until the owner replaces it. An EIP-7702 delegation keeps
working.

## Evidence

- A [deposit](https://etherscan.io/tx/0x7f109638f59c2fa8e7b518da640add3025e43f870cdc57166de6157cd1adce1d) recovers the authorizer 0x0d53...be36 with ecrecover before it pulls USDT.
- The [contract's code](https://etherscan.io/address/0x3114e048fc91f4fa6e82f2153825b3918d22ff6c#code) lets its owner 0x6388...d20e change its configuration after 48 hours, or propose an upgrade.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy for unverified logic 0x04bdcde0. Selector 0x32ffbc22 recovers a signer with
ecrecover and compares it with depositAuthorizer, then pulls USDT from the depositor with transferFrom. The owner
changes the configuration in two stages: a propose entry (0x07a43a83) stores a hash of the new configuration and a
ready time, and an apply entry (0x837247e2) runs 48 hours later (CONFIG_DELAY, 0x02a300 in the code) and writes the
configuration fields, among them slot 6, which holds the deposit authorizer. Both entries are owner-only (a stranger
call reverts NotOwner) and both require the contract's deposit-pause flag set first; the owner sets that flag with
setPauses (0x6426be48, emits PausesChanged). Nothing is staged today. The owner also stages upgrades with
proposeUpgrade, an owner-only staged upgrade of the same 48-hour shape. Under EIP-8151 an authorizer whose account
has real code is not recovered.

### Checks

- eth_getCode at block 26,590,000: 134 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x04bdcde0ce5cf169ea1191abac95e36e12f1b79f
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: 0x63885952c0f88ff6b3cf56944d39170107dfd20e
- Sourcify/Blockscout for 0x3114e048fc91f4fa6e82f2153825b3918d22ff6c: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x04bdcde0ce5cf169ea1191abac95e36e12f1b79f: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,590,000: deposits not paused, authorizationModel 2; authorizer has no code.
- Read from the callTracer trace of 0x7f109638 and the decompiled logic; the decompiled code is not added under code/.
- Disassembled the logic's runtime code: the apply entry 0x837247e2 SSTOREs slots 8-11 from its configuration tuple, then slot 6 from its last address argument, clears slots 12 and 13 (pending hash, ready time) and emits a configuration event (topic0 0xa6eea6c1...); the propose entry 0x07a43a83 stores the pending hash (slot 12) and ready time (slot 13) 0x02a300 seconds out. The 48 hours matches the CONFIG_DELAY getter.
- debug_traceCall of propose 0x07a43a83 from the owner at block 26,590,000 reverts InvalidState (0xbaf3f0f7) on the deposit-pause byte (byte 21 of the packed pause slot) being zero; storage slot 6 read at the same block: 0x0d5389c4...be36, equal to depositAuthorizer().

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from bytecode and a trace (task #558, row 179).
- 2026-12-10: confirmed on a second reading; read the upgrade and configuration paths from the bytecode and probes at block 26590000, and answered both questions (task #849).
