---
id: contract-ffbc5ae4-signed-shortcut-lost
format: 2
title: Work key's signed wallet binding needs ERC-1271 once its account has code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a key moves to real code; the key can still approve its binding by calling directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xffbc5ae49541ae5404c85c7ecdc9e68e9655e87e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xffbc5ae49541ae5404c85c7ecdc9e68e9655e87e#code
  proxy_of: "0xeddabd11a08efc653244498017d21ffbcd8ad402"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x4841eb2b445e1ee2da4d88756f3a08f24f33376f"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Approve bindings by calling from the key's own account once it has real code, or give that code an ERC-1271 answer.
evidence_level: bytecode
checks:
- id: order
  bytecode: '0xeddabd11a08efc653244498017d21ffbcd8ad402'
  has: 5b825115610d7d57610cd7838361109d565b506004811015610d6957159081610d53575b50610d4b57803b15159182610d0057
  says: the signature routine accepts an empty signature from the caller, else tries ECDSA, and only on a mismatch checks for code
  for:
  - what
  - evidence-1
  - justification
- id: erc1271
  bytecode: '0xeddabd11a08efc653244498017d21ffbcd8ad402'
  has: 630b135d3f60e11b
  says: the routine builds the isValidSignature selector for a signer with code
  for:
  - what
  - evidence-1
- id: workkey-str
  bytecode: '0xeddabd11a08efc653244498017d21ffbcd8ad402'
  has: 506179546f3a206e6f74207369676e65642062792074686520776f726b206b65
  says: "the logic rejects a binding with 'PayTo: not signed by the work key'"
  for:
  - what
- id: direct-key
  call: '0xffbc5ae49541ae5404c85c7ecdc9e68e9655e87e'
  data: '0x437d46b700000000000000000000000011111111111111111111111111111111111111110000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'PayTo: not accepted by the wallet'
  says: called by the key itself with no signature, the binding passes the key check and stops only at the wallet's acceptance
  for:
  - what
  - evidence-2
  - justification
  - action
- id: direct-other
  call: '0xffbc5ae49541ae5404c85c7ecdc9e68e9655e87e'
  data: '0x437d46b700000000000000000000000011111111111111111111111111111111111111110000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'PayTo: not signed by the work key or the current wallet'
  says: the same call from another address fails the key check
  for:
  - evidence-2
- id: bind-event
  bytecode: '0xeddabd11a08efc653244498017d21ffbcd8ad402'
  has: a9c9f9677a5e609df40ea9867c34a397da26ef6c5fd01bbab0f629adb2e43137
  says: the logic holds the topic of the event that both binding paths emit after they store a binding
  for:
  - notes
- id: no-code-before
  code: '0xffbc5ae49541ae5404c85c7ecdc9e68e9655e87e'
  at: 26500000
  is: empty
  says: the registry had no code at block 26,500,000
  for:
  - notes
- id: no-binding
  logs: '0xffbc5ae49541ae5404c85c7ecdc9e68e9655e87e'
  topic: '0xa9c9f9677a5e609df40ea9867c34a397da26ef6c5fd01bbab0f629adb2e43137'
  from: 26500000
  count: 0
  says: no binding was made from before the registry existed to the block
  for:
  - notes
sources:
- who: "parithosh:01a257b2-5531 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25f62-29b9-7341-9ed1-802fd8536ac0, Z.ai GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: All claims settled by the brief's checks: order+erc1271 confirm ECDSA tried before any code check with ERC-1271 fallback; direct-key/direct-other confirm the direct call from the key survives."
  claims: "06484ce42b81b915ef588ff56f3b6cf8fd4959e59c617e6af00aa7e03aa72a5d"
related: []
---

## What happens

This DinePayTo registry binds a work key to the wallet it is paid to. The key approves by signature, checked with ECDSA before any code check, or by calling itself. If the key's account takes real code, its signature counts only if that code answers ERC-1271; calling directly still works.

## Evidence

- The [registry logic](https://etherscan.io/address/0xeddabd11a08efc653244498017d21ffbcd8ad402#code) tries ECDSA first and asks a signer with code through ERC-1271 only after a mismatch.
- A binding [called](https://etherscan.io/address/0xffbc5ae49541ae5404c85c7ecdc9e68e9655e87e) by the key itself with no signature passes the key check; from another address it fails.

## Reviewer notes

### Mechanism

The proxy runs unverified logic 0xeddabd11 (heimdall 0.9.2 disassembly). Its one signature routine (pc 0xcc6) returns signer == caller for an empty signature; otherwise it recovers with ECDSA (OpenZeppelin tryRecover, pc 0x111d) and, if the result is not the signer, checks the signer's code and calls isValidSignature (pc 0xd32). Today a key whose account has code still passes by ECDSA; under EIP-8151 it must answer ERC-1271 or call directly. The binding also needs the wallet's acceptance through the same routine. Payouts (0xab98c4c0) are called by the value store and check no signature. Row 189, 0x31462ed5cfc717eb4ca6d80565d9d6e97993c3b8 (logic 0xa4966fb6), runs the same code with a different value store.

### Checks

- eth_getCode at block 26,590,000: 794 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xeddabd11a08efc653244498017d21ffbcd8ad402
- EIP-1967 admin slot at block 26,590,000: 0x4841eb2b445e1ee2da4d88756f3a08f24f33376f
- Sourcify/Blockscout for 0xffbc5ae49541ae5404c85c7ecdc9e68e9655e87e: not verified
- Sourcify/Blockscout for 0xeddabd11a08efc653244498017d21ffbcd8ad402: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Bindings: the set path (SSTORE at pc 0x638 and 0x651) and the change path (pc 0xc23 and 0xc3c) each emit one LOG4 with topic 0xa9c9f967…e43137. The proxy has no code at block 26,500,000 and no such log from there to 26,590,000; its only logs are its deployment (block 26,576,121)
- Ruled out: not affected. LESSONS.md (2026-12-09, reader-27): an ECDSA-first checker changes behavior for accounts with code under EIP-8151.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode (task #1042), replacing a not-affected line that missed the ECDSA-first order.
- 2026-12-10: confirmed (task #1121). No work key is bound yet: both binding paths store the binding and emit one event, and the proxy has emitted none since it was deployed.
