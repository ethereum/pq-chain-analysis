---
id: contract-56dc3eb7-fixed-signer
format: 2
title: Trading contract's fixed key stops counting once it takes real code
status: candidate
severity: INFORMATIONAL
justification: Only signatures stop if the key's account takes real code; the key still acts by a direct delegate() call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56dc3eb766a34a5e48e3248bf1dee57922cfdfac'
  code: bytecode
  code_url: https://etherscan.io/address/0x56dc3eb766a34a5e48e3248bf1dee57922cfdfac#code
  copies: 1
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Deploy a contract that checks new signatures before moving key 0xad71…9b21 to real code; delegate() still works.
evidence_level: bytecode
checks:
- id: delegate-sel
  selector: '0x56dc3eb766a34a5e48e3248bf1dee57922cfdfac'
  fn: delegate()
  says: the dispatcher has selector 0xc89e4361, the key-gated delegate-call entry
  for:
  - action
  - justification
  - what
- id: direct-gate
  bytecode: '0x56dc3eb766a34a5e48e3248bf1dee57922cfdfac'
  has: 6102fd3373ad7149152a65e6ec97add7b1b1f917dcafcf9b21146105d756
  says: that entry requires CALLER to equal the signer constant 0xad71…9b21
  for:
  - action
  - justification
  - what
- id: direct-dcall
  bytecode: '0x56dc3eb766a34a5e48e3248bf1dee57922cfdfac'
  has: 60401c6001600160a01b03165af4
  says: it then delegate-calls, with all gas, an address taken from calldata
  for:
  - justification
  - what
- id: sel1271
  selector: '0x56dc3eb766a34a5e48e3248bf1dee57922cfdfac'
  fn: isValidSignature(bytes32,bytes)
  says: the code dispatches isValidSignature
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x56dc3eb766a34a5e48e3248bf1dee57922cfdfac'
  has: 60015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b21865114
  says: the precompile 0x01 is called with all gas and its result is compared with the constant key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0x56dc3eb766a34a5e48e3248bf1dee57922cfdfac'
  has: 630b135d3f60e11b
  says: on a match the code returns the ERC-1271 magic value 0x1626ba7e
  for:
  - evidence-1
  - justification
  - what
- id: ownergate
  bytecode: '0x56dc3eb766a34a5e48e3248bf1dee57922cfdfac'
  has: 3373ad7149152a65e6ec97add7b1b1f917dcafcf9b2114
  says: the owner functions check that the caller is the same constant key
  for:
  - whose
- id: noproxy
  storage: '0x56dc3eb766a34a5e48e3248bf1dee57922cfdfac'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'no EIP-1967 implementation slot: the code is not behind a proxy'
  for:
  - justification
- id: keystate
  code: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the key's account holds an EIP-7702 delegation, which still recovers, not real code
  for:
  - action
  - what
- id: keylive
  nonce: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: 16957
  says: the key's account has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-56dc3eb7, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified trading-bot contract (the same fixed key 0xad71…9b21 as row 0x1f04543b): isValidSignature
    answers yes only when ecrecover, with all gas, returns that constant; no proxy slot, no setter. Moved signer-upgrade-only
    MEDIUM -> fixed-signer INFORMATIONAL PQ-17 (migration notice: the operator''s key must move its account to code;
    it holds an EIP-7702 delegation, which still recovers; the contract holds no ETH). Candidate: who relies on
    its ERC-1271 answer. Refuter agreed; no correction by the reader.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both ecrecover sites compare only with 0xad71...9b21 then return 0x1626ba7e (recover, magic); key holds a 7702 delegation; other constants are router/token or caller gates"
  claims: "745db15d6e9c96134a46c19a903f029091428899966f8505b627f900d35b5bc1"
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature recovers to constant 0xad71\u20269b21 (recover, magic); delegate() 0xc89e4361 is CALLER-gated on the same constant and delegatecalls a given target (direct-gate, direct-dcall)"
  claims: "ffe84b5c5d7a583c760f2d04c2d184357df376843f2ea8783dbbad27b38d450d"
related: []
---

## What happens

This unverified trading contract accepts ERC-1271 signatures only from one key written into its code. If that key's account takes real code, its signatures stop counting; its EIP-7702 delegation today keeps working. The key still moves the funds by calling delegate().

## Evidence

- [Bytecode](https://etherscan.io/address/0x56dc3eb766a34a5e48e3248bf1dee57922cfdfac#code): isValidSignature recovers the signer and returns the magic value only when it equals the constant key 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21.

## Reviewer notes

### Mechanism

Unverified bytecode. The dispatcher sends selector 0x1626ba7e (isValidSignature) to code that builds the ECDSA input (two branches: 65-byte and compact 64-byte signatures, both rejecting high s), calls precompile 0x01 with all remaining gas (GAS before STATICCALL), compares the result with the constant 0xad71...9b21 and returns 0x1626ba7e only on a match; otherwise it returns a non-magic word. The same constant gates the owner functions: 0x83197ef0 (SELFDESTRUCT to caller) and 0xc89e4361 (DELEGATECALL to an address taken from calldata, with all gas), via CALLER == constant. There is no storage-held key, no proxy slot, and code cannot change the constant, so only a new deployment replaces the key. At the block the key account holds an EIP-7702 delegation (still recovers) and has sent 16,957 transactions; the contract holds no ETH and no priced tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount to the precompile: the recovery passes GAS, all remaining gas (bytecode 0x5afa after PUSH1 0x01).
- Ruled out: an ERC-1271 or code-size path for a key with code: none; the recovered address is compared with the constant only.
- Ruled out: a replaceable key: no proxy slots and no SSTORE writes the key; the constant is in the runtime code. The owner can DELEGATECALL arbitrary code but cannot change the constant.
- Ruled out: fixed-signer (PQ-17): the key keeps a direct path for the same act: delegate() (0xc89e4361) checks CALLER against it and delegate-calls code it picks, so only the signed shortcut is lost.

### Questions

- Which contracts call isValidSignature on this address (orders or approvals signed for it), and is it still in use? Only logs or transactions show it; the dossier has no use leads.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: moved PQ-17 to PQ-19 by reader-23: the key holder keeps a direct path for the same act (patterns.md, step 3; the lead's correction on #776).
