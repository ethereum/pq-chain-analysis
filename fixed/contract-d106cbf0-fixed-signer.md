---
id: contract-d106cbf0-fixed-signer
format: 2
title: ERC-1271 signatures stop counting once the key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Only signatures stop if the key's account takes real code; the key still acts by a direct delegate() call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd106cbf02a63cc4c3304ce6228f54b43ad66bbae'
  code: bytecode
  code_url: https://etherscan.io/address/0xd106cbf02a63cc4c3304ce6228f54b43ad66bbae#code
  copies: 2
  family: 97847930159dda934a92c65bde57c67f
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Deploy a contract that checks new signatures before moving key 0xad71…9b21 to real code; delegate() still works.
evidence_level: bytecode
checks:
- id: delegate-sel
  selector: '0xd106cbf02a63cc4c3304ce6228f54b43ad66bbae'
  fn: delegate()
  says: the dispatcher has selector 0xc89e4361, the key-gated delegate-call entry
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-gate
  bytecode: '0xd106cbf02a63cc4c3304ce6228f54b43ad66bbae'
  has: 3373ad7149152a65e6ec97add7b1b1f917dcafcf9b21146102f256
  says: that entry requires CALLER to equal the signer constant 0xad71…9b21
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-dcall
  bytecode: '0xd106cbf02a63cc4c3304ce6228f54b43ad66bbae'
  has: 60401c6001600160a01b03165af4
  says: it then delegate-calls, with all gas, an address taken from calldata
  for:
  - evidence-2
  - justification
  - what
- id: sel
  selector: '0xd106cbf02a63cc4c3304ce6228f54b43ad66bbae'
  fn: isValidSignature(bytes32,bytes)
  says: the contract answers ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0xd106cbf02a63cc4c3304ce6228f54b43ad66bbae'
  has: 60015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b2181511461011b57
  says: calls the ecrecover precompile with all gas and compares the result with the constant key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0xd106cbf02a63cc4c3304ce6228f54b43ad66bbae'
  has: 630b135d3f60e11b8152f3
  says: on a match it returns the ERC-1271 magic value 0x1626ba7e
  for:
  - evidence-1
  - what
- id: direct
  bytecode: '0xd106cbf02a63cc4c3304ce6228f54b43ad66bbae'
  has: 3373ad7149152a65e6ec97add7b1b1f917dcafcf9b2114
  says: a function checks that the caller is the same constant key
  for:
  - evidence-2
  - what
  - whose
- id: dcall
  bytecode: '0xd106cbf02a63cc4c3304ce6228f54b43ad66bbae'
  has: 60401c6001600160a01b03165af4
  says: that function delegate-calls an address taken from calldata
  for:
  - notes
- id: keycode
  code: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: delegation
  says: the key's account holds an EIP-7702 delegation, not real code
  for:
  - justification
  - what
- id: keynonce
  nonce: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  min: 16957
  says: the key's account is in active use
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd106cbf02a63cc4c3304ce6228f54b43ad66bbae'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-d106cbf0, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified trading-bot contract (fixed key 0xad71…9b21, as rows 0x1f04543b, 0x56dc3eb7, 0xab3482b9):
    isValidSignature answers yes only when ecrecover (all gas) returns that constant; no proxy, no setter. Moved
    signer-upgrade-only MEDIUM -> fixed-signer INFORMATIONAL PQ-17 (migration notice; the key holds an EIP-7702
    delegation; the contract holds nothing). The author proposed PQ-19 (the key keeps a CALLER-gated delegate-call,
    0xc89e4361); the reader changed it to PQ-17 before the refuter under the lead''s ruling for this lane''s bot
    rows (#591: a filled maker order is a different act from a direct taker call), keeping the direct path in what-3
    and ruled_out, and rewording justification and action. Refuter agreed with the corrected card.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature ecrecover (0xfa) compares only with PUSH20 0xad71\u20269b21 (0xfc), returns 0x1626ba7e on match; no proxy; key is a 7702 delegation at the block"
  claims: "467d2eae77207dcc16af3fbc6931d7380c25fffc4e2cca7644d592643404d8ed"
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature compares ecrecover with constant 0xad71\u20269b21; 0xc89e4361 requires CALLER == that constant and delegate-calls a calldata target; eth check returns 0"
  claims: "7f7b13f2d0850b3dd22f7b74aa1b88245787a983abb16de612120282fbe86796"
related: []
---

## What happens

This contract approves ERC-1271 signatures only when they recover to one key fixed in its code. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The key still moves the funds by calling delegate(). It holds no ETH at the block.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xd106cbf02a63cc4c3304ce6228f54b43ad66bbae#code) recovers with ecrecover and compares the result with the constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21.
- [Selector 0xc89e4361](https://etherscan.io/address/0xd106cbf02a63cc4c3304ce6228f54b43ad66bbae#code) lets that key, as caller, delegate-call any target.

## Reviewer notes

### Mechanism

Unverified bytecode, read from the disassembly. Selector 0x1626ba7e (isValidSignature) takes a 65-byte signature, calls the ecrecover precompile with all remaining gas (offset 247: PUSH1 1, GAS, STATICCALL), compares the result with PUSH20 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21 and on a match returns 0x0b135d3f<<1 = 0x1626ba7e. The key is a constant in the code; the address is not a proxy (tool facts) and no SSTORE opcode appears in the code, so nothing replaces it. Selector 0xc89e4361 checks CALLER == that same constant (offset 625) and then delegate-calls a target taken from calldata with the rest of the calldata (offset 665-678), so the key holder can do directly anything an ERC-1271 signature would authorise. The key account is an EOA with an EIP-7702 delegation (nonce 16,957 at the block), which EIP-8151 still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for the key: isValidSignature has only the ecrecover comparison (offset 135-295).
- Ruled out: a fixed gas amount for the recovery: the STATICCALL forwards GAS, so nothing fails under EIP-8151 with nobody migrating.
- Ruled out: replacing the key (the old root issue, signer-upgrade-only): the key is a constant in non-proxy code with no upgrade path.
- Ruled out: fixed-signer (PQ-17): the key keeps a direct path for the same act: delegate() (0xc89e4361) checks CALLER against it and delegate-calls code it picks, so only the signed shortcut is lost.
- Ruled out: selector 0x1944799f calls 0x4bc3e539aaa5b18a82f6cd88dc9ab0e113c63377, which has no code at the block; not part of the signed path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: moved PQ-17 to PQ-19 by reader-23: the key holder keeps a direct path for the same act (patterns.md, step 3; the lead's correction on #776).
