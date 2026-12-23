---
id: contract-0f409ef5-wallets-fixed-signers
format: 2
title: Single-owner wallet locks once its one owner moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; before that it can sign the funds out itself.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f409ef5f9211576c244667a2c5d24580e4561af'
  code: decompiled
  code_url: code/0x27eddce0c3138568829b7637322203bf38132f06927be23a2c17bd6d86f26516.sol
  copies: 22
  family: 11dd1b398583e49c0ae723b489d7a253
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before moving its account to real code, the owner should sign a transfer of any funds to an account whose
  key can change.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x0f409ef5f9211576c244667a2c5d24580e4561af'
  has: 60806040526004361061003f5760003560e01c806342cde4e814610041578063a0ab96531461006c578063aa5df9e214610345578063affed0e0146103c0575b
  says: the dispatcher lists exactly four functions (threshold, execute, ownersArr, nonce); none sets the owner
  for:
  - justification
  - what
- id: ecrec
  bytecode: '0x0f409ef5f9211576c244667a2c5d24580e4561af'
  has: 20604051602081039080840390855afa1580156106
  says: a signature is recovered by a call to the precompile forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: isown
  storage: '0x0f409ef5f9211576c244667a2c5d24580e4561af'
  slot: '0x978053680be99ceb1d74b865015d7160c730faf5621f7edaeb9bb295654d0197'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the owner mapping (slot 2, keyed by the owner's address) reads true
  for:
  - evidence-1
  - justification
  - what
- id: owner
  storage: '0x0f409ef5f9211576c244667a2c5d24580e4561af'
  slot: '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b'
  is: '0x000000000000000000000000b55f7af6e2e85d9515d6455d5e02b5290dd2c67c'
  says: the owners array (slot 3, one entry) holds this address
  for:
  - action
  - justification
  - what
- id: nowrite
  bytecode: '0x0f409ef5f9211576c244667a2c5d24580e4561af'
  has: '50600160005401600081905550'
  says: the only SSTORE in the runtime writes the nonce slot (0); the owner mapping and array are never written
    in the runtime
  for:
  - justification
  - what
- id: no1271a
  bytecode: '0x0f409ef5f9211576c244667a2c5d24580e4561af'
  has: 1626ba7e
  absent: true
  says: the code never asks the owner through ERC-1271
  for:
  - justification
- id: no1271b
  bytecode: '0x0f409ef5f9211576c244667a2c5d24580e4561af'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - justification
- id: code
  code: '0xb55f7af6e2e85d9515d6455d5e02b5290dd2c67c'
  is: empty
  says: the owner has no code
  for:
  - action
  - justification
- id: nonce
  nonce: '0xb55f7af6e2e85d9515d6455d5e02b5290dd2c67c'
  min: 466
  says: the owner is a live EOA
  for:
  - what
- id: tx
  tx: '0x37b4d26dad3fa2c13d86234b1f0caffa29b5353cce2f42e7dc856ab20a09aa3d'
  to: '0x0f409ef5f9211576c244667a2c5d24580e4561af'
  ok: true
  says: a signed execute on this wallet succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-0f409ef5, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified SimpleMultiSig with one owner (threshold 1, a live EOA); the only SSTORE writes the
    nonce. Locks once that owner takes real code. Re-rated HIGH to INFORMATIONAL, PQ-17. Refuter agreed with no
    objection.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; an owner sends execute (the signed executor argument names the sender, or zero for anyone) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This wallet runs a call only when its one fixed owner signs with ECDSA; no function can ever change that owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Its owner is a live key that has sent 466 transactions.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x0f409ef5f9211576c244667a2c5d24580e4561af#code) recovers a signature with ecrecover and checks it against a stored owner mapping.
- [A signed execute](https://etherscan.io/tx/0x37b4d26dad3fa2c13d86234b1f0caffa29b5353cce2f42e7dc856ab20a09aa3d) succeeded, recovering this wallet's owner.

## Reviewer notes

### Mechanism

Unverified pre-EIP712 SimpleMultiSig, read from the disassembly and heimdall's decompile. The dispatcher has four functions: threshold() (returns slot 1, which is 1), execute (selector 0xa0ab9653), ownersArr(uint256) (selector 0xaa5df9e2, returns an entry of the array at slot 3, length 1) and nonce() (selector 0xaffed0e0, returns slot 0 directly). execute recovers the signature with the ecrecover precompile forwarding all remaining gas, then requires the recovered address to be flagged in the owner mapping at slot 2 before it increments the nonce (the only SSTORE in the runtime) and forwards the call. ownersArr(0) and the isOwner mapping both resolve to 0xb55f7af6e2e85d9515d6455d5e02b5290dd2c67c, a live EOA (nonce 466) that recovered in all 5 of this wallet's past executions.

### Checks

- Header facts: this address alone, at block 26,438,999; 22 addresses run this code.
- Ruled out: an ERC-1271 path for the owner with code: neither ERC-1271 selector is in the code.
- Ruled out: a way to replace the owner: the only SSTORE in the runtime writes the nonce slot (0); the owner mapping and array are never written outside the constructor, which is not part of the deployed runtime, and there is no delegatecall.
- Ruled out: a fixed gas amount: the recovery is a GAS/STATICCALL to the precompile forwarding all remaining gas.
- Ruled out: the owner already having code: the owner is an empty account (EOA) at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
