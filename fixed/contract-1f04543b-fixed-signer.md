---
id: contract-1f04543b-fixed-signer
format: 2
title: Bot contract's fixed signer fails once its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Only signatures stop if the key's account takes real code; the key still acts by a direct delegate() call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f04543b41ae5ee9a022abfbf62ccd3d2f7407db'
  code: bytecode
  code_url: https://etherscan.io/address/0x1f04543b41ae5ee9a022abfbf62ccd3d2f7407db#code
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
  selector: '0x1f04543b41ae5ee9a022abfbf62ccd3d2f7407db'
  fn: delegate()
  says: the dispatcher has selector 0xc89e4361, the key-gated delegate-call entry
  for:
  - action
  - justification
  - what
- id: direct-gate
  bytecode: '0x1f04543b41ae5ee9a022abfbf62ccd3d2f7407db'
  has: 6103533373ad7149152a65e6ec97add7b1b1f917dcafcf9b211461076f56
  says: that entry requires CALLER to equal the signer constant 0xad71…9b21
  for:
  - action
  - justification
  - what
- id: direct-dcall
  bytecode: '0x1f04543b41ae5ee9a022abfbf62ccd3d2f7407db'
  has: 60401c6001600160a01b03165af4
  says: it then delegate-calls, with all gas, an address taken from calldata
  for:
  - justification
  - what
- id: recover
  bytecode: '0x1f04543b41ae5ee9a022abfbf62ccd3d2f7407db'
  has: 60015afa5073ad7149152a65e6ec97add7b1b1f917dcafcf9b21
  says: the ecrecover result, called with all gas, is compared with the constant signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0x1f04543b41ae5ee9a022abfbf62ccd3d2f7407db'
  has: 630b135d3f60e11b
  says: on a match the code returns the ERC-1271 magic value 0x1626ba7e
  for:
  - evidence-1
  - what
- id: erc1271
  selector: '0x1f04543b41ae5ee9a022abfbf62ccd3d2f7407db'
  fn: isValidSignature(bytes32,bytes)
  says: the contract exposes ERC-1271 isValidSignature
  for:
  - what
- id: owner-only
  bytecode: '0x1f04543b41ae5ee9a022abfbf62ccd3d2f7407db'
  has: 3373ad7149152a65e6ec97add7b1b1f917dcafcf9b2114
  says: the owner-only paths compare the caller with the same constant
  for:
  - whose
- id: no-proxy
  storage: '0x1f04543b41ae5ee9a022abfbf62ccd3d2f7407db'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: signer-delegated
  code: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: delegation
  says: the signer is an account with an EIP-7702 delegation, not real code
  for:
  - action
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1f04543b41ae5ee9a022abfbf62ccd3d2f7407db'
  is: 0
  says: the contract holds no ETH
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
- who: r-1f04543b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified trading-bot contract: isValidSignature (ERC-1271) answers yes only when ecrecover, with
    all gas, returns the constant 0xad71…9b21 written in its code; no proxy slot and no setter, so only a new deployment
    changes the signer (not an upgrade). Moved signer-upgrade-only MEDIUM -> fixed-signer INFORMATIONAL PQ-17 (migration
    notice: the operator''s key must move its account to code; the signer holds an EIP-7702 delegation, which still
    recovers; the contract holds no ETH). Candidate on bytecode evidence. Refuter agreed; no correction by the reader.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both ecrecover sites compare only with 0xad71...9b21 then return 0x1626ba7e (recover, magic); signer holds a 7702 delegation; other constants are router/token or caller gates"
  claims: "dcd7b470de7770a80b0a566b235dbef122fb3221ddd3573201ac71bb151e124e"
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature recovers to constant 0xad71\u20269b21 (recover, magic); delegate() 0xc89e4361 is CALLER-gated on the same constant and delegatecalls a given target (direct-gate, direct-dcall)"
  claims: "43d66a3224378e43f881b692dea99ae0ce76f4e996b4b7979d73082db6491624"
related: []
---

## What happens

This contract answers ERC-1271 checks with yes only when the signature recovers to one address fixed in its code. If that account takes real code its signatures stop counting; its EIP-7702 delegation works today. It still moves funds by calling delegate(). The contract holds no ETH.

## Evidence

- [Bytecode](https://etherscan.io/address/0x1f04543b41ae5ee9a022abfbf62ccd3d2f7407db#code) recovers the signature with all gas and compares it with the constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21.

## Reviewer notes

### Mechanism

Unverified bytecode. isValidSignature(bytes32,bytes) (0x1626ba7e) takes a 65- or 64-byte signature, calls the ecrecover precompile with all remaining gas (offset 0x698), compares the result with the PUSH20 constant 0xad71...9b21 and returns the ERC-1271 magic value 0x1626ba7e on a match. The same constant gates the owner-only paths (CALLER == constant), including a SELFDESTRUCT to the caller. No storage holds the signer and the EIP-1967 slot is empty, so only a new deployment changes it. The signer account holds an EIP-7702 delegation and has sent 16,957 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a stored, replaceable signer: the constant sits in the code and the EIP-1967 implementation slot is empty.
- Ruled out: a fixed gas budget for the recovery: the call forwards GAS (offset 0x69a).
- Ruled out: row's old issue signer-upgrade-only: no proxy or upgrade path; the key is a code constant, so fixed-signer fits.
- Ruled out: fixed-signer (PQ-17): the key keeps a direct path for the same act: delegate() (0xc89e4361) checks CALLER against it and delegate-calls code it picks, so only the signed shortcut is lost.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: moved PQ-17 to PQ-19 by reader-23: the key holder keeps a direct path for the same act (patterns.md, step 3; the lead's correction on #776).
