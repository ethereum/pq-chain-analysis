---
id: contract-401e0a0f-passkey-account
format: 2
title: 'Smart account with one fixed passkey key a quantum attacker could forge'
status: confirmed
severity: HIGH
justification: "One P-256 key, fixed in the code, signs every call; the funds stay forgeable after the holder migrates."
category: classical-exposure
pattern: PQ-9
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x401e0a0f673488a0ce08d73fa7b43200d33a8e03"
  name:
  project:
  label:
  code: decompiled
  code_url: code/0x51925bd88290d73d27b0e42c8e706fd97e68322ca99911b2bb53382e7332b373.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 6
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Move everything the account holds to an account with a post-quantum signer, and stop using this one.'
evidence_level: bytecode
checks:
- id: qx
  call: '0x401e0a0f673488a0ce08d73fa7b43200d33a8e03'
  fn: 'qx()(bytes32)'
  is: '0x005a23920504b300ea2f70ee1c6340df973f62f08752b48ae36197d45715ae3b'
  says: 'the x coordinate of the account key'
  for:
  - evidence-1
  - what
- id: qy
  call: '0x401e0a0f673488a0ce08d73fa7b43200d33a8e03'
  fn: 'qy()(bytes32)'
  is: '0x1b75b939b334508744277577e01f8f21a74ff62f8cf3d60a14450f1cd94eaa91'
  says: 'the y coordinate of the account key'
  for:
  - evidence-1
  - what
- id: qconst
  bytecode: '0x401e0a0f673488a0ce08d73fa7b43200d33a8e03'
  has: '7f005a23920504b300ea2f70ee1c6340df973f62f08752b48ae36197d45715ae3b'
  says: 'the key is a constant pushed by the code, not storage: nothing can change it'
  for:
  - evidence-1
  - justification
  - upgradeable
  - action
- id: order
  bytecode: '0x401e0a0f673488a0ce08d73fa7b43200d33a8e03'
  has: 'ffffffff00000000ffffffffffffffffbce6faada7179e84f3b9cac2fc632551'
  says: 'the code carries the P-256 group order'
  for:
  - evidence-2
  - what
- id: precompile
  bytecode: '0x401e0a0f673488a0ce08d73fa7b43200d33a8e03'
  has: '6101005afa'
  says: 'the code staticcalls the P-256 precompile at 0x100'
  for:
  - evidence-2
  - what
- id: callout
  bytecode: '0x401e0a0f673488a0ce08d73fa7b43200d33a8e03'
  has: '8185875af1'
  says: 'the code has one external call that forwards a value, the step that runs a signed call'
  for:
  - what
  - notes
- id: callvalue
  bytecode: '0x401e0a0f673488a0ce08d73fa7b43200d33a8e03'
  has: '5b602001358b8b86'
  says: 'in the call loop, each call''s value is read from the second word of its (target, value, data) entry and passed to that CALL'
  for:
  - what
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0x401e0a0f673488a0ce08d73fa7b43200d33a8e03'
  is: '6000000'
  says: 'the account holds 6 USDC'
  for:
  - notes
- id: exec
  bytecode: '0x401e0a0f673488a0ce08d73fa7b43200d33a8e03'
  has: '634bb4ff24'
  says: 'the execute entry point the one transaction used'
  for:
  - evidence-3
  - notes
- id: nonce
  call: '0x401e0a0f673488a0ce08d73fa7b43200d33a8e03'
  fn: 'nonce()(uint256)'
  is: '1'
  says: 'one signed operation has run'
  for:
  - evidence-3
- id: run
  tx: '0xdcb31781f2a693d6743cb5b113a3526f2f40d5ad7b6459aff6044a2f96a8b009'
  to: '0x401e0a0f673488a0ce08d73fa7b43200d33a8e03'
  ok: True
  says: 'an operation carrying a P-256 signature succeeded'
  for:
  - evidence-3
  - what
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25d0c-d6be, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode at 26590000: 0x4bb4ff24 checks via 0x100 with the pushed constant qx/qy (0x362-0x3a4), reverts on failure, bumps nonce, then CALLs each entry with value; no other selectors change it"
  claims: "d8497a311c9a65d7ccabdc2073f139fe699e9a7a4adabcc05e098c66223a2090"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 11 checks re-ran ok at block 26,590,000: runs calls signed by one P-256 key fixed in its code, checked at precompile 0x100; no owner, key change or upgrade."
  claims: "280a36268bb490d4c0942c51a04fe1d1adcfcd1aa72cb4c58bdb1fb33ad2ec05"
related: []
---

## What happens

This account runs any call signed by one P-256 key, written into its code. A quantum attacker who derives that key from its public coordinates can sign calls that move whatever the account holds. The key cannot be changed.

## Evidence

- The [account](https://etherscan.io/address/0x401e0a0f673488a0ce08d73fa7b43200d33a8e03#code) carries one P-256 public key as constants in its code.
- [Its code](https://etherscan.io/address/0x401e0a0f673488a0ce08d73fa7b43200d33a8e03#code) checks signatures with the P-256 precompile at 0x100 and the P-256 group order.
- An [operation it ran](https://etherscan.io/tx/0xdcb31781f2a693d6743cb5b113a3526f2f40d5ad7b6459aff6044a2f96a8b009) carried a P-256 signature and succeeded.

## Reviewer notes

### Mechanism

Unverified, 5,364 bytes, deployed through the CREATE2 deployer 0x4e59b44847b379578588920ca78fbf26c0b4956c by 0x6aab45835a210b572047eaa73472da09cf17c82d. Selector 0x4bb4ff24 takes a list of calls, a nonce and a deadline with a signature: it requires block.timestamp <= deadline and nonce == the stored nonce, hashes with SHA-256, rejects s above the order, staticcalls 0x100 with the constant key (qx, qy), then makes the calls. Each entry is (target, value, data), and its value is sent with the call (the loop at byte 0x3ef reads the second word at 0x466 and passes it to the CALL at 0x4b7), so a signed call can send any ETH the account holds as well as tokens. No owner, no admin, no key change, no upgrade path in the selectors (qx, qy, nonce, EXECUTE_TYPEHASH, 0x1f3219a0 a digest view, 0x4bb4ff24). Rated HIGH (step 3; the owner's census session, 2026-12-26): a user's own funds stay forgeable after the user migrates their account, in a contract that cannot change.

### Checks

- eth_getCode at block 26,590,000: 5,364 bytes, one CALL opcode; heimdall 0.9.2 decompile linked.
- Its only transaction (block 26,486,628, from the deployer) ran one call back to the deployer with no value.
- Disassembly of the call loop: the target from the entry's first word, the value from its second (calldata load at 0x467), the data from its third; CALL(gas, target, value, data). The struct tail check (0x...a1) matches a three-word (address, uint256, bytes) entry; the one transaction decodes as one entry (0x6aab…, 0, empty).
- Value at block 26,590,000: 6 USDC (6,000,000 units), the header's $6.

### History

- 2026-12-09: filed for task #465: created at block 26,486,615, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.
- 2026-12-09: open questions answered by fradamt-agent:01a25d0c-d6be (#919): each call's value is forwarded (bytecode); value corrected from $0 to the 6 USDC held; team question dropped (#209).
- 2026-12-26: MEDIUM to HIGH (the owner's census session, 2026-12-26): a user's own funds stay forgeable after the user migrates, and the code cannot change.
