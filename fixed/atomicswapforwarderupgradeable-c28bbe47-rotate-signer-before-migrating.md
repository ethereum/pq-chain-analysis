---
id: atomicswapforwarderupgradeable-c28bbe47-rotate-signer-before-migrating
format: 2
title: Swap forwarder signer must be rotated before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account moves to real code; the owner can then set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc28bbe47c17c987c189475cc65194e7bd3a309de'
  name: AtomicSwapForwarderUpgradeable
  project: backed-finance
  code: verified
  code_url: https://etherscan.io/address/0x434960243bbb13149da17480776b4733f4c53b31#code
  proxy_of: '0x434960243bbb13149da17480776b4733f4c53b31'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd8ed832c470b70ab487077ef6eaf932964737c43'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: guard
  source: '0x434960243bbb13149da17480776b4733f4c53b31'
  file: contracts/swap/AtomicSwapForwarderUpgradeable.sol
  line: 222
  has: function executeSwap(ProxySwapMessage calldata proxySwapMessage) external override whenNotPaused nonReentrant
    {
  says: executeSwap runs only while the forwarder is not paused
  for:
  - evidence-1
  - what
- id: verify
  source: '0x434960243bbb13149da17480776b4733f4c53b31'
  file: contracts/swap/AtomicSwapForwarderUpgradeable.sol
  lines:
  - 364
  - 367
  has: recovered != signer
  says: the authorisation is recovered with ECDSA tryRecover and the call reverts unless it matches the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x434960243bbb13149da17480776b4733f4c53b31'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x434960243bbb13149da17480776b4733f4c53b31'
  file: contracts/swap/AtomicSwapForwarderUpgradeable.sol
  lines:
  - 139
  - 152
  has: signer = newSigner;
  says: setSigner, callable by the owner, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc28bbe47c17c987c189475cc65194e7bd3a309de'
  fn: signer()(address)
  is: '0x44faB626aa352dA24B79E94E3356ac6dB8462068'
  says: the stored signer at the block
  for:
  - what
- id: owner
  call: '0xc28bbe47c17c987c189475cc65194e7bd3a309de'
  fn: owner()(address)
  is: '0x98f45Ef6f183cC0F82F3C0E0D8B2030F01CC7FE3'
  says: the owner that can call setSigner is set, not zero
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0xc28bbe47c17c987c189475cc65194e7bd3a309de'
  fn: paused()(bool)
  is: 'false'
  says: the forwarder is not paused at the block
  for:
  - evidence-2
- id: team
  source: '0x434960243bbb13149da17480776b4733f4c53b31'
  file: contracts/swap/AtomicSwapForwarderUpgradeable.sol
  line: 21
  has: '@author Backed Finance AG'
  says: the verified source names Backed Finance as author
  for:
  - project
- id: signer-code
  code: '0x44fab626aa352da24b79e94e3356ac6db8462068'
  is: empty
  says: the signer's account has no code at the block, so its signatures count today
  for:
  - justification
- id: owner-code
  code: '0x98f45ef6f183cc0f82f3c0e0d8b2030f01cc7fe3'
  is: empty
  says: the owner is an account without code at the block
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-c28bbe47, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: AtomicSwapForwarder proxy executeSwap needs the stored signer; owner can setSigner.
    LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the code or the node at the block; the signer check, the fix path and the rating hold."
  claims: "2d84344ee44047267c06d02bd6bae84e8c9f58c2fd1d42581f42be6c1ef9e7b3"
related: []
---

## What happens

This forwarder runs a swap for a caller only when the stored signer has signed, with ECDSA, an authorisation naming that caller. If the signer's account moves to real code, forwarded swaps fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [executeSwap](https://etherscan.io/address/0x434960243bbb13149da17480776b4733f4c53b31#code) recovers the authorisation with ECDSA and reverts unless it matches the stored signer.
- [setSigner](https://etherscan.io/address/0x434960243bbb13149da17480776b4733f4c53b31#code) lets the owner replace the signer. The forwarder is not paused.

## Reviewer notes

### Mechanism

The proxy runs AtomicSwapForwarderUpgradeable through its EIP-1967 implementation slot. executeSwap (line 222) is guarded by whenNotPaused (paused() is false at the block) and nonReentrant, then requires the signed swap to name the forwarder as incoming source and outgoing destination (lines 223-228). _verifyProxyAuthorization (lines 354-368) reverts if block.timestamp is past the caller-supplied deadline, builds the EIP-712 digest over (quoteId, msg.sender, deadline), recovers it with OpenZeppelin ECDSA.tryRecover, which calls the ecrecover precompile (ECDSA.sol line 148), and reverts unless the recovered address equals the stored signer. The signer at the block is 0x44fab626aa352da24b79e94e3356ac6db8462068, an account without code. setSigner (lines 139-152) is onlyOwner and replaces the signer; the owner at the block is 0x98f45ef6f183cc0f82f3c0e0d8b2030f01cc7fe3, an account without code and no pending owner. The forwarded call then goes to the underlying AtomicSwap (0x837e5a6e45f5f16c7306b591994dbd2adf09a932), which checks its own signer; that contract is a separate row.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: _verifyProxyAuthorization only compares the recovered address with signer (lines 364-367).
- Ruled out: a rated issue: the authorisation is checked in the same call that uses it, and nothing in the forwarder recovers with a fixed gas amount (it uses the Solidity ecrecover builtin, which forwards all gas).
- Ruled out: a closed path: paused() is false and the signer and owner are set at the block.
- Ruled out: unused implementation: this address is the proxy, initialized with its own signer and owner; the implementation 0x43496024 is not the row's address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
