---
id: contract-2d3f75ce-wallets-fixed-signers
format: 2
title: Three-of-five fixed-owner wallet stops once three owners move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only when owners move their own accounts to real code; until three of the five have, the owners
  can still act.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d3f75cedea57c1bc223af77807fdbdfd5b7ce40'
  code: decompiled
  code_url: code/0xda13e2e708fb52337d17c53075a52219a69e2c5a4e81d1152391d79ee8b00005.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Before a third of the five owners moves its account to real code, move whatever this wallet controls to
  a wallet whose owners can change.
evidence_level: bytecode
checks:
- id: thr
  storage: '0x2d3f75cedea57c1bc223af77807fdbdfd5b7ce40'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: three signatures are required
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cnt
  storage: '0x2d3f75cedea57c1bc223af77807fdbdfd5b7ce40'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000005'
  says: the owner array holds five owners
  for:
  - action
  - justification
  - what
- id: loop
  bytecode: '0x2d3f75cedea57c1bc223af77807fdbdfd5b7ce40'
  has: 5b60015481101561053b57
  says: execute loops over as many signatures as the threshold in slot 1
  for:
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0x2d3f75cedea57c1bc223af77807fdbdfd5b7ce40'
  has: 5afa15801561045857
  says: each signature is recovered by the precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: caller
  bytecode: '0x2d3f75cedea57c1bc223af77807fdbdfd5b7ce40'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614806102ed5750
  says: the caller is compared only with the executor field before the signature loop
  for:
  - what
- id: sstore
  bytecode: '0x2d3f75cedea57c1bc223af77807fdbdfd5b7ce40'
  has: 61103f565b5f819055505f80
  says: the runtime's only storage write is the nonce in slot 0
  for:
  - action
  - what
- id: no1271a
  bytecode: '0x2d3f75cedea57c1bc223af77807fdbdfd5b7ce40'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - evidence-1
  - what
- id: no1271b
  bytecode: '0x2d3f75cedea57c1bc223af77807fdbdfd5b7ce40'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: o0
  storage: '0x2d3f75cedea57c1bc223af77807fdbdfd5b7ce40'
  slot: '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b'
  is: '0x0000000000000000000000003c7812f87709f2aed7b9a09332a3ac1b4b81e00c'
  says: owner 1
  for:
  - justification
- id: o1
  storage: '0x2d3f75cedea57c1bc223af77807fdbdfd5b7ce40'
  slot: '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85c'
  is: '0x0000000000000000000000004cea53726b72e55236ae57e40a7edd697c1746e5'
  says: owner 2
  for:
  - justification
- id: o2
  storage: '0x2d3f75cedea57c1bc223af77807fdbdfd5b7ce40'
  slot: '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85d'
  is: '0x0000000000000000000000006d597cdbfce6ab1b4344ceddc67e220f821045a7'
  says: owner 3
  for:
  - justification
- id: o3
  storage: '0x2d3f75cedea57c1bc223af77807fdbdfd5b7ce40'
  slot: '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85e'
  is: '0x0000000000000000000000006e8891a315d1dbdb76828d0e2230b8108a53fa4d'
  says: owner 4
  for:
  - justification
- id: o4
  storage: '0x2d3f75cedea57c1bc223af77807fdbdfd5b7ce40'
  slot: '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85f'
  is: '0x00000000000000000000000096caa90104af85dd5b9cb6b6d28d68cd6d53a2fb'
  says: owner 5
  for:
  - justification
- id: c0
  code: '0x3c7812f87709f2aed7b9a09332a3ac1b4b81e00c'
  is: empty
  says: owner 1 has no code
  for:
  - notes
- id: c4
  code: '0x96caa90104af85dd5b9cb6b6d28d68cd6d53a2fb'
  is: empty
  says: owner 5 has no code
  for:
  - notes
- id: replay-ok
  replay: '0x5666c224add04c9eec3d85b741d5654cd7742c7d8ca5c2613a31ac3691ce283e'
  run: eip8151
  ok: true
  says: the execute passes under EIP-8151 when nobody migrates
  for:
  - evidence-2
- id: replay-code
  replay: '0x5666c224add04c9eec3d85b741d5654cd7742c7d8ca5c2613a31ac3691ce283e'
  run: eip8151_signer_code
  ok: false
  says: it reverts once a signer has real code
  for:
  - evidence-2
  - what
- id: replay-deleg
  replay: '0x5666c224add04c9eec3d85b741d5654cd7742c7d8ca5c2613a31ac3691ce283e'
  run: eip8151_signer_delegated
  ok: true
  says: it still passes when that signer only has an EIP-7702 delegation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-2d3f75ce, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 3-of-5 wallet: five stored owners (a sixth slot empty), none with code; ECDSA only,
    nonce-only SSTORE, the executor check is no bypass; replays pass under EIP-8151 alone and fail only with code
    at a signer (a delegation works). Locks once three owners take real code. Re-rated HIGH to INFORMATIONAL, PQ-17.
    Refuter agreed with no objection.'
related: []
---

## What happens

This wallet acts only on ECDSA signatures from three of its five stored owners, which no function can change. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once three owners take real code, the wallet can no longer act.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x2d3f75cedea57c1bc223af77807fdbdfd5b7ce40#code) loops over three signatures, recovers each with ecrecover and has no ERC-1271 path.
- [A real execute](https://etherscan.io/tx/0x5666c224add04c9eec3d85b741d5654cd7742c7d8ca5c2613a31ac3691ce283e) passes under EIP-8151 but reverts once one of its signers has real code.

## Reviewer notes

### Mechanism

Unverified SimpleMultiSig-style code read from the bytecode. Dispatcher: 0x33644438, threshold() 0x42cde4e8 (slot 1 = 3), execute 0xa0ab9653, ownersArr 0xaa5df9e2 (slot 3, length 5), nonce 0xaffed0e0 (slot 0 = 117), DOMAIN_SEPARATOR 0xed24911d. execute first requires the stored executor to equal CALLER or be zero (CALLER EQ at pc 0x289 jumps to 0x2ed, a JUMPDEST that is the merge before the JUMPI to the hashing at 0x32c; failure reverts), so the caller check never skips recovery. It then builds the EIP-712 hash and loops while i < slot 1, recovering each signature with STATICCALL to the precompile with all remaining gas. The only SSTORE in the runtime writes slot 0 (the nonce). All five owners are empty accounts with nonce 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path for an owner: CALLER is compared only with the executor field, and both outcomes lead to the signature loop or a revert.
- Ruled out: an ERC-1271 path: neither 1626ba7e nor 20c13b0b appears in the code.
- Ruled out: a way to change owners or the threshold: the only SSTORE writes the nonce (slot 0).
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
