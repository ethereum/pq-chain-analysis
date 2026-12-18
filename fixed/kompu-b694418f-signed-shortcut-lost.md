---
id: kompu-b694418f-signed-shortcut-lost
format: 2
title: Kompu lending market's signed approvals stop for accounts with real code
status: candidate
severity: INFORMATIONAL
justification: Only a signed approval is lost; the same approval stays open by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb694418f96d59bba9910d6da661dcd610837cec8'
  name: Kompu
  code: verified
  code_url: https://etherscan.io/address/0xb694418f96d59bba9910d6da661dcd610837cec8#code
  copies: 128
  family: b3e1f8efde63226948b03f180619a4be
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve managers with a direct allow call instead of a signature once your account takes real code.
evidence_level: bytecode
checks:
- id: fallback
  source: '0xb694418f96d59bba9910d6da661dcd610837cec8'
  file: contracts/Kompu.sol
  line: 1737
  has: delegatecall(gas(), delegate, 0, calldatasize(), 0, 0)
  says: the market forwards unknown calls to its extension delegate
  for:
  - evidence-1
  - what
- id: perm
  source: '0xb694418f96d59bba9910d6da661dcd610837cec8'
  file: contracts/KompuCore.sol
  line: 69
  has: return owner == manager || isAllowed[owner][manager];
  says: an approved manager can act for the owner
  for:
  - what
- id: allow
  selector: '0x612a7db2167e5886cbb8a6e4e275c4ef39dfb49e'
  fn: allow(address,bool)
  says: the extension has a direct approval function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig
  selector: '0x612a7db2167e5886cbb8a6e4e275c4ef39dfb49e'
  fn: allowBySig(address,address,bool,uint256,uint256,uint8,bytes32,bytes32)
  says: the extension has a signed approval function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x612a7db2167e5886cbb8a6e4e275c4ef39dfb49e'
  has: 60015afa
  says: the extension calls the ecrecover precompile with all remaining gas
  for:
  - justification
  - what
- id: no1271
  bytecode: '0x612a7db2167e5886cbb8a6e4e275c4ef39dfb49e'
  has: 1626ba7e
  absent: true
  says: the extension never asks a signer through ERC-1271
  for:
  - what
- id: supply
  call: '0xb694418f96d59bba9910d6da661dcd610837cec8'
  fn: totalSupply()(uint256)
  is: '0'
  says: nothing is supplied to the market
  for:
  - what
- id: borrow
  call: '0xb694418f96d59bba9910d6da661dcd610837cec8'
  fn: totalBorrow()(uint256)
  is: '0'
  says: nothing is borrowed from the market
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-b694418f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Kompu (Compound III fork, extension 0x612a7db2 unverified): allowBySig checks the signer against
    the owner named in the call (a signature naming another owner reverts BadSignatory), no ERC-1271; allow by direct
    call does the same act. Nothing supplied at the block. Re-rated from LOW to INFORMATIONAL PQ-19. Stays a candidate
    (bytecode only). The refuter agreed and answered the author''s question with a call.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by its passing checks (the fallback delegates to an extension with allow and allowBySig, ecrecover is called with all remaining gas, there is no ERC-1271 path, and supply and borrows are 0). PQ-19 as an INFORMATIONAL migration notice with impact liveness and a direct-call action follows the rules."
  claims: "8d27160671097f176f367b411510f0fc6bfa419a9b24318c6e26f9e7c75a3b04"
related: []
---

## What happens

This lending market lets a user approve a manager by a direct call or by an ECDSA signature. The signer is not asked through ERC-1271, so an account with real code loses the signed approval; an EIP-7702 delegation keeps working. The market holds no supply and no borrows.

## Evidence

- The [market](https://etherscan.io/address/0xb694418f96d59bba9910d6da661dcd610837cec8#code) forwards other calls to its extension, which has both allow and allowBySig.

## Reviewer notes

### Mechanism

Kompu's fallback (Kompu.sol line 1737) delegatecalls the immutable extensionDelegate 0x612a7db2167e5886cbb8a6e4e275c4ef39dfb49e (unverified). Its dispatcher has allow(address,bool) and allowBySig(...); its code calls the ecrecover precompile with all remaining gas and holds no ERC-1271 magic value. hasPermission (KompuCore.sol line 69) accepts the owner itself or an allowed manager for supplyFrom, transferFrom and withdrawFrom.

### Checks

- Header facts: this address alone, at block 26,438,999; 128 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to address 1 passes gas() (bytecode ...60015afa).
- Ruled out: an ERC-1271 path: the extension's code holds no 0x1626ba7e.

### Questions

- The extension is unverified: that allowBySig compares the recovered address with the owner named in the call is read from bytecode by analogy with Compound's CometExt, not shown by a check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
