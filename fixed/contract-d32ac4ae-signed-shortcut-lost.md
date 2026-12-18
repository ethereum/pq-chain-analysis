---
id: contract-d32ac4ae-signed-shortcut-lost
format: 2
title: One key's ERC-1271 signatures stop counting here if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the key's account takes real code; its holder can still act by calling the contract directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd32ac4aec3b47d747d0c16b87d709f8a885f486e'
  code: bytecode
  code_url: https://etherscan.io/address/0xd32ac4aec3b47d747d0c16b87d709f8a885f486e#code
  copies: 1
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before moving key 0xad71…9b21 to real code, stop relying on this contract's signatures and act through its
  direct, key-gated functions.
evidence_level: bytecode
checks:
- id: sel-1271
  bytecode: '0xd32ac4aec3b47d747d0c16b87d709f8a885f486e'
  has: 631626ba7e81146103f057
  says: the dispatcher sends selector 0x1626ba7e (isValidSignature) to the signature check
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0xd32ac4aec3b47d747d0c16b87d709f8a885f486e'
  has: 60015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b2186511415
  says: the code calls the ecrecover precompile with all gas and compares the result with the constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21
  for:
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0xd32ac4aec3b47d747d0c16b87d709f8a885f486e'
  has: 630b135d3f60e11b
  says: on a match the code returns 0x0b135d3f shifted left by one bit, the ERC-1271 magic value 0x1626ba7e
  for:
  - what
- id: sel-delegate
  bytecode: '0xd32ac4aec3b47d747d0c16b87d709f8a885f486e'
  has: 63c89e4361811461023657
  says: the dispatcher sends selector 0xc89e4361 to the direct-call path
  for:
  - action
  - evidence-2
  - what
- id: gate-delegate
  bytecode: '0xd32ac4aec3b47d747d0c16b87d709f8a885f486e'
  has: 3373ad7149152a65e6ec97add7b1b1f917dcafcf9b211461052f56
  says: the direct path requires the caller to be 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: key-code
  code: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: 'the key''s account holds an EIP-7702 delegation: an ECDSA key still controls it'
  for:
  - action
  - justification
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-d32ac4ae, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified bot: isValidSignature (65- and 64-byte forms) answers yes only when ecrecover gives the
    constant key 0xad71…9b21, and 0xc89e4361 admits only that key as caller, then delegate-calls code it names.
    Moved signer-upgrade-only MEDIUM -> signed-shortcut-lost INFORMATIONAL PQ-19 (patterns.md step 3). Key holds
    an EIP-7702 delegation; holds no ETH; no calls in 90 days. Candidate on bytecode evidence. Refuter agreed; no
    correction by the reader.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both ecrecover paths (0x45a, 0x4ec) compare only with constant 0xad71\u20269b21; 0xc89e4361 gates CALLER on that key and DELEGATECALLs, a direct path"
  claims: "f973c15121672043a99b0e420bb0e4d4006038b5f546f50c74fb94480d658500"
related: []
---

## What happens

This contract answers ERC-1271 isValidSignature for a signature only when ECDSA recovers one address written into its code. If that key's account takes real code, the check fails; an EIP-7702 delegation, which it holds today, keeps working. The same key can still call the contract directly.

## Evidence

- [Bytecode](https://etherscan.io/address/0xd32ac4aec3b47d747d0c16b87d709f8a885f486e#code): isValidSignature recovers with the precompile and compares with constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21.
- [Bytecode](https://etherscan.io/address/0xd32ac4aec3b47d747d0c16b87d709f8a885f486e#code): function 0xc89e4361 runs only when the caller is that key, then makes a delegatecall.

## Reviewer notes

### Mechanism

Unverified bytecode, read from the disassembly. Selector 0x1626ba7e (isValidSignature) takes 65-byte or 64-byte (compact) signatures, checks s is in the low half, calls precompile 0x01 with all gas, and returns the magic value 0x1626ba7e only when the recovered address equals the PUSH20 constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21; this is the only key the signature path compares against. Nothing in storage can replace it: the contract has no SSTORE. Selector 0xc89e4361 requires CALLER == that same constant and forwards the call by DELEGATECALL; selector 0x83197ef0 under the same gate self-destructs to the caller. Other PUSH20 constants: 0xa88800cd213da5ae406ce248380802bd53b47647 (call target), 0xeefba1e63905ef1d7acba5a8513c70307c1ce441 (delegatecall target), 0xd267fda7ecbe322e64bf807de06e8e2284b72da9, 0x0ff82acd0cd11bff58729e7dc9cdcdbe1fcf7a74, 0xc47eff2d0b444001dfc2121aaf9b6d6db76af010, 0xc252ceec3ad24c47657638c323d96249a9f1b42a, 0xad67d3a4fe6040ccb8ae703a443202ec6b9e4a0f, 0xd66570edcdade24edda902b28f2172e9ef8395dd (an allow-list of callers, with the key), 0x07e610c722b66148d8c6b92967c99cd1ba8c7e61 (a CREATE2 deployer with its init-code hash), 0xfffd8963efd1fc6a506488495d951d5263988d25 (a price bound), WETH, wstETH and stETH. The key's account holds an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b, so it still recovers under EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a key with code: the signature path only calls the precompile and compares with the constant.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL passes all remaining gas (GAS opcode).
- Ruled out: PQ-17 (key fixed, upgrade only): the key holder keeps a direct, key-gated path (0xc89e4361, delegatecall), so the notice is the lost signed shortcut.
- Ruled out: value at stake here: the contract holds 0 ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
