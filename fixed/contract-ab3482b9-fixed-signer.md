---
id: contract-ab3482b9-fixed-signer
format: 2
title: Contract's fixed signer loses ERC-1271 approvals if it takes real code
status: candidate
severity: INFORMATIONAL
justification: Only signatures stop if the key's account takes real code; the key still acts by a direct delegate() call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab3482b95a33bf953177b5667646c83603d30fd3'
  code: bytecode
  code_url: https://etherscan.io/address/0xab3482b95a33bf953177b5667646c83603d30fd3#code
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
  selector: '0xab3482b95a33bf953177b5667646c83603d30fd3'
  fn: delegate()
  says: the dispatcher has selector 0xc89e4361, the key-gated delegate-call entry
  for:
  - action
  - justification
  - what
- id: direct-gate
  bytecode: '0xab3482b95a33bf953177b5667646c83603d30fd3'
  has: 3373ad7149152a65e6ec97add7b1b1f917dcafcf9b21146103d756
  says: that entry requires CALLER to equal the signer constant 0xad71…9b21
  for:
  - action
  - justification
  - what
- id: direct-dcall
  bytecode: '0xab3482b95a33bf953177b5667646c83603d30fd3'
  has: 60401c6001600160a01b03165af4
  says: it then delegate-calls, with all gas, an address taken from calldata
  for:
  - justification
  - what
- id: sel
  selector: '0xab3482b95a33bf953177b5667646c83603d30fd3'
  fn: isValidSignature(bytes32,bytes)
  says: the contract answers ERC-1271's isValidSignature
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0xab3482b95a33bf953177b5667646c83603d30fd3'
  has: 60208660808460015afa
  says: a STATICCALL to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
- id: recover
  bytecode: '0xab3482b95a33bf953177b5667646c83603d30fd3'
  has: 73ad7149152a65e6ec97add7b1b1f917dcafcf9b21865114
  says: the recovered address is compared with the constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21
  for:
  - action
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0xab3482b95a33bf953177b5667646c83603d30fd3'
  has: 630b135d3f60e11b
  says: on a match the code returns 0x0b135d3f << 1 = 0x1626ba7e, the ERC-1271 magic value
  for:
  - justification
  - what
- id: caller-gate
  bytecode: '0xab3482b95a33bf953177b5667646c83603d30fd3'
  has: 73ad7149152a65e6ec97add7b1b1f917dcafcf9b21841417
  says: the same signer is in the list of callers the other entry points accept
  for:
  - what
  - whose
- id: signer-now
  code: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: delegation
  says: the signer account holds an EIP-7702 delegation, not real code, at the block
  for:
  - action
  - justification
- id: signer-live
  nonce: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  min: 16957
  says: 'the signer account is in use: it has sent 16,957 transactions'
  for:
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
- who: r-ab3482b9, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified trading-bot contract (fixed key 0xad71…9b21, as rows 0x1f04543b and 0x56dc3eb7): isValidSignature
    answers yes only when ecrecover (all gas, two signature layouts) returns that PUSH20 constant; no proxy, no
    setter. Moved signer-upgrade-only MEDIUM -> fixed-signer INFORMATIONAL PQ-17 (migration notice; the key holds
    an EIP-7702 delegation, nonce 16,957; the contract holds nothing). The same key is in the caller-gate list,
    so the operator keeps direct calls; under the lead''s ruling for this lane''s bot rows (#591: a filled maker
    order is a different act from a direct taker call) that stays PQ-17 with the direct path in the notes. Refuter
    agreed; no correction by the reader.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both ecrecover paths (0x302, 0x394) compare only with PUSH20 0xad71\u20269b21; no storage ops or proxy; signer holds a 7702 delegation, not code, at the block"
  claims: "b58c38af4375481a005c1c98aec965be6890a5c1627404490d4b1a3993256bff"
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature compares ecrecover with constant 0xad71\u20269b21; 0xc89e4361 requires CALLER == that same constant and delegate-calls a calldata target, so the key acts directly"
  claims: "ddb5d9b63d9036f125a3529fb1b6f85df2fe7a2273c71625af783aad50c29618"
related: []
---

## What happens

The contract approves a signature through ERC-1271 when it recovers to one signer address written into its code. If that signer's account moves to real code, the contract stops approving its signatures; the signer still moves the funds by calling delegate() directly.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xab3482b95a33bf953177b5667646c83603d30fd3#code) recovers with ECDSA and compares the result with the constant 0xad71…9b21.

## Reviewer notes

### Mechanism

Unverified bytecode. The dispatcher sends selector 0x1626ba7e (isValidSignature(bytes32,bytes)) to offset 0x299. For a 65-byte or 64-byte (EIP-2098) signature it rejects a high s, calls the ecrecover precompile (STATICCALL to address 1) and compares the result with the constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21 (PUSH20 at 0x305 and 0x397). On a match it returns the ERC-1271 magic value 0x1626ba7e (0x0b135d3f << 1); otherwise it returns the input hash. The code has no SLOAD or SSTORE and no proxy slot, so the signer cannot be replaced. Other entry points check CALLER against a list of fixed addresses that includes the same signer (offset 0x4ad), and one of them (at 0xe3) lets that signer delegate-call code it chooses. A direct call does not depend on ecrecover, so the operator keeps control of the contract after migrating; only the off-chain ERC-1271 signatures stop counting. At the block the signer account holds an EIP-7702 delegation, which EIP-8151 still recovers, and has sent 16,957 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: the isValidSignature path calls only the ecrecover precompile (offsets 0x299-0x3cd).
- Ruled out: a setter or upgrade for the signer: no SLOAD/SSTORE in the code, EIP-1967 and related slots empty; the signer is a PUSH20 constant.
- Ruled out: breaks-by-itself: the precompile call forwards all gas (GAS before STATICCALL), so the higher recovery price alone breaks nothing.
- Ruled out: the row's old root issue signer-upgrade-only: the code has no upgrade path for the key, so this is a key fixed in the code.
- Ruled out: fixed-signer (PQ-17): the key keeps a direct path for the same act: delegate() (0xc89e4361) checks CALLER against it and delegate-calls code it picks, so only the signed shortcut is lost.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: moved PQ-17 to PQ-19 by reader-23: the key holder keeps a direct path for the same act (patterns.md, step 3; the lead's correction on #776).
